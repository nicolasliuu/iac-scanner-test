terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
  # This is a fake AWS access key for testing - DO NOT USE IN PRODUCTION
  access_key = "AKIAIOSFODNN7EXAMPLE"
  secret_key = "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"
}

resource "aws_s3_bucket" "test_bucket" {
  bucket = "my-test-terraform-bucket"
  
  tags = {
    Environment = "test"
    Project     = "iac-scanner-test"
  }
}

# Database connection with hardcoded credentials (bad practice for testing)
resource "aws_db_instance" "test_db" {
  identifier = "test-database"
  engine     = "mysql"
  engine_version = "8.0"
  instance_class = "db.t3.micro"
  
  db_name  = "testdb"
  username = "admin"
  password = "SuperSecretPassword123!"  # This should be detected as a secret

  github_pat = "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"
  
  allocated_storage = 20
  
  skip_final_snapshot = true
  
  tags = {
    Environment = "test"
  }
}