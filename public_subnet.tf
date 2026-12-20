resource "aws_subnet" "hamada-pub" {
  vpc_id     = aws_vpc.hamada.id
  cidr_block = "10.0.1.0/24"
  availability_zone = "eu-central-1a"
  map_public_ip_on_launch = true
  tags = {
    Name = "Hamada-Pub_sub"
  }
}
