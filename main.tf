module "lambda" {
  source = "./module"

  for_each = var.lambda_map

  function                        = lookup(each.value, "function", null)
  layer_versions                  = lookup(each.value, "layer_versions", {})
  permissions                     = lookup(each.value, "permissions", {})
  aliases                         = lookup(each.value, "aliases", {})
  code_signing_config             = lookup(each.value, "code_signing_config", null)
  event_source_mappings           = lookup(each.value, "event_source_mappings", {})
  function_event_invoke_configs   = lookup(each.value, "function_event_invoke_configs", {})
  function_urls                   = lookup(each.value, "function_urls", {})
  provisioned_concurrency_configs = lookup(each.value, "provisioned_concurrency_configs", {})
  runtime_management_configs      = lookup(each.value, "runtime_management_configs", {})
  layer_version_permissions       = lookup(each.value, "layer_version_permissions", {})
  function_recursion_config       = lookup(each.value, "function_recursion_config", null)
}
