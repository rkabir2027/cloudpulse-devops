# Create Application Load Balancer Security Group

resource "aws_security_group" "alb" {
  name        = "cloudpulse-alb-sg"
  description = "Allow HTTP traffic to CloudPulse ALB"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "Allow HTTP from internet"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "cloudpulse-alb-sg"
    Project     = "CloudPulse"
    Environment = "Development"
  }
}

# Create ECS Security Group

resource "aws_security_group" "ecs" {
  name        = "cloudpulse-ecs-sg"
  description = "Allow application traffic from ALB"
  vpc_id      = aws_vpc.main.id

  ingress {
    description     = "Allow traffic from ALB"
    from_port       = 5000
    to_port         = 5000
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }

  egress {
    description = "Allow outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "cloudpulse-ecs-sg"
    Project     = "CloudPulse"
    Environment = "Development"
  }
}