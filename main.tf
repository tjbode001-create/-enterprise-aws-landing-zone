terraform {
  required_version = ">= 1.6.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "network" {
  source = "./modules/network"
  name   = var.environment_name
  cidr   = var.vpc_cidr
}

module "security_baseline" {
  source = "./modules/security-baseline"
}
