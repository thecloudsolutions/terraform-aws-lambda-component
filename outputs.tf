output "lambda_function_arns" {
  value       = { for function in keys(module.lambda) : function => module.lambda[function].function_arn }
  description = "Amazon Resource Name (ARN) identifying your Lambda Function."
}

output "lambda_function_code_sha256s" {
  value       = { for key, lambda in module.lambda : key => lambda.function_code_sha256 }
  description = "Base64-encoded SHA-256 hashes of Lambda function deployment packages."
}

output "lambda_function_invoke_arns" {
  value       = { for function in keys(module.lambda) : function => module.lambda[function].function_invoke_arn }
  description = "ARN to be used for invoking Lambda Function from API Gateway - to be used in aws_api_gateway_integration's uri."
}

output "lambda_function_last_modified" {
  value       = { for function in keys(module.lambda) : function => module.lambda[function].function_last_modified }
  description = "Date this resource was last modified."
}

output "lambda_function_qualified_arns" {
  value       = { for function in keys(module.lambda) : function => module.lambda[function].function_qualified_arn }
  description = "ARN identifying your Lambda Function Version (if versioning is enabled via publish = true)."
}

output "lambda_function_qualified_invoke_arns" {
  value       = { for function in keys(module.lambda) : function => module.lambda[function].function_qualified_invoke_arn }
  description = "Qualified ARN (ARN with lambda version number) to be used for invoking Lambda Function from API Gateway - to be used in aws_api_gateway_integration's uri."
}

output "lambda_function_response_streaming_invoke_arns" {
  value       = { for key, lambda in module.lambda : key => lambda.function_response_streaming_invoke_arn }
  description = "ARNs used to invoke Lambda functions with response streaming."
}

output "lambda_function_signing_job_arns" {
  value       = { for function in keys(module.lambda) : function => module.lambda[function].function_signing_job_arn }
  description = "ARN of the signing job."
}

output "lambda_function_signing_profile_version_arns" {
  value       = { for function in keys(module.lambda) : function => module.lambda[function].function_signing_profile_version_arn }
  description = "ARN of the signing profile version."
}

output "lambda_function_snap_start_optimization_statuses" {
  value       = { for function in keys(module.lambda) : function => module.lambda[function].function_snap_start_optimization_status }
  description = "Optimization status of the snap start configuration. Valid values are On and Off."
}

output "lambda_function_source_code_sizes" {
  value       = { for function in keys(module.lambda) : function => module.lambda[function].function_source_code_size }
  description = "Size in bytes of the function .zip file."
}

