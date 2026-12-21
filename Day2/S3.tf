resource "aws_s3_bucket" "Day_2_S3" {
  bucket = var.S3_bucket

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