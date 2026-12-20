resource "aws_internet_gateway" "hamada" {
  vpc_id = aws_vpc.hamada.id

  tags = {
    Name = "hamada-igw"
  }
}
