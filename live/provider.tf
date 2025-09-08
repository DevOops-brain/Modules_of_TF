terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"

    default_tags {
    tags = {
    Vendor      = "Vebuin"
    ProjectName = "Test"
    Environment = "Test"
    CreatedBy   = "Terraform"
    }
  }
}
