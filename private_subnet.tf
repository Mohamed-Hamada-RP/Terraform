resource "aws_subnet" "hamada-pri-sub" {
  vpc_id                  = aws_vpc.hamada.id
  cidr_block              = "10.0.20.0/24"
  availability_zone       = "eu-central-1b"
  map_public_ip_on_launch = false
	  tags = {
    Name = "Hamada-Pri_sub"
  }

}
