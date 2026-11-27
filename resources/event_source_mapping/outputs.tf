output "arn" {
  value       = aws_lambda_event_source_mapping.this.arn
  description = "ARN of the event source mapping."
}

output "function_arn" {
  value       = aws_lambda_event_source_mapping.this.function_arn
  description = "The the ARN of the Lambda function the event source mapping is sending events to. (Note: this is a computed value that differs from function_name above.)"
}

output "tags_all" {
  value       = aws_lambda_event_source_mapping.this.tags_all
  description = "Map of tags assigned to the resource, including inherited provider default tags."
}

output "last_modified" {
  value       = aws_lambda_event_source_mapping.this.last_modified
  description = "The date this resource was last modified."
}

output "last_processing_result" {
  value       = aws_lambda_event_source_mapping.this.last_processing_result
  description = "The result of the last AWS Lambda invocation of your Lambda function."
}

output "state" {
  value       = aws_lambda_event_source_mapping.this.state
  description = "The state of the event source mapping."
}

output "state_transition_reason" {
  value       = aws_lambda_event_source_mapping.this.state_transition_reason
  description = "The reason the event source mapping is in its current state."
}

output "uuid" {
  value       = aws_lambda_event_source_mapping.this.uuid
  description = "The UUID of the created event source mapping."
}
