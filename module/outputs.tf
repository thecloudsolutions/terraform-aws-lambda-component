output "function_arn" {
  value       = var.function != null ? module.function[0].arn : null
  description = "Amazon Resource Name (ARN) identifying your Lambda Function."
}

output "function_code_sha256" {
  value       = var.function != null ? module.function[0].code_sha256 : null
  description = "Base64-encoded SHA-256 hash of the function deployment package."
}

output "function_invoke_arn" {
  value       = var.function != null ? module.function[0].invoke_arn : null
  description = "ARN to be used for invoking Lambda Function from API Gateway - to be used in aws_api_gateway_integration's uri."
}

output "function_last_modified" {
  value       = var.function != null ? module.function[0].last_modified : null
  description = "Date this resource was last modified."
}

output "function_qualified_arn" {
  value       = var.function != null ? module.function[0].qualified_arn : null
  description = "ARN identifying your Lambda Function Version (if versioning is enabled via publish = true)."
}

output "function_qualified_invoke_arn" {
  value       = var.function != null ? module.function[0].qualified_invoke_arn : null
  description = "Qualified ARN (ARN with lambda version number) to be used for invoking Lambda Function from API Gateway - to be used in aws_api_gateway_integration's uri."
}

output "function_response_streaming_invoke_arn" {
  value       = var.function != null ? module.function[0].response_streaming_invoke_arn : null
  description = "ARN used to invoke the Lambda function with response streaming."
}

output "function_signing_job_arn" {
  value       = var.function != null ? module.function[0].signing_job_arn : null
  description = "ARN of the signing job."
}

output "function_signing_profile_version_arn" {
  value       = var.function != null ? module.function[0].signing_profile_version_arn : null
  description = "ARN of the signing profile version."
}

output "function_snap_start_optimization_status" {
  value       = var.function != null ? module.function[0].snap_start_optimization_status : null
  description = "Optimization status of the snap start configuration. Valid values are On and Off."
}

output "function_source_code_size" {
  value       = var.function != null ? module.function[0].source_code_size : null
  description = "Size in bytes of the function .zip file."
}

