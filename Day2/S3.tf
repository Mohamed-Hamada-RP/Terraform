resource "aws_s3_bucket" "Day_2_S3" {
  bucket = var.s3_bucket

}
resource "aws_s3_bucket_server_side_encryption_configuration" "Day_2_S3_encryption" {
  bucket = aws_s3_bucket.Day_2_S3.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "aws:kms"
      kms_master_key_id = aws_kms_key.Hamada_key.arn
    }
    bucket_key_enabled = true
  }
}


resource "aws_s3_object" "upload-file-by_hamada-day_2" {
  bucket = aws_s3_bucket.Day_2_S3.id
  key    = "Hamada/index.html"         # Destination path & name inside S3
  source = "${path.module}/index.html" # Local path to the file
  etag   = filemd5("${path.module}/index.html")
}

resource "aws_s3_bucket_public_access_block" "Hamada_S3_public_access_block" {
  bucket = aws_s3_bucket.Day_2_S3.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}