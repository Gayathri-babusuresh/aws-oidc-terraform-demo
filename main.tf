terraform {
  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "modernization-dev-tfstate"
    key          = "demo/terraform.tfstate"
    region       = "ap-south-1"
    use_lockfile = true
  }
}

provider "aws" {
  region = "ap-south-1"
}

data "aws_caller_identity" "current" {}

resource "aws_s3_bucket" "demo" {
  bucket = "oidc-demo-dev-app-${data.aws_caller_identity.current.account_id}"

  tags = {
    Project     = "oidc-demo"
    Environment = "dev"
    ManagedBy   = "terraform"
    Owner       = "Gayathri"
  }
}

resource "aws_s3_bucket" "rehearsal" {
  bucket = "oidc-demo-rehearsal-${data.aws_caller_identity.current.account_id}"

  tags = {
    Project     = "oidc-demo"
    Environment = "dev"
    ManagedBy   = "terraform"
    Owner       = "Gayathri"
    Demo        = "rehearsal"
  }
}

output "bucket_name" {
  value = aws_s3_bucket.demo.bucket
}
