output "id" {
  value       = aws_lambda_layer_version_permission.this.id
  description = "The layer_name and version_number, separated by a comma (,)."
}

output "revision_id" {
  value       = aws_lambda_layer_version_permission.this.revision_id
  description = "A unique identifier for the current revision of the policy."
}

output "policy" {
  value       = aws_lambda_layer_version_permission.this.policy
  description = "Full Lambda Layer Permission policy."
}