
resource "aws_s3_bucket" "hamada_bucket" {
  bucket = "hamada-s3-bucket-terraform"

  tags = {
    Name        = "Hamada Terraform Bucket"
    Environment = "Hamadyat"
  }
}




resource "aws_s3_object" "upload_file-by_hamada" {
  bucket = aws_s3_bucket.hamada_bucket.id
  key    = "folder/index.html"         # Destination path & name inside S3
  source = "${path.module}/agile-study-guide.html" # Local path to the file
  etag   = filemd5("${path.module}/agile-study-guide.html")
}