terraform {
  required_version = ">= 1.15"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  # edit the "bucket =" and the "region =" values below to match your S3 bucket name and region
  backend "s3" {
    bucket       = "terrafromdatafileskaclass2026dec01-160928622539-us-east-1-an"
    key          = "actions_23-12-26/state"
    region       = "us-west-1"
    use_lockfile = true
    encrypt      = true
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
}

# Create a VPC
resource "aws_vpc" "example" {
  cidr_block = "10.0.0.0/16"

  tags = {
    "Name" = "tf-actions-vpc"
  }
}
