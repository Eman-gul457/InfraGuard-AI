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

  # Credentials are intentionally not configured in this demo repository.
  # Use environment variables or an external credentials provider if testing locally.
}

data "aws_vpc" "default" {
  default = true
}

locals {
  common_tags = {
    Environment = var.environment
    Owner       = "portfolio-demo"
    Project     = var.project_name
  }
}

resource "aws_s3_bucket" "demo_logs" {
  bucket = "${var.project_name}-${var.environment}-logs-demo"

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-${var.environment}-logs"
  })
}

# Intentionally risky for demo: this bucket omits public access protections and adds public-read ACLs.
resource "aws_s3_bucket" "public_assets" {
  bucket = "${var.project_name}-${var.environment}-public-assets-demo"

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-${var.environment}-public-assets"
  })
}

resource "aws_s3_bucket_acl" "public_assets" {
  bucket = aws_s3_bucket.public_assets.id
  acl    = "public-read"
}

resource "aws_s3_bucket_ownership_controls" "demo_logs" {
  bucket = aws_s3_bucket.demo_logs.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

resource "aws_s3_bucket_public_access_block" "demo_logs" {
  bucket = aws_s3_bucket.demo_logs.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "demo_logs" {
  bucket = aws_s3_bucket.demo_logs.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_versioning" "demo_logs" {
  bucket = aws_s3_bucket.demo_logs.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_security_group" "https_only" {
  name        = "${var.project_name}-${var.environment}-https-only"
  description = "Intentionally risky demo security group"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "Intentionally risky for demo: open SSH to the internet"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow outbound HTTPS for package and API calls"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-${var.environment}-https-only"
  })
}
