variable "lambda_map" {
  type = map(object({
    function = optional(object({
      function_name = string
      role          = string
      architectures = optional(list(string))
      capacity_provider_config = optional(object({
        lambda_managed_instances_capacity_provider_config = object({
          capacity_provider_arn                     = string
          execution_environment_memory_gib_per_vcpu = optional(number)
          per_execution_environment_max_concurrency = optional(number)
        })
      }))
      code_sha256             = optional(string)
      code_signing_config_arn = optional(string)

      dead_letter_config = optional(object({
        target_arn = string
      }))
      description = optional(string)

      durable_config = optional(object({
        execution_timeout = number
        retention_period  = optional(number)
      }))

      environment = optional(object({
        variables = optional(map(string))
      }))

      ephemeral_storage = optional(object({
        size = number
      }))

      file_system_config = optional(object({
        arn              = string
        local_mount_path = string
      }))

      filename = optional(string)
      handler  = optional(string)

      image_config = optional(object({
        command           = optional(list(string))
        entry_point       = optional(list(string))
        working_directory = optional(string)
      }))

      image_uri          = optional(string)
      kms_key_arn        = optional(string)
      layers             = optional(list(string))
      layer_custom_names = optional(list(string))

      logging_config = optional(object({
        log_format            = string
        application_log_level = optional(string)
        log_group             = optional(string)
        system_log_level      = optional(string)
      }))

      memory_size                        = optional(number)
      package_type                       = optional(string)
      publish                            = optional(bool)
      publish_to                         = optional(string)
      region                             = optional(string)
      replace_security_groups_on_destroy = optional(bool)
      replacement_security_group_ids     = optional(set(string))
      reserved_concurrent_executions     = optional(number)
      runtime                            = optional(string)
      s3_bucket                          = optional(string)
      s3_key                             = optional(string)
      s3_object_version                  = optional(string)
      skip_destroy                       = optional(bool)
      source_code_hash                   = optional(string)
      source_kms_key_arn                 = optional(string)

      snap_start = optional(object({
        apply_on = string
      }))

      timeout = optional(number)

      tenancy_config = optional(object({
        tenant_isolation_mode = string
      }))

      tracing_config = optional(object({
        mode = string
      }))

      vpc_config = optional(object({
        ipv6_allowed_for_dual_stack = optional(bool)
        security_group_ids          = set(string)
        subnet_ids                  = set(string)
      }))

      use_resource_timeout_for_propagation = optional(bool)

      tags = optional(map(string))

      timeouts = optional(object({
        create = optional(string)
        update = optional(string)
        delete = optional(string)
      }))

    }))

    layer_versions = optional(map(object({
      layer_name               = string
      compatible_architectures = optional(list(string))
      compatible_runtimes      = optional(list(string))
      description              = optional(string)
      filename                 = optional(string)
      license_info             = optional(string)
      region                   = optional(string)
      s3_bucket                = optional(string)
      s3_key                   = optional(string)
      s3_object_version        = optional(string)
      skip_destroy             = optional(bool)
      source_code_hash         = optional(string)
    })), {})

    permissions = optional(map(object({
      action                   = string
      principal                = string
      function_name            = optional(string)
      alias_custom_name        = optional(string)
      event_source_token       = optional(string)
      function_url_auth_type   = optional(string)
      invoked_via_function_url = optional(bool)
      principal_org_id         = optional(string)
      qualifier                = optional(string)
      region                   = optional(string)
      source_account           = optional(string)
      source_arn               = optional(string)
      statement_id             = optional(string)
      statement_id_prefix      = optional(string)

      timeouts = optional(object({
        create = optional(string)
        read   = optional(string)
        delete = optional(string)
      }))
    })), {})

    aliases = optional(map(object({
      name             = string
      function_name    = optional(string)
      function_version = optional(string)
      description      = optional(string)
      region           = optional(string)
      routing_config = optional(object({
        additional_version_weights = optional(map(number))
      }))
      timeouts = optional(object({
        update = optional(string)
      }))
    })), {})

    code_signing_config = optional(object({
      allowed_publishers = object({
        signing_profile_version_arns = set(string)
      })
      description = optional(string)
      policies = optional(object({
        untrusted_artifact_on_deployment = string
      }))
      region = optional(string)
      tags   = optional(map(string))
    }))

    event_source_mappings = optional(map(object({
      function_name     = optional(string)
      alias_custom_name = optional(string)
      amazon_managed_kafka_event_source_config = optional(object({
        consumer_group_id = optional(string)
        schema_registry_config = optional(object({
          access_config = optional(object({
            type = optional(string)
            uri  = optional(string)
          }))
          event_record_format = optional(string)
          schema_registry_uri = optional(string)
          schema_validation_config = optional(set(object({
            attribute = optional(string)
          })), [])
        }))
      }))
      batch_size                     = optional(number)
      bisect_batch_on_function_error = optional(bool)
      destination_config = optional(object({
        on_failure = optional(object({
          destination_arn = string
        }))
      }))
      document_db_event_source_config = optional(object({
        database_name   = string
        collection_name = optional(string)
        full_document   = optional(string)
      }))
      enabled          = optional(bool)
      event_source_arn = optional(string)
      filter_criteria = optional(object({
        filter = optional(set(object({
          pattern = optional(string)
        })), [])
      }))
      function_response_types            = optional(set(string), [])
      kms_key_arn                        = optional(string)
      maximum_batching_window_in_seconds = optional(number)
      maximum_record_age_in_seconds      = optional(number)
      maximum_retry_attempts             = optional(number)
      metrics_config = optional(object({
        metrics = set(string)
      }))
      parallelization_factor = optional(number)
      provisioned_poller_config = optional(object({
        maximum_pollers   = optional(number)
        minimum_pollers   = optional(number)
        poller_group_name = optional(string)
      }))
      queues = optional(list(string), [])
      region = optional(string)
      scaling_config = optional(object({
        maximum_concurrency = optional(number)
      }))
      self_managed_event_source = optional(object({
        endpoints = map(string)
      }))
      self_managed_kafka_event_source_config = optional(object({
        consumer_group_id = optional(string)
        schema_registry_config = optional(object({
          access_config = optional(object({
            type = optional(string)
            uri  = optional(string)
          }))
          event_record_format = optional(string)
          schema_registry_uri = optional(string)
          schema_validation_config = optional(set(object({
            attribute = optional(string)
          })), [])
        }))
      }))
      source_access_configuration = optional(set(object({
        type = string
        uri  = string
      })), [])
      starting_position                    = optional(string)
      starting_position_timestamp          = optional(string)
      topics                               = optional(set(string), [])
      tumbling_window_in_seconds           = optional(number)
      use_resource_timeout_for_propagation = optional(bool)
      tags                                 = optional(map(string))
      timeouts = optional(object({
        create = optional(string)
        update = optional(string)
        delete = optional(string)
      }))
    })), {})

    function_event_invoke_configs = optional(map(object({
      function_name                = optional(string)
      alias_custom_name            = optional(string)
      maximum_event_age_in_seconds = optional(number)
      maximum_retry_attempts       = optional(number)
      qualifier                    = optional(string)
      region                       = optional(string)
      destination_config = optional(object({
        on_failure = optional(object({
          destination = string
        }))
        on_success = optional(object({
          destination = string
        }))
      }))
    })), {})

    function_urls = optional(map(object({
      authorization_type = string
      function_name      = optional(string)
      alias_custom_name  = optional(string)
      invoke_mode        = optional(string)
      qualifier          = optional(string)
      region             = optional(string)
      cors = optional(object({
        allow_credentials = optional(bool)
        allow_headers     = optional(list(string))
        allow_methods     = optional(list(string))
        allow_origins     = optional(list(string))
        expose_headers    = optional(list(string))
        max_age           = optional(number)
      }))
      timeouts = optional(object({
        create = optional(string)
      }))
    })), {})

    provisioned_concurrency_configs = optional(map(object({
      provisioned_concurrent_executions = number
      function_name                     = optional(string)
      alias_custom_name                 = optional(string)
      qualifier                         = optional(string)
      region                            = optional(string)
      skip_destroy                      = optional(bool)
      timeouts = optional(object({
        create = optional(string)
        update = optional(string)
      }))
    })), {})

    runtime_management_configs = optional(map(object({
      function_name       = optional(string)
      qualifier           = optional(string)
      region              = optional(string)
      runtime_version_arn = optional(string)
      update_runtime_on   = optional(string)
    })), {})

    layer_version_permissions = optional(map(object({
      action            = string
      principal         = string
      statement_id      = string
      layer_name        = optional(string)
      layer_custom_name = optional(string)
      version_number    = optional(number)
      organization_id   = optional(string)
      region            = optional(string)
      skip_destroy      = optional(bool)
    })), {})

    function_recursion_config = optional(object({
      recursive_loop = string
      function_name  = optional(string)
      region         = optional(string)
    }))
  }))

  description = "Keyed collection of lambda definitions"
}
