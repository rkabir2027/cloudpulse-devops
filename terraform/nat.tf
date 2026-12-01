# Create NAT gateway

resource "aws_eip" "nat" {

  domain = "vpc"

  tags = {
    Name        = "cloudpulse-nat-eip"
    Project     = "CloudPulse"
    Environment = "Development"
  }
}

resource "aws_nat_gateway" "main" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.public_1.id

  depends_on = [aws_internet_gateway.main]

  tags = {
    Name        = "cloudpulse-nat"
    Project     = "CloudPulse"
    Environment = "Development"
  }
}