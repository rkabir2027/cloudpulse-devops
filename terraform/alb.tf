
# Create Application Load Balancer

resource "aws_lb" "main" {
  name               = "cloudpulse-alb"
  internal           = false
  load_balancer_type = "application"

  security_groups = [
    aws_security_group.alb.id
  ]

  subnets = [
    aws_subnet.public_1.id,
    aws_subnet.public_2.id
  ]

  enable_deletion_protection = false

  tags = {
    Name        = "cloudpulse-alb"
    Project     = "CloudPulse"
    Environment = "Development"
  }
}

# Create Application Load Balancer Target Group

resource "aws_lb_target_group" "main" {
  name        = "cloudpulse-tg"
  port        = 5000
  protocol    = "HTTP"
  target_type = "ip"
  vpc_id      = aws_vpc.main.id


  health_check {
    enabled             = true
    path                = "/health"
    protocol            = "HTTP"
    port                = "traffic-port"
    matcher             = "200"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 3
  }


  tags = {
    Name        = "cloudpulse-tg"
    Project     = "CloudPulse"
    Environment = "Development"
  }
}


# Create Application Load Balancer HTTP Listener

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.main.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.main.arn
  }

  tags = {
    Name        = "cloudpulse-http-listener"
    Project     = "CloudPulse"
    Environment = "Development"
  }
}
