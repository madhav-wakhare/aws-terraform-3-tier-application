variable "vpc_cidr_block" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "environment" {
  description = "Environment in which resources are to be created"
  type = string
}

variable "instance_type" {
  description = "EC2 Instance Type"
  type        = string
}

variable "bastion_allowed_ports" {
  type        = list(number)
  description = "Ports allowed into bastion from trusted CIDRs"
  default     = [22]
}

variable "allowed_ssh_cidr" {
  type = list(string)
}

variable "allowed_app_ports" {
  type        = list(number)
  description = "Ports allowed into application servers from bastion"
  default     = [80, 443]
}

variable "acm_certificate_arn" {
  type = string
}

variable "target_port" {
  description = "Port on which the target is listening"
  type        = number
  default     = 80
}

variable "bastion_public_keys" {
  description = "List of public keys for bastion host"
  type        = string
}

variable "private_ec2_public_keys" {
  description = "Public key for private EC2 instance"
  type        = string 
}