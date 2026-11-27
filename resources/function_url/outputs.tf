output "function_arn" {
  value       = aws_lambda_function_url.this.function_arn
  description = "The Amazon Resource Name (ARN) of the function."
}

output "function_url" {
  value       = aws_lambda_function_url.this.function_url
  description = "The HTTP URL endpoint for the function in the format https://<url_id>.lambda-url.<region>.on.aws/."
}

output "url_id" {
  value       = aws_lambda_function_url.this.url_id
  description = "A generated ID for the endpoint."
}