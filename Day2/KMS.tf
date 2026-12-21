resource "aws_kms_key" "Hamada_key" {
    description             = "KMS key for  Hamada S3 bucket"
    deletion_window_in_days= 9
    enable_key_rotation = true

  
}

resource "aws_kms_alias" "Hamada_key_alias" {
    name          = "alias/Hamada_key"
    target_key_id = aws_kms_key.Hamada_key.key_id
  
}