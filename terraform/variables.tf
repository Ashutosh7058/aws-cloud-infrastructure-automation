variable "vpc_cidr" {
  description = "CIDR block for our AWS VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "project_name" {
  description = "Name of our cloud infrastructure project"
  type        = string
  default     = "cloud-project"
}
variable "my_ip" {
  description = "My public IP address for SSH access"
  type        = string
}
variable "ami_id" {
  description = "Amazon Linux 2023 AMI"
  type        = string
  default     = "ami-088eb9d59b000755d"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "EC2 SSH key pair"
  type        = string
  default     = "networking-devops"
}