variable "amazon_managed_kafka_event_source_config" {
  type = object({
    consumer_group_id = optional(string)
    # (Optional) A Kafka consumer group ID between 1 and 200 characters for use when creating this event source mapping. If one is not specified, this value will be automatically generated.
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
  })
  default     = null
  description = "(Optional) Additional configuration block for Amazon Managed Kafka sources. Incompatible with self_managed_event_source and self_managed_kafka_event_source_config."
}

variable "batch_size" {
  type        = number
  default     = null
  description = "(Optional) The largest number of records that Lambda will retrieve from your event source at the time of invocation. Defaults to 100 for DynamoDB, Kinesis, MQ and MSK, 10 for SQS."
}

variable "bisect_batch_on_function_error" {
  type        = bool
  default     = null
  description = "(Optional) If the function returns an error, split the batch in two and retry. Only available for stream sources (DynamoDB and Kinesis). Defaults to false."
}

variable "destination_config" {
  type = object({
    on_failure = optional(object({
      # (Optional) The destination configuration for failed invocations.
      destination_arn = string
      # (Required) The Amazon Resource Name (ARN) of the destination resource.
    }))
  })
  default     = null
  description = "(Optional) An Amazon SQS queue, Amazon SNS topic or Amazon S3 bucket (only available for Kafka sources) destination for failed records. Only available for stream sources (DynamoDB and Kinesis) and Kafka sources (Amazon MSK and Self-managed Apache Kafka)."
}

variable "document_db_event_source_config" {
  type = object({
    collection_name = optional(string)
    # (Optional) The name of the collection to consume within the database. If you do not specify a collection, Lambda consumes all collections.
    database_name = string
    # (Required) The name of the database to consume within the DocumentDB cluster.
    full_document = optional(string)
    # (Optional) Determines what DocumentDB sends to your event stream during document update operations. If set to UpdateLookup, DocumentDB sends a delta describing the changes, along with a copy of the entire document. Otherwise, DocumentDB sends only a partial document that contains the changes. Valid values: UpdateLookup, Default
  })
  default     = null
  description = "(Optional) Configuration settings for a DocumentDB event source."
}

variable "enabled" {
  type        = bool
  default     = null
  description = "(Optional) Determines if the mapping will be enabled on creation. Defaults to true."
}

variable "event_source_arn" {
  type        = string
  default     = null
  description = "(Optional) The event source ARN - this is required for Kinesis stream, DynamoDB stream, SQS queue, MQ broker, MSK cluster or DocumentDB change stream. It is incompatible with a Self Managed Kafka source."
}

variable "filter_criteria" {
  type = object({
    filter = optional(set(object({
      # (Optional) A set of up to 5 filter. If an event satisfies at least one, Lambda sends the event to the function or adds it to the next batch.
      pattern = optional(string)
      # (Optional) A filter pattern up to 4096 characters.
    })), [])
  })
  default     = null
  description = "(Optional) The criteria to use for event filtering Kinesis stream, DynamoDB stream, SQS queue event sources."
}

variable "function_name" {
  type        = string
  description = "(Required) The name or the ARN of the Lambda function that will be subscribing to events."
}

variable "function_response_types" {
  type        = set(string)
  default     = []
  description = "(Optional) A list of current response type enums applied to the event source mapping for AWS Lambda checkpointing. Only available for SQS and stream sources (DynamoDB and Kinesis). Valid values: ReportBatchItemFailures."
}

variable "kms_key_arn" {
  type        = string
  default     = null
  description = "(Optional) ARN of the KMS key Lambda uses to encrypt filter criteria."
}

variable "maximum_batching_window_in_seconds" {
  type        = number
  default     = null
  description = "(Optional) The maximum amount of time to gather records before invoking the function, in seconds (between 0 and 300). Records will continue to buffer (or accumulate in the case of an SQS queue event source) until either maximum_batching_window_in_seconds expires or batch_size has been met. For streaming event sources, defaults to as soon as records are available in the stream. If the batch it reads from the stream/queue only has one record in it, Lambda only sends one record to the function. Only available for stream sources (DynamoDB and Kinesis) and SQS standard queues."
}

variable "maximum_record_age_in_seconds" {
  type        = number
  default     = null
  description = "(Optional) The maximum age of a record that Lambda sends to a function for processing. Only available for stream sources (DynamoDB and Kinesis). Must be either -1 (forever, and the default value) or between 60 and 604800 (inclusive)."
}

variable "maximum_retry_attempts" {
  type        = number
  default     = null
  description = "(Optional) The maximum number of times to retry when the function returns an error. Only available for stream sources (DynamoDB and Kinesis). Minimum and default of -1 (forever), maximum of 10000."
}

