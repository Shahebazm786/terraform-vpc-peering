variable "aws_region" {
  type        = string
  default     = "ap-south-1"
  description = "AWS region to deploy resources"
}

variable "vpc1_cidr" {
  type        = string
  default     = "10.0.0.0/16"
  description = "CIDR block for VPC-1"
}

variable "vpc2_cidr" {
  type        = string
  default     = "20.0.0.0/16"
  description = "CIDR block for VPC-2"
}

variable "subnet1_cidr" {
  type        = string
  default     = "10.0.1.0/24"
  description = "CIDR block for Subnet-1 in VPC-1"
}

variable "subnet2_cidr" {
  type        = string
  default     = "20.0.1.0/24"
  description = "CIDR block for Subnet-2 in VPC-2"
}
