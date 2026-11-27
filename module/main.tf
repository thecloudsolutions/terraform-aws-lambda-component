module "function" {
  source = "../resources/function"

  count = var.function != null ? 1 : 0

  layers = try(var.function.layers, null) != null ? var.function.layers : try(var.function.layer_custom_names, null) != null ? [for layer_name in var.function.layer_custom_names : module.layer_version[layer_name].arn] : null

  function_name                        = var.function.function_name
  role                                 = var.function.role
  architectures                        = lookup(var.function, "architectures", null)
  capacity_provider_config             = lookup(var.function, "capacity_provider_config", null)
  code_sha256                          = lookup(var.function, "code_sha256", null)
  code_signing_config_arn              = try(var.function.code_signing_config_arn, null) != null ? var.function.code_signing_config_arn : var.code_signing_config != null ? module.code_signing_config[0].arn : null
  dead_letter_config                   = lookup(var.function, "dead_letter_config", null)
  description                          = lookup(var.function, "description", null)
  durable_config                       = lookup(var.function, "durable_config", null)
  environment                          = lookup(var.function, "environment", null)
  ephemeral_storage                    = lookup(var.function, "ephemeral_storage", null)
  file_system_config                   = lookup(var.function, "file_system_config", null)
  filename                             = lookup(var.function, "filename", null)
  handler                              = lookup(var.function, "handler", null)
  image_config                         = lookup(var.function, "image_config", null)
  image_uri                            = lookup(var.function, "image_uri", null)
  kms_key_arn                          = lookup(var.function, "kms_key_arn", null)
  logging_config                       = lookup(var.function, "logging_config", null)
  memory_size                          = lookup(var.function, "memory_size", null)
  package_type                         = lookup(var.function, "package_type", null)
  publish                              = lookup(var.function, "publish", null)
  publish_to                           = lookup(var.function, "publish_to", null)
  region                               = lookup(var.function, "region", null)
  replace_security_groups_on_destroy   = lookup(var.function, "replace_security_groups_on_destroy", null)
  replacement_security_group_ids       = lookup(var.function, "replacement_security_group_ids", null)
  reserved_concurrent_executions       = lookup(var.function, "reserved_concurrent_executions", null)
  runtime                              = lookup(var.function, "runtime", null)
  s3_bucket                            = lookup(var.function, "s3_bucket", null)
  s3_key                               = lookup(var.function, "s3_key", null)
  s3_object_version                    = lookup(var.function, "s3_object_version", null)
  skip_destroy                         = lookup(var.function, "skip_destroy", null)
  source_code_hash                     = lookup(var.function, "source_code_hash", null)
  source_kms_key_arn                   = lookup(var.function, "source_kms_key_arn", null)
  snap_start                           = lookup(var.function, "snap_start", null)
  timeout                              = lookup(var.function, "timeout", null)
  tenancy_config                       = lookup(var.function, "tenancy_config", null)
  tracing_config                       = lookup(var.function, "tracing_config", null)
  use_resource_timeout_for_propagation = lookup(var.function, "use_resource_timeout_for_propagation", null)
  vpc_config                           = lookup(var.function, "vpc_config", null)
  timeouts                             = lookup(var.function, "timeouts", null)

  tags = lookup(var.function, "tags", null)
}

module "layer_version" {
  source = "../resources/layer_version"

  for_each = var.layer_versions != null ? var.layer_versions : {}

  layer_name               = each.value.layer_name
  compatible_architectures = lookup(each.value, "compatible_architectures", null)
  compatible_runtimes      = lookup(each.value, "compatible_runtimes", null)
  description              = lookup(each.value, "description", null)
  filename                 = lookup(each.value, "filename", null)
  license_info             = lookup(each.value, "license_info", null)
  region                   = try(each.value.region, null) != null ? each.value.region : try(var.function.region, null)
  s3_bucket                = lookup(each.value, "s3_bucket", null)
  s3_key                   = lookup(each.value, "s3_key", null)
  s3_object_version        = lookup(each.value, "s3_object_version", null)
  skip_destroy             = lookup(each.value, "skip_destroy", null)
  source_code_hash         = lookup(each.value, "source_code_hash", null)
}

module "permission" {
  source = "../resources/permission"

  for_each = var.permissions != null ? var.permissions : {}

  function_name = try(each.value.function_name, null) != null ? each.value.function_name : try(each.value.alias_custom_name, null) != null ? module.alias[each.value.alias_custom_name].function_name : module.function[0].function_name
  qualifier     = try(each.value.qualifier, null) != null ? each.value.qualifier : try(each.value.alias_custom_name, null) != null ? module.alias[each.value.alias_custom_name].name : null
  region        = try(each.value.region, null) != null ? each.value.region : each.value.function_name == null ? (each.value.alias_custom_name != null ? module.alias[each.value.alias_custom_name].region : try(var.function.region, null)) : null

