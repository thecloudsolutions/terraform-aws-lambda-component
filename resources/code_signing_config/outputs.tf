output "arn" {
  value       = aws_lambda_code_signing_config.this.arn
  description = "The Amazon Resource Name (ARN) of the code signing configuration."
}

output "config_id" {
  value       = aws_lambda_code_signing_config.this.config_id
  description = "Unique identifier for the code signing configuration."
}

output "last_modified" {
  value       = aws_lambda_code_signing_config.this.last_modified
  description = "The date and time the code signing configuration was last modified."
}

output "tags_all" {
  value       = aws_lambda_code_signing_config.this.tags_all
  description = "Map of tags assigned to the resource, including inherited provider default tags."
}
