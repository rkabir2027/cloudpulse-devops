# --------------------------------------------------
# CloudPulse ECS Fargate Service
# --------------------------------------------------

resource "aws_ecs_service" "main" {
  name            = "cloudpulse-service"
  cluster         = aws_ecs_cluster.main.id
  task_definition = aws_ecs_task_definition.main.arn

  desired_count = 2

  capacity_provider_strategy {
    capacity_provider = "FARGATE"
    weight            = 1
    base              = 1
  }

  platform_version = "LATEST"

  # Deployment configuration
  deployment_minimum_healthy_percent = 100
  deployment_maximum_percent         = 200

  health_check_grace_period_seconds = 60

  deployment_circuit_breaker {
    enable   = true
    rollback = true
  }

  # Private subnet networking
  network_configuration {
    subnets = [
      aws_subnet.private_1.id,
      aws_subnet.private_2.id
    ]

    security_groups = [
      aws_security_group.ecs.id
    ]

    assign_public_ip = false
  }

  # Application Load Balancer integration
  load_balancer {
    target_group_arn = aws_lb_target_group.main.arn
    container_name   = "cloudpulse"
    container_port   = 5000
  }

  # Wait for the required infrastructure
  depends_on = [
    aws_lb_listener.http,
    aws_iam_role_policy_attachment.ecs_task_execution,
    aws_ecs_cluster_capacity_providers.main,
    aws_route_table_association.private_1,
    aws_route_table_association.private_2,
    aws_route_table_association.public_1,
    aws_route_table_association.public_2,
    aws_nat_gateway.main,
    aws_route_table.private,
    aws_route_table.public
  ]

  tags = {
    Name        = "cloudpulse-service"
    Project     = "CloudPulse"
    Environment = "Development"
  }
}