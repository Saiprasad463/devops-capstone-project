terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Uses your AWS free-tier account. Configure credentials via:
#   aws configure
provider "aws" {
  region = var.aws_region
}

variable "aws_region" {
  description = "AWS region to deploy the free-tier bucket into"
  type        = string
  default     = "eu-north-1"
}

variable "bucket_name" {
  description = "Globally unique name for the capstone demo S3 bucket"
  type        = string
}

# A single small S3 bucket - well within the AWS free tier (5GB storage).
resource "aws_s3_bucket" "capstone_iac_demo" {
  bucket = var.bucket_name

  tags = {
    Project     = "Capstone-MultiCloud-Foundation"
    Purpose     = "IaC-apply-destroy-demo"
    Environment = "sandbox"
  }
}

resource "aws_s3_bucket_versioning" "capstone_iac_demo" {
  bucket = aws_s3_bucket.capstone_iac_demo.id
  versioning_configuration {
    status = "Enabled"
  }
}

output "bucket_id" {
  value = aws_s3_bucket.capstone_iac_demo.id
}

output "bucket_arn" {
  value = aws_s3_bucket.capstone_iac_demo.arn
}