output "function_tags_all" {
  value       = var.function != null ? module.function[0].tags_all : null
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "function_version" {
  value       = var.function != null ? module.function[0].version : null
  description = "Latest published version of your Lambda Function."
}

output "function_vpc_config_vpc_id" {
  value       = var.function != null ? module.function[0].vpc_config_vpc_id : null
  description = "ID of the VPC."
}

output "function_name" {
  value       = var.function != null ? module.function[0].function_name : null
  description = "Name of the lambda function."
}

output "layer_version_arns" {
  value       = { for layer in keys(module.layer_version) : layer => module.layer_version[layer].arn }
  description = "ARN of the Lambda Layer with version."
}

output "layer_version_created_dates" {
  value       = { for layer in keys(module.layer_version) : layer => module.layer_version[layer].created_date }
  description = "Date this resource was created."
}

output "layer_version_code_sha256s" {
  value       = { for key, layer in module.layer_version : key => layer.code_sha256 }
  description = "Base64-encoded SHA-256 hashes of Lambda layer deployment packages."
}

output "layer_version_layer_arns" {
  value       = { for layer in keys(module.layer_version) : layer => module.layer_version[layer].layer_arn }
  description = "ARN of the Lambda Layer without version."
}

output "layer_version_signing_job_arns" {
  value       = { for layer in keys(module.layer_version) : layer => module.layer_version[layer].signing_job_arn }
  description = "ARN of a signing job."
}

output "layer_version_signing_profile_version_arns" {
  value       = { for layer in keys(module.layer_version) : layer => module.layer_version[layer].signing_profile_version_arn }
  description = "ARN for a signing profile version."
}

output "layer_version_source_code_sizes" {
  value       = { for layer in keys(module.layer_version) : layer => module.layer_version[layer].source_code_size }
  description = "Size in bytes of the function .zip file."
}

output "layer_version_versions" {
  value       = { for layer in keys(module.layer_version) : layer => module.layer_version[layer].version }
  description = "Lambda Layer version."
}

output "alias_arns" {
  value       = { for key, alias in module.alias : key => alias.arn }
  description = "ARNs of the Lambda aliases."
}

output "alias_invoke_arns" {
  value       = { for key, alias in module.alias : key => alias.invoke_arn }
  description = "Invoke ARNs of the Lambda aliases."
}

output "alias_names" {
  value       = { for key, alias in module.alias : key => alias.name }
  description = "Names of the Lambda aliases."
}

output "code_signing_config_arn" {
  value       = var.code_signing_config != null ? module.code_signing_config[0].arn : null
  description = "ARN of the Lambda code signing configuration."
}

output "code_signing_config_id" {
  value       = var.code_signing_config != null ? module.code_signing_config[0].config_id : null
  description = "Unique identifier of the Lambda code signing configuration."
}

output "code_signing_config_last_modified" {
  value       = var.code_signing_config != null ? module.code_signing_config[0].last_modified : null
  description = "Date and time the Lambda code signing configuration was last modified."
}

output "code_signing_config_tags_all" {
  value       = var.code_signing_config != null ? module.code_signing_config[0].tags_all : null
  description = "Map of tags assigned to the Lambda code signing configuration, including inherited provider default tags."
}

output "event_source_mapping_arns" {
  value       = { for key, mapping in module.event_source_mapping : key => mapping.arn }
  description = "ARNs of the Lambda event source mappings."
}

output "event_source_mapping_function_arns" {
  value       = { for key, mapping in module.event_source_mapping : key => mapping.function_arn }
  description = "Function ARNs of the Lambda event source mappings."
}

output "event_source_mapping_last_modified" {
  value       = { for key, mapping in module.event_source_mapping : key => mapping.last_modified }
  description = "Dates the Lambda event source mappings were last modified."
}

output "event_source_mapping_last_processing_results" {
  value       = { for key, mapping in module.event_source_mapping : key => mapping.last_processing_result }
  description = "Results of the last invocations from the Lambda event source mappings."
}

output "event_source_mapping_states" {
  value       = { for key, mapping in module.event_source_mapping : key => mapping.state }
  description = "States of the Lambda event source mappings."
}

output "event_source_mapping_state_transition_reasons" {
  value       = { for key, mapping in module.event_source_mapping : key => mapping.state_transition_reason }
  description = "Reasons for state transitions of the Lambda event source mappings."
}

output "event_source_mapping_tags_all" {
  value       = { for key, mapping in module.event_source_mapping : key => mapping.tags_all }
  description = "Maps of tags assigned to the Lambda event source mappings, including inherited provider default tags."
}

output "event_source_mapping_uuids" {
  value       = { for key, mapping in module.event_source_mapping : key => mapping.uuid }
  description = "UUIDs of the Lambda event source mappings."
}

output "function_event_invoke_config_ids" {
  value       = { for key, config in module.function_event_invoke_config : key => config.id }
  description = "Fully qualified function names or ARNs of the Lambda event invoke configurations."
}

output "function_url_function_arns" {
  value       = { for key, url in module.function_url : key => url.function_arn }
  description = "Function ARNs of the Lambda function URLs."
}

output "function_urls" {
  value       = { for key, url in module.function_url : key => url.function_url }
  description = "HTTP endpoints of the Lambda function URLs."
}

output "function_url_ids" {
  value       = { for key, url in module.function_url : key => url.url_id }
  description = "Generated IDs of the Lambda function URLs."
}

output "provisioned_concurrency_config_ids" {
  value       = { for key, config in module.provisioned_concurrency_config : key => config.id }
  description = "Function names and qualifiers of the Lambda provisioned concurrency configurations."
}

output "runtime_management_config_function_arns" {
  value       = { for key, config in module.runtime_management_config : key => config.function_arn }
  description = "Function ARNs of the Lambda runtime management configurations."
}

output "layer_version_permission_ids" {
  value       = { for key, permission in module.layer_version_permission : key => permission.id }
  description = "Layer names and version numbers of the Lambda layer version permissions."
}

output "layer_version_permission_policies" {
  value       = { for key, permission in module.layer_version_permission : key => permission.policy }
  description = "Policies of the Lambda layer version permissions."
}

output "layer_version_permission_revision_ids" {
  value       = { for key, permission in module.layer_version_permission : key => permission.revision_id }
  description = "Revision IDs of the Lambda layer version permission policies."
}
