resource "aws_lambda_function" "this" {
  function_name = var.function_name
  role          = var.role
  architectures = var.architectures

  dynamic "capacity_provider_config" {
    for_each = var.capacity_provider_config != null ? [var.capacity_provider_config] : []
    content {
      lambda_managed_instances_capacity_provider_config {
        capacity_provider_arn                     = capacity_provider_config.value.lambda_managed_instances_capacity_provider_config.capacity_provider_arn
        execution_environment_memory_gib_per_vcpu = lookup(capacity_provider_config.value.lambda_managed_instances_capacity_provider_config, "execution_environment_memory_gib_per_vcpu", null)
        per_execution_environment_max_concurrency = lookup(capacity_provider_config.value.lambda_managed_instances_capacity_provider_config, "per_execution_environment_max_concurrency", null)
      }
    }
  }

  code_sha256             = var.code_sha256
  code_signing_config_arn = var.code_signing_config_arn

  dynamic "dead_letter_config" {
    for_each = var.dead_letter_config != null ? [var.dead_letter_config] : []
    content {
      target_arn = dead_letter_config.value.target_arn
    }
  }

  description = var.description

  dynamic "durable_config" {
    for_each = var.durable_config != null ? [var.durable_config] : []
    content {
      execution_timeout = durable_config.value.execution_timeout
      retention_period  = lookup(durable_config.value, "retention_period", null)
    }
  }

  dynamic "environment" {
    for_each = var.environment != null ? [var.environment] : []
    content {
      variables = lookup(environment.value, "variables", null)
    }
  }

  dynamic "ephemeral_storage" {
    for_each = var.ephemeral_storage != null ? [var.ephemeral_storage] : []
    content {
      size = ephemeral_storage.value.size
    }
  }

  dynamic "file_system_config" {
    for_each = var.file_system_config != null ? [var.file_system_config] : []
    content {
      arn              = file_system_config.value.arn
      local_mount_path = file_system_config.value.local_mount_path
    }
  }

  filename = var.filename
  handler  = var.handler

  dynamic "image_config" {
    for_each = var.image_config != null ? [var.image_config] : []
    content {
      command           = lookup(image_config.value, "command", null)
      entry_point       = lookup(image_config.value, "entry_point", null)
      working_directory = lookup(image_config.value, "working_directory", null)
    }
  }

  image_uri   = var.image_uri
  kms_key_arn = var.kms_key_arn
  layers      = var.layers

  dynamic "logging_config" {
    for_each = var.logging_config != null ? [var.logging_config] : []
    content {
      log_format            = logging_config.value.log_format
      application_log_level = lookup(logging_config.value, "application_log_level", null)
      log_group             = lookup(logging_config.value, "log_group", null)
      system_log_level      = lookup(logging_config.value, "system_log_level", null)
    }
  }

  memory_size                        = var.memory_size
  package_type                       = var.package_type
  publish                            = var.publish
  publish_to                         = var.publish_to
  region                             = var.region
  replace_security_groups_on_destroy = var.replace_security_groups_on_destroy
  replacement_security_group_ids     = var.replacement_security_group_ids
  reserved_concurrent_executions     = var.reserved_concurrent_executions
  runtime                            = var.runtime
  s3_bucket                          = var.s3_bucket
  s3_key                             = var.s3_key
  s3_object_version                  = var.s3_object_version
  skip_destroy                       = var.skip_destroy
  source_code_hash                   = var.source_code_hash
  source_kms_key_arn                 = var.source_kms_key_arn

  dynamic "snap_start" {
    for_each = var.snap_start != null ? [var.snap_start] : []
    content {
      apply_on = snap_start.value.apply_on
    }
  }

  timeout = var.timeout

  dynamic "tenancy_config" {
    for_each = var.tenancy_config != null ? [var.tenancy_config] : []
    content {
      tenant_isolation_mode = tenancy_config.value.tenant_isolation_mode
    }
  }

  dynamic "tracing_config" {
    for_each = var.tracing_config != null ? [var.tracing_config] : []
    content {
      mode = lookup(tracing_config.value, "mode", null)
    }
  }

  dynamic "vpc_config" {
    for_each = var.vpc_config != null ? [var.vpc_config] : []
    content {
      ipv6_allowed_for_dual_stack = lookup(vpc_config.value, "ipv6_allowed_for_dual_stack", null)
      security_group_ids          = vpc_config.value.security_group_ids
      subnet_ids                  = vpc_config.value.subnet_ids
    }
  }

  use_resource_timeout_for_propagation = var.use_resource_timeout_for_propagation

  dynamic "timeouts" {
    for_each = var.timeouts != null ? [var.timeouts] : []
    content {
      create = lookup(timeouts.value, "create", null)
      update = lookup(timeouts.value, "update", null)
      delete = lookup(timeouts.value, "delete", null)
    }
  }

  tags = var.tags

}
