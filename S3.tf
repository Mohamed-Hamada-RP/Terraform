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

locals {
  portfolio_content_types = {
    css  = "text/css; charset=utf-8"
    html = "text/html; charset=utf-8"
    js   = "text/javascript; charset=utf-8"
    jpg  = "image/jpeg"
    pdf  = "application/pdf"
  }
}

resource "aws_s3_object" "portfolio_files" {
  for_each = fileset("${path.module}/hamada-portfolio/dist", "**")

  bucket                 = aws_s3_bucket.Day_2_S3.id
  key                    = each.value
  source                 = "${path.module}/hamada-portfolio/dist/${each.value}"
  source_hash            = filemd5("${path.module}/hamada-portfolio/dist/${each.value}")
  content_type           = lookup(local.portfolio_content_types, lower(reverse(split(".", each.value))[0]), "application/octet-stream")
  server_side_encryption = "aws:kms"
  kms_key_id             = aws_kms_key.Hamada_key.arn
}

resource "aws_s3_bucket_public_access_block" "Hamada_S3_public_access_block" {
  bucket = aws_s3_bucket.Day_2_S3.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_policy" "CloudFront_read_access" {
  bucket = aws_s3_bucket.Day_2_S3.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Sid       = "AllowCloudFrontRead"
      Effect    = "Allow"
      Principal = { Service = "cloudfront.amazonaws.com" }
      Action    = "s3:GetObject"
      Resource  = "${aws_s3_bucket.Day_2_S3.arn}/*"
      Condition = {
        StringEquals = {
          "AWS:SourceArn" = aws_cloudfront_distribution.Hamada_CDN.arn
        }
      }
    }]
  })
}
