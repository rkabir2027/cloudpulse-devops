# Create internet gateway for cloudpulse vpc.

resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name        = "cloudpulse-igw"
    Project     = "CloudPulse"
    Environment = "Development"
  }
}