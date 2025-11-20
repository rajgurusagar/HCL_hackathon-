resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr

  tags = {
    Name = var.vpc_name
  }
}

resource "aws_subnet" "public_subnet" {
  depends_on              = [aws_vpc.main]
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.subnet_public_cidr
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.vpc_name}-public-subnet"
  }
}


resource "aws_subnet" "private_subnet" {
  depends_on              = [aws_vpc.main]
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.subnet_private_cidr
  map_public_ip_on_launch = false

  tags = {
    Name = "${var.vpc_name}-private-subnet"
  }
}

resource "aws_vpc_endpoint" "example" {
  count = 3

  private_dns_enabled = false
  security_group_ids  = [aws_security_group.allow_tls.id]
  service_name        = "com.amazonaws.${var.region}.execute-api"
  subnet_ids          = [aws_subnet.private_subnet.id]
  vpc_endpoint_type   = "Interface"
  vpc_id              = aws_vpc.main.id
}