variable "metrics_config" {
  type = object({
    metrics = set(string)
  })
  default     = null
  description = "(Optional) CloudWatch metrics configuration for the event source."
}

variable "parallelization_factor" {
  type        = number
  default     = null
  description = "(Optional) The number of batches to process from each shard concurrently. Only available for stream sources (DynamoDB and Kinesis). Minimum and default of 1, maximum of 10."
}

variable "provisioned_poller_config" {
  type = object({
    maximum_pollers   = optional(number)
    minimum_pollers   = optional(number)
    poller_group_name = optional(string)
  })
  default     = null
  description = "(Optional) Event poller configuration for Amazon MSK or self-managed Kafka sources."
}

variable "queues" {
  type        = list(string)
  default     = []
  description = "(Optional) The name of the Amazon MQ broker destination queue to consume. Only available for MQ sources. The list must contain exactly one queue name."
}

variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed. Defaults to the Region set in the provider configuration."
}

variable "scaling_config" {
  type = object({
    maximum_concurrency = optional(number)
    # (Optional) Limits the number of concurrent instances that the Amazon SQS event source can invoke. Must be greater than or equal to 2. See Configuring maximum concurrency for Amazon SQS event sources. You need to raise a Service Quota Ticket to increase the concurrency beyond 1000.
  })
  default     = null
  description = "(Optional) Scaling configuration of the event source. Only available for SQS queues."
}

variable "self_managed_event_source" {
  type = object({
    endpoints = map(string)
    # (Required) A map of endpoints for the self managed source. For Kafka self-managed sources, the key should be KAFKA_BOOTSTRAP_SERVERS and the value should be a string with a comma separated list of broker endpoints.
  })
  default     = null
  description = "(Optional) For Self Managed Kafka sources, the location of the self managed cluster. If set, configuration must also include source_access_configuration. "
}

variable "self_managed_kafka_event_source_config" {
  type = object({
    consumer_group_id = optional(string)
    # (Optional) A Kafka consumer group ID between 1 and 200 characters for use when creating this event source mapping. If one is not specified, this value will be automatically generated.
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
  })
  default     = null
  description = "(Optional) Additional configuration block for Self Managed Kafka sources. Incompatible with event_source_arn and amazon_managed_kafka_event_source_config."
}

variable "source_access_configuration" {
  type = set(object({
    type = string
    # (Required) The type of authentication protocol, VPC components, or virtual host for your event source
    uri = string
    # (Required) The URI for this configuration. For type VPC_SUBNET the value should be subnet:subnet_id where subnet_id is the value you would find in an aws_subnet resource's id attribute. For type VPC_SECURITY_GROUP the value should be security_group:security_group_id where security_group_id is the value you would find in an aws_security_group resource's id attribute.
  }))
  default     = []
  description = "(Optional) For Self Managed Kafka sources, the access configuration for the source. If set, configuration must also include self_managed_event_source."
}

variable "starting_position" {
  type        = string
  default     = null
  description = "(Optional) The position in the stream where AWS Lambda should start reading. Must be one of AT_TIMESTAMP (Kinesis only), LATEST or TRIM_HORIZON if getting events from Kinesis, DynamoDB, MSK or Self Managed Apache Kafka. Must not be provided if getting events from SQS."
}

variable "starting_position_timestamp" {
  type        = string
  default     = null
  description = "(Optional) A timestamp in RFC3339 format of the data record which to start reading when using starting_position set to AT_TIMESTAMP. If a record with this exact timestamp does not exist, the next later record is chosen. If the timestamp is older than the current trim horizon, the oldest available record is chosen."
}

variable "topics" {
  type        = set(string)
  default     = []
  description = "(Optional) The name of the Kafka topics. Only available for MSK sources. A single topic name must be specified."
}

variable "tumbling_window_in_seconds" {
  type        = number
  default     = null
  description = "(Optional) The duration in seconds of a processing window for AWS Lambda streaming analytics. The range is between 1 second up to 900 seconds. Only available for stream sources (DynamoDB and Kinesis)."
}

variable "use_resource_timeout_for_propagation" {
  type        = bool
  default     = null
  description = "(Optional) Whether to use configurable resource timeouts for eventually consistent Lambda API operations."
}

variable "tags" {
  type        = map(string)
  default     = null
  description = "(Optional) A map of tags assigned to the resource."
}

variable "timeouts" {
  type = object({
    create = optional(string)
    # Default 10 minutes
    update = optional(string)
    # Default 10 minutes
    delete = optional(string)
    # Default 5 minutes
  })
  default     = null
  description = "(Optional) Timeouts for the service."
}
