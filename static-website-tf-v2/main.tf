terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "eu-west-1"
}

# AWS BUCKET SETUP

resource "aws_s3_bucket" "website2" {
  bucket = "terraform-static-site-aw2"
}

# Public Access

resource "aws_s3_bucket_public_access_block" "website2" {
  bucket = aws_s3_bucket.website2.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false

}

# Website Configuration

resource "aws_s3_bucket_website_configuration" "website2" {
  bucket = aws_s3_bucket.website2.id

  index_document {
    suffix = "index.html"
  }
}

# Bucket Policy (depends on public access)

resource "aws_s3_bucket_policy" "website2" {
  bucket = aws_s3_bucket.website2.id
  depends_on = [aws_s3_bucket_public_access_block.website2]

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = "*"
        Action = "s3:GetObject"
        Resource = "${aws_s3_bucket.website2.arn}/*"
      }
    ]
  })
}

resource "aws_s3_object" "index" {
  bucket = aws_s3_bucket.website2.id
  key = "index.html"
  source = "./index.html"
  content_type = "text/html"
}