variable "aws_region" {
  type        = string
  description = "Primary AWS region"
  default     = "us-east-1"
}

variable "environment_name" {
  type        = string
  description = "Name of the environment"
  default     = "enterprise-landing-zone"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the shared services VPC"
  default     = "10.10.0.0/16"
}
