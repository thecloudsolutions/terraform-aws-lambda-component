output "arn" {
  value       = aws_lambda_alias.this.arn
  description = "The Amazon Resource Name (ARN) identifying your Lambda function alias."
}

output "invoke_arn" {
  value       = aws_lambda_alias.this.invoke_arn
  description = "The ARN to be used for invoking Lambda Function from API Gateway - to be used in aws_api_gateway_integration's uri"
}

output "name" {
  value       = aws_lambda_alias.this.name
  description = "Name of the Lambda alias."
}

output "function_name" {
  value       = aws_lambda_alias.this.function_name
  description = "Name or ARN of the Lambda function associated with the alias."
}

output "region" {
  value       = aws_lambda_alias.this.region
  description = "Region where the Lambda alias is managed."
}
