resource "aws_kms_key" "Hamada_key" {
  description             = "KMS key for Hamada S3 bucket"
  deletion_window_in_days = 9
  enable_key_rotation     = true
}

resource "aws_kms_key_policy" "cloudfront_access" {
  key_id = aws_kms_key.Hamada_key.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "EnableIAMUserPermissions"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"
        }
        Action   = "kms:*"
        Resource = "*"
      },
      {
        Sid    = "AllowCloudFrontDecrypt"
        Effect = "Allow"
        Principal = {
          Service = "cloudfront.amazonaws.com"
        }
        Action   = ["kms:Decrypt"]
        Resource = "*"
        Condition = {
          StringEquals = {
            "AWS:SourceArn" = aws_cloudfront_distribution.Hamada_CDN.arn
          }
        }
      }
    ]
  })
}

resource "aws_kms_alias" "Hamada_key_alias" {
  name          = var.kms_key_alias
  target_key_id = aws_kms_key.Hamada_key.key_id
}