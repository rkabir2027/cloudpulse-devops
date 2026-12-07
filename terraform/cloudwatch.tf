# --------------------------------------------------
# CloudWatch Log Group for ECS Containers
# --------------------------------------------------

resource "aws_cloudwatch_log_group" "ecs" {
  name              = "/ecs/cloudpulse"
  retention_in_days = 7

  tags = {
    Name        = "cloudpulse-ecs-logs"
    Project     = "CloudPulse"
    Environment = "Development"
  }
}