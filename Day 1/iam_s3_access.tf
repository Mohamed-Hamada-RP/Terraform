resource "aws_iam_role" "hamada_bucket_role" {
  name = "app-s3-access-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = { Service = "ec2.amazonaws.com" }
    }]
  })
}



resource "aws_iam_policy" "s3_access" {
  name = "app-s3-access-policy"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = ["s3:GetObject", "s3:PutObject", "s3:ListBucket"]
      Resource = [
        "arn:aws:s3:::hamada-s3-bucket-terraform",
        "arn:aws:s3:::hamada-s3-bucket-terraform/*"
      ]
    }]
  })
}

resource "aws_iam_role_policy_attachment" "s3_access" {
  role       = aws_iam_role.hamada_bucket_role.name
  policy_arn = aws_iam_policy.s3_access.arn
}


