variable "region" {
  description = "AWS region to deploy into"
  default     = "us-east-1"
}

variable "instance_type_web" {
  description = "Instance type for web and bastion servers"
  default     = "t3.micro"
}

variable "instance_type_db" {
  description = "Instance type for DB server"
  default     = "t3.small"
}

variable "key_pair_name" {
  description = "Name of the EC2 key pair"
  default     = "techcorp-key"
}

variable "my_ip" {
  description = "Your current public IP address (CIDR format, e.g. 1.2.3.4/32)"
}