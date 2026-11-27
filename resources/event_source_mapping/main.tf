resource "aws_lambda_event_source_mapping" "this" {
  batch_size                         = var.batch_size
  bisect_batch_on_function_error     = var.bisect_batch_on_function_error
  enabled                            = var.enabled
  event_source_arn                   = var.event_source_arn
  function_name                      = var.function_name
  function_response_types            = var.function_response_types
  kms_key_arn                        = var.kms_key_arn
  maximum_batching_window_in_seconds = var.maximum_batching_window_in_seconds
  maximum_record_age_in_seconds      = var.maximum_record_age_in_seconds
  maximum_retry_attempts             = var.maximum_retry_attempts

  dynamic "metrics_config" {
    for_each = var.metrics_config != null ? [var.metrics_config] : []
    content {
      metrics = metrics_config.value.metrics
    }
  }

  parallelization_factor = var.parallelization_factor

  dynamic "provisioned_poller_config" {
    for_each = var.provisioned_poller_config != null ? [var.provisioned_poller_config] : []
    content {
      maximum_pollers   = lookup(provisioned_poller_config.value, "maximum_pollers", null)
      minimum_pollers   = lookup(provisioned_poller_config.value, "minimum_pollers", null)
      poller_group_name = lookup(provisioned_poller_config.value, "poller_group_name", null)
    }
  }

  queues = var.queues
  region = var.region

  dynamic "scaling_config" {
    for_each = var.scaling_config != null ? [var.scaling_config] : []
    content {
      maximum_concurrency = lookup(scaling_config.value, "maximum_concurrency", null)
    }
  }

  starting_position                    = var.starting_position
  starting_position_timestamp          = var.starting_position_timestamp
  topics                               = var.topics
  tumbling_window_in_seconds           = var.tumbling_window_in_seconds
  use_resource_timeout_for_propagation = var.use_resource_timeout_for_propagation

  dynamic "amazon_managed_kafka_event_source_config" {
    for_each = var.amazon_managed_kafka_event_source_config != null ? [var.amazon_managed_kafka_event_source_config] : []
    content {
      consumer_group_id = lookup(amazon_managed_kafka_event_source_config.value, "consumer_group_id", null)

      dynamic "schema_registry_config" {
        for_each = lookup(amazon_managed_kafka_event_source_config.value, "schema_registry_config", null) != null ? [amazon_managed_kafka_event_source_config.value.schema_registry_config] : []
        content {
          dynamic "access_config" {
            for_each = lookup(schema_registry_config.value, "access_config", null) != null ? [schema_registry_config.value.access_config] : []
            content {
              type = lookup(access_config.value, "type", null)
              uri  = lookup(access_config.value, "uri", null)
            }
          }
          event_record_format = lookup(schema_registry_config.value, "event_record_format", null)
          schema_registry_uri = lookup(schema_registry_config.value, "schema_registry_uri", null)
          dynamic "schema_validation_config" {
            for_each = lookup(schema_registry_config.value, "schema_validation_config", [])
            content {
              attribute = lookup(schema_validation_config.value, "attribute", null)
            }
          }
        }
      }
    }
  }

  dynamic "destination_config" {
    for_each = var.destination_config != null ? [var.destination_config] : []
    content {

      dynamic "on_failure" {
        for_each = destination_config.value.on_failure != null ? [destination_config.value.on_failure] : []
        content {
          destination_arn = on_failure.value.destination_arn
        }
      }
    }
  }

  dynamic "document_db_event_source_config" {
    for_each = var.document_db_event_source_config != null ? [var.document_db_event_source_config] : []
    content {
      database_name   = document_db_event_source_config.value.database_name
      collection_name = lookup(document_db_event_source_config.value, "collection_name", null)
      full_document   = lookup(document_db_event_source_config.value, "full_document", null)
    }
  }

  dynamic "filter_criteria" {
    for_each = var.filter_criteria != null ? [var.filter_criteria] : []
    content {

      dynamic "filter" {
        for_each = filter_criteria.value.filter
        content {
          pattern = lookup(filter.value, "pattern", null)
        }
      }
    }
  }

  dynamic "self_managed_event_source" {
    for_each = var.self_managed_event_source != null ? [var.self_managed_event_source] : []
    content {
      endpoints = self_managed_event_source.value.endpoints
    }
  }

  dynamic "self_managed_kafka_event_source_config" {
    for_each = var.self_managed_kafka_event_source_config != null ? [var.self_managed_kafka_event_source_config] : []
    content {
      consumer_group_id = lookup(self_managed_kafka_event_source_config.value, "consumer_group_id", null)

      dynamic "schema_registry_config" {
        for_each = lookup(self_managed_kafka_event_source_config.value, "schema_registry_config", null) != null ? [self_managed_kafka_event_source_config.value.schema_registry_config] : []
        content {
          dynamic "access_config" {
            for_each = lookup(schema_registry_config.value, "access_config", null) != null ? [schema_registry_config.value.access_config] : []
            content {
              type = lookup(access_config.value, "type", null)
              uri  = lookup(access_config.value, "uri", null)
            }
          }
          event_record_format = lookup(schema_registry_config.value, "event_record_format", null)
          schema_registry_uri = lookup(schema_registry_config.value, "schema_registry_uri", null)
          dynamic "schema_validation_config" {
            for_each = lookup(schema_registry_config.value, "schema_validation_config", [])
            content {
              attribute = lookup(schema_validation_config.value, "attribute", null)
            }
          }
        }
      }
    }
  }

  dynamic "source_access_configuration" {
    for_each = var.source_access_configuration != null ? var.source_access_configuration : []
    content {
      type = source_access_configuration.value.type
      uri  = source_access_configuration.value.uri
    }
  }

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
