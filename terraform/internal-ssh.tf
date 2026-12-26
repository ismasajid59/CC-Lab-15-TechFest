resource "aws_security_group_rule" "controller_ssh" {
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  cidr_blocks       = ["${aws_instance.web[0].private_ip}/32"]
  security_group_id = aws_security_group.internal_ssh.id
}

resource "aws_security_group" "internal_ssh" {
  name        = "TechFest-Internal-SSH"
  description = "Internal Ansible controller access"
  vpc_id      = aws_vpc.techfest.id
}