  action                   = each.value.action
  principal                = each.value.principal
  event_source_token       = lookup(each.value, "event_source_token", null)
  function_url_auth_type   = lookup(each.value, "function_url_auth_type", null)
  invoked_via_function_url = lookup(each.value, "invoked_via_function_url", null)
  principal_org_id         = lookup(each.value, "principal_org_id", null)
  source_account           = lookup(each.value, "source_account", null)
  source_arn               = lookup(each.value, "source_arn", null)
  statement_id             = lookup(each.value, "statement_id", null)
  statement_id_prefix      = lookup(each.value, "statement_id_prefix", null)

  timeouts = lookup(each.value, "timeouts", null)
}

module "alias" {
  source = "../resources/alias"

  for_each = var.aliases != null ? var.aliases : {}

  function_name    = try(each.value.function_name, null) != null ? each.value.function_name : module.function[0].function_name
  function_version = try(each.value.function_version, null) != null ? each.value.function_version : each.value.function_name == null ? module.function[0].version : null
  region           = try(each.value.region, null) != null ? each.value.region : each.value.function_name == null ? try(var.function.region, null) : null

  name           = each.value.name
  description    = lookup(each.value, "description", null)
  routing_config = lookup(each.value, "routing_config", null)
  timeouts       = lookup(each.value, "timeouts", null)
}

module "code_signing_config" {
  source = "../resources/code_signing_config"

  count = var.code_signing_config != null ? 1 : 0

  allowed_publishers = var.code_signing_config.allowed_publishers
  description        = lookup(var.code_signing_config, "description", null)
  policies           = lookup(var.code_signing_config, "policies", null)
  region             = try(var.code_signing_config.region, null) != null ? var.code_signing_config.region : try(var.function.region, null)

  tags = lookup(var.code_signing_config, "tags", null)
}

module "event_source_mapping" {
  source = "../resources/event_source_mapping"

  for_each = var.event_source_mappings != null ? var.event_source_mappings : {}

  function_name = try(each.value.function_name, null) != null ? each.value.function_name : try(each.value.alias_custom_name, null) != null ? module.alias[each.value.alias_custom_name].arn : module.function[0].arn
  region        = try(each.value.region, null) != null ? each.value.region : each.value.function_name == null ? (each.value.alias_custom_name != null ? module.alias[each.value.alias_custom_name].region : try(var.function.region, null)) : null

  amazon_managed_kafka_event_source_config = lookup(each.value, "amazon_managed_kafka_event_source_config", null)
  batch_size                               = lookup(each.value, "batch_size", null)
  bisect_batch_on_function_error           = lookup(each.value, "bisect_batch_on_function_error", null)
  destination_config                       = lookup(each.value, "destination_config", null)
  document_db_event_source_config          = lookup(each.value, "document_db_event_source_config", null)
  enabled                                  = lookup(each.value, "enabled", null)
  event_source_arn                         = lookup(each.value, "event_source_arn", null)
  filter_criteria                          = lookup(each.value, "filter_criteria", null)
  function_response_types                  = lookup(each.value, "function_response_types", [])
  kms_key_arn                              = lookup(each.value, "kms_key_arn", null)
  maximum_batching_window_in_seconds       = lookup(each.value, "maximum_batching_window_in_seconds", null)
  maximum_record_age_in_seconds            = lookup(each.value, "maximum_record_age_in_seconds", null)
  maximum_retry_attempts                   = lookup(each.value, "maximum_retry_attempts", null)
  metrics_config                           = lookup(each.value, "metrics_config", null)
  parallelization_factor                   = lookup(each.value, "parallelization_factor", null)
  provisioned_poller_config                = lookup(each.value, "provisioned_poller_config", null)
  queues                                   = lookup(each.value, "queues", [])
  scaling_config                           = lookup(each.value, "scaling_config", null)
  self_managed_event_source                = lookup(each.value, "self_managed_event_source", null)
  self_managed_kafka_event_source_config   = lookup(each.value, "self_managed_kafka_event_source_config", null)
  source_access_configuration              = lookup(each.value, "source_access_configuration", [])
  starting_position                        = lookup(each.value, "starting_position", null)
  starting_position_timestamp              = lookup(each.value, "starting_position_timestamp", null)
  topics                                   = lookup(each.value, "topics", [])
  tumbling_window_in_seconds               = lookup(each.value, "tumbling_window_in_seconds", null)
  use_resource_timeout_for_propagation     = lookup(each.value, "use_resource_timeout_for_propagation", null)
  timeouts                                 = lookup(each.value, "timeouts", null)

  tags = lookup(each.value, "tags", null)
}

module "function_event_invoke_config" {
  source = "../resources/function_event_invoke_config"

  for_each = var.function_event_invoke_configs != null ? var.function_event_invoke_configs : {}

