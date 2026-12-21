resource "aws_route_table" "hamada_public_rt" {
  vpc_id = aws_vpc.hamada.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.hamada.id
  }
}


resource "aws_route_table_association" "hamada_public_assoc" {
  subnet_id      = aws_subnet.hamada-pub.id
  route_table_id = aws_route_table.hamada_public_rt.id
}
