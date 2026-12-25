terraform {
  required_version = ">= 1.12"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region              = "us-east-1"
  allowed_account_ids = ["222222222222"]
}

module "bootstrap" {
  source = "../../modules/bootstrap"

  environment = "prod"
  repository  = "acme@123456/shop@456789"
}

output "role_arns" {
  value = module.bootstrap.role_arns
}