  function_name = try(each.value.function_name, null) != null ? each.value.function_name : try(each.value.alias_custom_name, null) != null ? module.alias[each.value.alias_custom_name].function_name : module.function[0].function_name
  qualifier     = try(each.value.qualifier, null) != null ? each.value.qualifier : try(each.value.alias_custom_name, null) != null ? module.alias[each.value.alias_custom_name].name : null
  region        = try(each.value.region, null) != null ? each.value.region : each.value.function_name == null ? (each.value.alias_custom_name != null ? module.alias[each.value.alias_custom_name].region : try(var.function.region, null)) : null

  maximum_event_age_in_seconds = lookup(each.value, "maximum_event_age_in_seconds", null)
  maximum_retry_attempts       = lookup(each.value, "maximum_retry_attempts", null)
  destination_config           = lookup(each.value, "destination_config", null)
}

module "function_url" {
  source = "../resources/function_url"

  for_each = var.function_urls != null ? var.function_urls : {}

  function_name = try(each.value.function_name, null) != null ? each.value.function_name : try(each.value.alias_custom_name, null) != null ? module.alias[each.value.alias_custom_name].function_name : module.function[0].function_name
  qualifier     = try(each.value.qualifier, null) != null ? each.value.qualifier : try(each.value.alias_custom_name, null) != null ? module.alias[each.value.alias_custom_name].name : null
  region        = try(each.value.region, null) != null ? each.value.region : each.value.function_name == null ? (each.value.alias_custom_name != null ? module.alias[each.value.alias_custom_name].region : try(var.function.region, null)) : null

  authorization_type = each.value.authorization_type
  cors               = lookup(each.value, "cors", null)
  invoke_mode        = lookup(each.value, "invoke_mode", null)
  timeouts           = lookup(each.value, "timeouts", null)
}

module "provisioned_concurrency_config" {
  source = "../resources/provisioned_concurrency_config"

  for_each = var.provisioned_concurrency_configs != null ? var.provisioned_concurrency_configs : {}

  function_name = try(each.value.function_name, null) != null ? each.value.function_name : try(each.value.alias_custom_name, null) != null ? module.alias[each.value.alias_custom_name].function_name : module.function[0].function_name
  qualifier     = try(each.value.qualifier, null) != null ? each.value.qualifier : try(each.value.alias_custom_name, null) != null ? module.alias[each.value.alias_custom_name].name : each.value.function_name == null ? module.function[0].version : null
  region        = try(each.value.region, null) != null ? each.value.region : each.value.function_name == null ? (each.value.alias_custom_name != null ? module.alias[each.value.alias_custom_name].region : try(var.function.region, null)) : null

  provisioned_concurrent_executions = each.value.provisioned_concurrent_executions
  skip_destroy                      = lookup(each.value, "skip_destroy", null)
  timeouts                          = lookup(each.value, "timeouts", null)
}

module "runtime_management_config" {
  source = "../resources/runtime_management_config"

  for_each = var.runtime_management_configs != null ? var.runtime_management_configs : {}

  function_name = try(each.value.function_name, null) != null ? each.value.function_name : module.function[0].function_name
  region        = try(each.value.region, null) != null ? each.value.region : each.value.function_name == null ? try(var.function.region, null) : null

  qualifier           = lookup(each.value, "qualifier", null)
  runtime_version_arn = lookup(each.value, "runtime_version_arn", null)
  update_runtime_on   = lookup(each.value, "update_runtime_on", null)
}

module "layer_version_permission" {
  source = "../resources/layer_version_permission"

  for_each = var.layer_version_permissions != null ? var.layer_version_permissions : {}

  layer_name     = try(each.value.layer_name, null) != null ? each.value.layer_name : module.layer_version[each.value.layer_custom_name].layer_arn
  version_number = try(each.value.version_number, null) != null ? each.value.version_number : each.value.layer_name == null ? module.layer_version[each.value.layer_custom_name].version : null
  region         = try(each.value.region, null) != null ? each.value.region : each.value.layer_name == null ? module.layer_version[each.value.layer_custom_name].region : null

  action          = each.value.action
  principal       = each.value.principal
  statement_id    = each.value.statement_id
  organization_id = lookup(each.value, "organization_id", null)
  skip_destroy    = lookup(each.value, "skip_destroy", null)
}

module "function_recursion_config" {
  source = "../resources/function_recursion_config"

  count = var.function_recursion_config != null ? 1 : 0

  function_name  = try(var.function_recursion_config.function_name, null) != null ? var.function_recursion_config.function_name : module.function[0].function_name
  recursive_loop = var.function_recursion_config.recursive_loop
  region         = try(var.function_recursion_config.region, null) != null ? var.function_recursion_config.region : var.function_recursion_config.function_name == null ? try(var.function.region, null) : null
}
