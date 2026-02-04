terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.16"
    }
  }

  required_version = ">= 1.2.0"
}

provider "aws" {
  region = "us-east-1" # Specify your desired AWS region
}

#CREATE S3 BUCKET

resource "aws_s3_bucket" "test" {
  bucket = "eloghosa-bucket"

  tags = {
    Name        = "My-Terraform-Bucket"
    Environment = "Dev"
  }
}

#ENABLE VERSIONING ON S3 BUCKET
resource "aws_s3_bucket_versioning" "test" {
  bucket = aws_s3_bucket.test.id

  versioning_configuration {
    status = "Enabled"
  }
}

#CREATE DYNAMO DB TABLE

resource "aws_dynamodb_table" "test" {
  name         = "terraform-lock-db-table"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}

