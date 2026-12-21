resource "aws_iam_instance_profile" "hamada_ec2_profile" {
  name = "app-s3-access-profile"
  role = aws_iam_role.hamada_bucket_role.name
}

resource "aws_instance" "hamada_ec2" {
  ami = "ami-03f1fcf068bb5e8ca"
  instance_type = "t3.micro"
  subnet_id = aws_subnet.hamada-pub.id
  iam_instance_profile = aws_iam_instance_profile.hamada_ec2_profile.name

  user_data = <<-EOF
    #!/bin/bash
    dnf install -y httpd
    systemctl enable --now httpd
    aws s3 cp "s3://${aws_s3_bucket.hamada_bucket.id}/folder/index.html" /var/www/html/index.html
  EOF

  user_data_replace_on_change = true
  tags = {
    Name = "Hamada-ec2"
  }

  depends_on = [aws_iam_role_policy_attachment.s3_access]
}