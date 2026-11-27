output "arn" {
  value       = aws_lambda_function.this.arn
  description = "Amazon Resource Name (ARN) identifying your Lambda Function."
}

output "code_sha256" {
  value       = aws_lambda_function.this.code_sha256
  description = "Base64-encoded SHA-256 hash of the function deployment package."
}

output "invoke_arn" {
  value       = aws_lambda_function.this.invoke_arn
  description = "ARN to be used for invoking Lambda Function from API Gateway - to be used in aws_api_gateway_integration's uri."
}

output "last_modified" {
  value       = aws_lambda_function.this.last_modified
  description = "Date this resource was last modified."
}

output "qualified_arn" {
  value       = aws_lambda_function.this.qualified_arn
  description = "ARN identifying your Lambda Function Version (if versioning is enabled via publish = true)."
}

output "qualified_invoke_arn" {
  value       = aws_lambda_function.this.qualified_invoke_arn
  description = "Qualified ARN (ARN with lambda version number) to be used for invoking Lambda Function from API Gateway - to be used in aws_api_gateway_integration's uri."
}

output "response_streaming_invoke_arn" {
  value       = aws_lambda_function.this.response_streaming_invoke_arn
  description = "ARN used to invoke the Lambda function with response streaming."
}

output "signing_job_arn" {
  value       = aws_lambda_function.this.signing_job_arn
  description = "ARN of the signing job."
}

output "signing_profile_version_arn" {
  value       = aws_lambda_function.this.signing_profile_version_arn
  description = "ARN of the signing profile version."
}

output "snap_start_optimization_status" {
  value       = aws_lambda_function.this.snap_start[*].optimization_status
  description = "Optimization status of the snap start configuration. Valid values are On and Off."
}

output "source_code_size" {
  value       = aws_lambda_function.this.source_code_size
  description = "Size in bytes of the function .zip file."
}

output "tags_all" {
  value       = aws_lambda_function.this.tags_all
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "version" {
  value       = aws_lambda_function.this.version
  description = "Latest published version of your Lambda Function."
}

output "vpc_config_vpc_id" {
  value       = aws_lambda_function.this.vpc_config[*].vpc_id
  description = "ID of the VPC."
}

output "function_name" {
  value       = aws_lambda_function.this.function_name
  description = "Name of the lambda function."
}
