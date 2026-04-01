variable "aws_region" {
  description = "The AWS region to deploy resources in"
  type        = string
  default     = "eu-west-2"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "bastion_instance_type" {
  description = "Instance type for the bastion host"
  type        = string
  default     = "t3.micro"
}

variable "web_instance_type" {
  description = "Instance type for the web servers"
  type        = string
  default     = "t3.micro"
}

variable "db_instance_type" {
  description = "Instance type for the database server"
  type        = string
  default     = "t3.small"
}

variable "key_name" {
  description = "Name of the existing EC2 key pair"
  type        = string
  default     = "techcorp-key"
}

variable "ssh_ip" {
  description = "IP address allowed to SSH into the Bastion Host"
  type        = string
  default     = "197.211.57.13/32"
}