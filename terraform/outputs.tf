output "vpc_id" {
  description = "TechFest VPC ID"
  value       = aws_vpc.techfest.id
}

output "server_public_ips" {
  description = "Public IP addresses of web servers"
  value       = aws_instance.web[*].public_ip
}

output "instance_ids" {
  description = "EC2 instance IDs"
  value       = aws_instance.web[*].id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = aws_subnet.public[*].id
}

output "load_balancer_url" {
  description = "Tech Fest website URL"
  value       = "http://${aws_lb.techfest.dns_name}"
}
