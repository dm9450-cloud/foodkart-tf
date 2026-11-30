resource "aws_s3_bucket" "assets" {
  bucket_prefix = "foodkart-day17-"
  force_destroy = true
  tags          = { Owner = "dipanshu" }
}
resource "aws_s3_bucket_versioning" "assets" {
  bucket = aws_s3_bucket.assets.id
  versioning_configuration { status = "Enabled" }
}
resource "aws_s3_bucket_public_access_block" "assets" {
  bucket                  = aws_s3_bucket.assets.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
output "bucket_name" { value = aws_s3_bucket.assets.bucket }
