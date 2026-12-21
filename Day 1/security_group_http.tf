
resource "aws_security_group" "hamada-sg" {
  name        = "hamada_allow_http"
  description = "Allow inbound HTTP traffic on port 80"
}

resource "aws_vpc_security_group_ingress_rule" "allow_http_ipv4" {
  security_group_id = aws_security_group.hamada-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.hamada-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}