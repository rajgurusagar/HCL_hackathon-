resource "aws_security_group" "allow_tls" {
  depends_on  = [aws_vpc.main]
  name        = var.hcl-hackthon-lambda-sg
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = var.hcl-hackthon-lambda-sg
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv4" {
  depends_on        = [aws_vpc.main, aws_security_group.allow_tls]
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = aws_vpc.main.cidr_block # this CIDR can be modified based on the client requirement later
  from_port         = 443
  ip_protocol       = "tcp"
  to_port           = 443
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  depends_on        = [aws_vpc.main, aws_security_group.allow_tls]
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}
