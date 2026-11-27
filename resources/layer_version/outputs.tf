output "arn" {
  value       = aws_lambda_layer_version.this.arn
  description = "ARN of the Lambda Layer with version."
}

output "created_date" {
  value       = aws_lambda_layer_version.this.created_date
  description = "Date this resource was created."
}

output "code_sha256" {
  value       = aws_lambda_layer_version.this.code_sha256
  description = "Base64-encoded SHA-256 hash of the layer deployment package."
}

output "layer_arn" {
  value       = aws_lambda_layer_version.this.layer_arn
  description = "ARN of the Lambda Layer without version."
}

output "signing_job_arn" {
  value       = aws_lambda_layer_version.this.signing_job_arn
  description = "ARN of a signing job."
}

output "signing_profile_version_arn" {
  value       = aws_lambda_layer_version.this.signing_profile_version_arn
  description = "ARN for a signing profile version."
}

output "source_code_size" {
  value       = aws_lambda_layer_version.this.source_code_size
  description = "Size in bytes of the function .zip file."
}

output "version" {
  value       = aws_lambda_layer_version.this.version
  description = "Lambda Layer version."
}

output "region" {
  value       = aws_lambda_layer_version.this.region
  description = "Region where the Lambda layer version is managed."
}
