# --------------------------------------------------
# Amazon ECS Cluster
# --------------------------------------------------

resource "aws_ecs_cluster" "main" {
  name = "cloudpulse-cluster"

  setting {
    name  = "containerInsights"
    value = "enabled"
  }

  tags = {
    Name        = "cloudpulse-cluster"
    Project     = "CloudPulse"
    Environment = "Development"
  }
}
# --------------------------------------------------
# ECS Fargate Capacity Providers
# --------------------------------------------------

resource "aws_ecs_cluster_capacity_providers" "main" {
  cluster_name = aws_ecs_cluster.main.name

  capacity_providers = [
    "FARGATE",
    "FARGATE_SPOT"
  ]

  default_capacity_provider_strategy {
    capacity_provider = "FARGATE"
    weight            = 1
    base              = 1
  }
}