output "lambda_function_tags_all" {
  value       = { for function in keys(module.lambda) : function => module.lambda[function].function_tags_all }
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "lambda_function_versions" {
  value       = { for function in keys(module.lambda) : function => module.lambda[function].function_version }
  description = "Latest published version of your Lambda Function."
}

output "lambda_function_vpc_config_vpc_ids" {
  value       = { for function in keys(module.lambda) : function => module.lambda[function].function_vpc_config_vpc_id }
  description = "ID of the VPC."
}

output "lambda_function_names" {
  value       = { for function in keys(module.lambda) : function => module.lambda[function].function_name }
  description = "Name of the lambda function."
}

output "lambda_layer_version_arns" {
  value       = { for layer in keys(module.lambda) : layer => module.lambda[layer].layer_version_arns }
  description = "ARN of the Lambda Layer with version."
}

output "lambda_layer_version_created_dates" {
  value       = { for layer in keys(module.lambda) : layer => module.lambda[layer].layer_version_created_dates }
  description = "Date this resource was created."
}

output "lambda_layer_version_code_sha256s" {
  value       = { for key, lambda in module.lambda : key => lambda.layer_version_code_sha256s }
  description = "Base64-encoded SHA-256 hashes of Lambda layer deployment packages."
}

output "lambda_layer_version_layer_arns" {
  value       = { for layer in keys(module.lambda) : layer => module.lambda[layer].layer_version_layer_arns }
  description = "ARN of the Lambda Layer without version."
}

output "lambda_layer_version_signing_job_arns" {
  value       = { for layer in keys(module.lambda) : layer => module.lambda[layer].layer_version_signing_job_arns }
  description = "ARN of a signing job."
}

output "lambda_layer_version_signing_profile_version_arns" {
  value       = { for layer in keys(module.lambda) : layer => module.lambda[layer].layer_version_signing_profile_version_arns }
  description = "ARN for a signing profile version."
}

output "lambda_layer_version_source_code_sizes" {
  value       = { for layer in keys(module.lambda) : layer => module.lambda[layer].layer_version_source_code_sizes }
  description = "Size in bytes of the function .zip file."
}

output "lambda_layer_version_versions" {
  value       = { for layer in keys(module.lambda) : layer => module.lambda[layer].layer_version_versions }
  description = "Lambda Layer version."
}

output "lambda_alias_arns" {
  value       = { for key, lambda in module.lambda : key => lambda.alias_arns }
  description = "ARNs of the Lambda aliases."
}

output "lambda_alias_invoke_arns" {
  value       = { for key, lambda in module.lambda : key => lambda.alias_invoke_arns }
  description = "Invoke ARNs of the Lambda aliases."
}

output "lambda_alias_names" {
  value       = { for key, lambda in module.lambda : key => lambda.alias_names }
  description = "Names of the Lambda aliases."
}

output "lambda_code_signing_config_arns" {
  value       = { for key, lambda in module.lambda : key => lambda.code_signing_config_arn }
  description = "ARN of the Lambda code signing configuration."
}

output "lambda_code_signing_config_ids" {
  value       = { for key, lambda in module.lambda : key => lambda.code_signing_config_id }
  description = "Unique identifier of the Lambda code signing configuration."
}

output "lambda_code_signing_config_last_modified" {
  value       = { for key, lambda in module.lambda : key => lambda.code_signing_config_last_modified }
  description = "Date and time the Lambda code signing configuration was last modified."
}

output "lambda_code_signing_config_tags_all" {
  value       = { for key, lambda in module.lambda : key => lambda.code_signing_config_tags_all }
  description = "Map of tags assigned to the Lambda code signing configuration, including inherited provider default tags."
}

output "lambda_event_source_mapping_arns" {
  value       = { for key, lambda in module.lambda : key => lambda.event_source_mapping_arns }
  description = "ARNs of the Lambda event source mappings."
}

output "lambda_event_source_mapping_function_arns" {
  value       = { for key, lambda in module.lambda : key => lambda.event_source_mapping_function_arns }
  description = "Function ARNs of the Lambda event source mappings."
}

output "lambda_event_source_mapping_last_modified" {
  value       = { for key, lambda in module.lambda : key => lambda.event_source_mapping_last_modified }
  description = "Dates the Lambda event source mappings were last modified."
}

output "lambda_event_source_mapping_last_processing_results" {
  value       = { for key, lambda in module.lambda : key => lambda.event_source_mapping_last_processing_results }
  description = "Results of the last invocations from the Lambda event source mappings."
}

output "lambda_event_source_mapping_states" {
  value       = { for key, lambda in module.lambda : key => lambda.event_source_mapping_states }
  description = "States of the Lambda event source mappings."
}

output "lambda_event_source_mapping_state_transition_reasons" {
  value       = { for key, lambda in module.lambda : key => lambda.event_source_mapping_state_transition_reasons }
  description = "Reasons for state transitions of the Lambda event source mappings."
}

output "lambda_event_source_mapping_tags_all" {
  value       = { for key, lambda in module.lambda : key => lambda.event_source_mapping_tags_all }
  description = "Maps of tags assigned to the Lambda event source mappings, including inherited provider default tags."
}

output "lambda_event_source_mapping_uuids" {
  value       = { for key, lambda in module.lambda : key => lambda.event_source_mapping_uuids }
  description = "UUIDs of the Lambda event source mappings."
}

output "lambda_function_event_invoke_config_ids" {
  value       = { for key, lambda in module.lambda : key => lambda.function_event_invoke_config_ids }
  description = "Fully qualified function names or ARNs of the Lambda event invoke configurations."
}

output "lambda_function_url_function_arns" {
  value       = { for key, lambda in module.lambda : key => lambda.function_url_function_arns }
  description = "Function ARNs of the Lambda function URLs."
}

output "lambda_function_urls" {
  value       = { for key, lambda in module.lambda : key => lambda.function_urls }
  description = "HTTP endpoints of the Lambda function URLs."
}

output "lambda_function_url_ids" {
  value       = { for key, lambda in module.lambda : key => lambda.function_url_ids }
  description = "Generated IDs of the Lambda function URLs."
}

output "lambda_provisioned_concurrency_config_ids" {
  value       = { for key, lambda in module.lambda : key => lambda.provisioned_concurrency_config_ids }
  description = "Function names and qualifiers of the Lambda provisioned concurrency configurations."
}

output "lambda_runtime_management_config_function_arns" {
  value       = { for key, lambda in module.lambda : key => lambda.runtime_management_config_function_arns }
  description = "Function ARNs of the Lambda runtime management configurations."
}

output "lambda_layer_version_permission_ids" {
  value       = { for key, lambda in module.lambda : key => lambda.layer_version_permission_ids }
  description = "Layer names and version numbers of the Lambda layer version permissions."
}

output "lambda_layer_version_permission_policies" {
  value       = { for key, lambda in module.lambda : key => lambda.layer_version_permission_policies }
  description = "Policies of the Lambda layer version permissions."
}

output "lambda_layer_version_permission_revision_ids" {
  value       = { for key, lambda in module.lambda : key => lambda.layer_version_permission_revision_ids }
  description = "Revision IDs of the Lambda layer version permission policies."
}
