resource "aws_s3_bucket" "my_bucket" {
  bucket = "stack-s3-tf-${var.AWS_ENVIRONMENT}-bucket-${var.AWS_RUNNER}"

  tags = {
    Environment = var.environment_tag
    ManagedBy   = "Terraform"
  }
}

#Overrides AWS's default "Bucket Owner Enforced" setting
resource "aws_s3_bucket_ownership_controls" "my_bucket_ownership" {
  bucket = aws_s3_bucket.my_bucket.id

  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

# Explicitly disable S3 Block Public Access for this bucket
resource "aws_s3_bucket_public_access_block" "bucket_public_access" {
  bucket = aws_s3_bucket.my_bucket.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

# Apply the ACL once BOTH ownership and public access blocks allow it
resource "aws_s3_bucket_acl" "bucket_acl" {
  depends_on = [
    aws_s3_bucket_ownership_controls.my_bucket_ownership,
    aws_s3_bucket_public_access_block.bucket_public_access,
  ]

  bucket = aws_s3_bucket.my_bucket.id
  acl    = "public-read-write"
}
