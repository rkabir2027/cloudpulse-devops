# Define Terraform provider requirements.

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Configure the AWS provider.

provider "aws" {
  region = "eu-west-2"
}
