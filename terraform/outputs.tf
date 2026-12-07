# --------------------------------------------------
# VPC Outputs
# --------------------------------------------------

output "vpc_id" {
  description = "CloudPulse VPC ID"
  value       = aws_vpc.main.id
}

# --------------------------------------------------
# Application Load Balancer Outputs
# --------------------------------------------------

output "alb_dns_name" {
  description = "CloudPulse Application Load Balancer DNS name"
  value       = aws_lb.main.dns_name
}

output "application_url" {
  description = "CloudPulse application URL"
  value       = "http://${aws_lb.main.dns_name}"
}

output "health_check_url" {
  description = "CloudPulse application health endpoint"
  value       = "http://${aws_lb.main.dns_name}/health"
}

# --------------------------------------------------
# Amazon ECR Outputs
# --------------------------------------------------

output "ecr_repository_url" {
  description = "CloudPulse ECR repository URL"
  value       = aws_ecr_repository.main.repository_url
}

# --------------------------------------------------
# Amazon ECS Outputs
# --------------------------------------------------

output "ecs_cluster_name" {
  description = "CloudPulse ECS cluster name"
  value       = aws_ecs_cluster.main.name
}

output "ecs_service_name" {
  description = "CloudPulse ECS service name"
  value       = aws_ecs_service.main.name
}

output "ecs_task_definition_arn" {
  description = "CloudPulse ECS task definition ARN"
  value       = aws_ecs_task_definition.main.arn
}

# --------------------------------------------------
# IAM Outputs
# --------------------------------------------------

output "ecs_execution_role_arn" {
  description = "ECS task execution IAM role ARN"
  value       = aws_iam_role.ecs_task_execution.arn
}

# --------------------------------------------------
# CloudWatch Outputs
# --------------------------------------------------

output "cloudwatch_log_group_name" {
  description = "CloudPulse ECS CloudWatch log group"
  value       = aws_cloudwatch_log_group.ecs.name
}