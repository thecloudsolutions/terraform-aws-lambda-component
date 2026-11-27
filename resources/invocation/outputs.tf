output "result" {
  value       = aws_lambda_invocation.this.result
  description = "String result of the lambda function invocation."
}