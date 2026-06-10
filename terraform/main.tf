module "vpc" {
  source = "./vpc"
}

module "eks" {

  source = "./eks"

  vpc_id = module.vpc.vpc_id

  private_subnets = module.vpc.private_subnets

  depends_on = [
    module.vpc
  ]
}

resource "aws_dynamodb_table" "products" {
  name         = "retail-products"
  billing_mode = "PAY_PER_REQUEST"

  hash_key = "id"

  attribute {
    name = "id"
    type = "S"
  }

  tags = {
    Project = "karatu-2025-capstone"
  }
}

resource "aws_s3_bucket" "assets" {
  bucket = "bedrock-assets-segun"

  tags = {
    Project = "karatu-2025-capstone"
  }
}

resource "aws_s3_bucket_public_access_block" "assets" {
  bucket = aws_s3_bucket.assets.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}