variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance size"
  type        = string
  default     = "t3.micro"

  validation {
    condition = contains(
      ["t2.micro", "t3.micro"],
      var.instance_type
    )
    error_message = "Use t2.micro or t3.micro."
  }
}

variable "server_count" {
  description = "Number of web servers"
  type        = number
  default     = 2

  validation {
    condition = (
      var.server_count >= 2 &&
      var.server_count <= 4 &&
      floor(var.server_count) == var.server_count
    )
    error_message = "Server count must be an integer from 2 to 4."
  }
}

variable "my_ip" {
  description = "Administrator public IP in CIDR format"
  type        = string

  validation {
    condition     = can(cidrnetmask(var.my_ip)) && endswith(var.my_ip, "/32")
    error_message = "Enter a valid IPv4 address ending in /32."
  }
}
