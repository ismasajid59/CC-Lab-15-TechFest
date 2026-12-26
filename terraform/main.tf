data "aws_availability_zones" "available" {
  state = "available"
}

resource "aws_vpc" "techfest" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "TechFest-VPC"
  }
}

resource "aws_subnet" "public" {
  count = 2

  vpc_id                  = aws_vpc.techfest.id
  cidr_block              = "10.0.${count.index + 1}.0/24"
  availability_zone       = data.aws_availability_zones.available.names[count.index]
  map_public_ip_on_launch = true

  tags = {
    Name = "TechFest-Public-${count.index + 1}"
  }
}

resource "aws_internet_gateway" "techfest" {
  vpc_id = aws_vpc.techfest.id

  tags = {
    Name = "TechFest-IGW"
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.techfest.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.techfest.id
  }

  tags = {
    Name = "TechFest-Public-RT"
  }
}

resource "aws_route_table_association" "public" {
  count = 2

  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public.id
}

resource "aws_security_group" "web" {
  name        = "TechFest-Web-SG"
  description = "Allow restricted SSH and public HTTP"
  vpc_id      = aws_vpc.techfest.id

  ingress {
    description = "SSH from administrator"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.my_ip]
  }

  ingress {
    description = "Public HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "TechFest-Web-SG"
  }
}

resource "aws_key_pair" "techfest" {
  key_name   = "TechFest-Lab15-Key"
  public_key = file(pathexpand("~/.ssh/techfest-key.pub"))
}

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "web" {
  count = var.server_count

  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type

  subnet_id = aws_subnet.public[count.index % 2].id

  vpc_security_group_ids = [
    aws_security_group.web.id,
    aws_security_group.internal_ssh.id
  ]

  key_name                    = aws_key_pair.techfest.key_name
  associate_public_ip_address = true

  root_block_device {
    volume_size           = 8
    volume_type           = "gp3"
    encrypted             = true
    delete_on_termination = true
  }

  metadata_options {
    http_tokens = "required"
  }

  tags = {
    Name = "TechFest-Server-${count.index + 1}"
  }
}
