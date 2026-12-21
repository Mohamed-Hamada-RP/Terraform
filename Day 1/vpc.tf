resource "aws_vpc" "hamada" {
  cidr_block = "10.0.0.0/16"
	tags = {
		name = "hamada"
	}
}
