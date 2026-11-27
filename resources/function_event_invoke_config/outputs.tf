output "id" {
  value       = aws_lambda_function_event_invoke_config.this.id
  description = "Fully qualified Lambda Function name or Amazon Resource Name (ARN)"
}