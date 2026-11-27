variable "function_name" {
  type        = string
  description = "(Required) Unique name for your Lambda Function."
}

variable "role" {
  type        = string
  description = "(Required) Amazon Resource Name (ARN) of the function's execution role. The role provides the function's identity and access to AWS services and resources."
}

variable "architectures" {
  type        = list(string)
  default     = null
  description = "(Optional) Instruction set architecture for your Lambda function. Valid values are [x86_64] and [arm64]. Default is [x86_64]. Removing this attribute, function's architecture stay the same."
}

variable "capacity_provider_config" {
  type = object({
    lambda_managed_instances_capacity_provider_config = object({
      capacity_provider_arn                     = string
      execution_environment_memory_gib_per_vcpu = optional(number)
      per_execution_environment_max_concurrency = optional(number)
    })
  })
  default     = null
  description = "(Optional) Configuration block for a Lambda Capacity Provider."
}

variable "code_sha256" {
  type        = string
  default     = null
  description = "(Optional) Base64-encoded representation of the source code package used to trigger source-code updates."
}

variable "code_signing_config_arn" {
  type        = string
  default     = null
  description = "(Optional) To enable code signing for this function, specify the ARN of a code-signing configuration. A code-signing configuration includes a set of signing profiles, which define the trusted publishers for this function"
}

variable "dead_letter_config" {
  default     = null
  description = "(Optional) Configuration block. Detailed below."
  type = object({
    target_arn = string
    # (Required) ARN of an SNS topic or SQS queue to notify when an invocation fails. If this option is used, the function's IAM role must be granted suitable access to write to the target object, which means allowing either the sns:Publish or sqs:SendMessage action on this ARN, depending on which service is targeted.
  })
}

variable "description" {
  type        = string
  default     = null
  description = "(Optional) Description of what your Lambda Function does."
}

variable "durable_config" {
  type = object({
    execution_timeout = number
    retention_period  = optional(number)
  })
  default     = null
  description = "(Optional) Configuration block for durable function settings."
}

variable "environment" {
  default     = null
  description = "(Optional) Configuration block."
  type = object({
    variables = optional(map(string))
    # (Optional) Map of environment variables that are accessible from the function code during execution. If provided at least one key must be present.
  })
}

variable "ephemeral_storage" {
  default     = null
  description = "(Optional) The amount of Ephemeral storage(/tmp) to allocate for the Lambda Function in MB. This parameter is used to expand the total amount of Ephemeral storage available, beyond the default amount of 512MB. Detailed below."
  type = object({
    size = number
    # (Required) The size of the Lambda function Ephemeral storage(/tmp) represented in MB. The minimum supported ephemeral_storage value defaults to 512MB and the maximum supported value is 10240MB.
  })
}

variable "file_system_config" {
  default     = null
  description = "(Optional) Configuration block. Connection settings for an EFS file system. Before creating or updating Lambda functions with file_system_config, EFS mount targets must be in available lifecycle state. Use depends_on to explicitly declare this dependency. "
  type = object({
    arn = string
    # (Required) Amazon Resource Name (ARN) of the Amazon EFS Access Point that provides access to the file system.
    local_mount_path = string
    # (Required) Path where the function can access the file system, starting with /mnt/.
  })
}

variable "filename" {
  type        = string
  default     = null
  description = "(Optional) Path to the function's deployment package within the local filesystem. Exactly one of filename, image_uri, or s3_bucket must be specified."
}

variable "handler" {
  type        = string
  default     = null
  description = "(Optional) Function entrypoint in your code."
}

variable "image_config" {
  default     = null
  description = "(Optional) Configuration block"
  type = object({
    command = optional(list(string))
    # (Optional) Parameters that you want to pass in with entry_point.
    entry_point = optional(list(string))
    # (Optional) Entry point to your application, which is typically the location of the runtime executable.
    working_directory = optional(string)
    # (Optional) Working directory.
  })
}

variable "image_uri" {
  type        = string
  default     = null
  description = "(Optional) ECR image URI containing the function's deployment package. Exactly one of filename, image_uri, or s3_bucket must be specified."
}

variable "kms_key_arn" {
  type        = string
  default     = null
  description = "(Optional) Amazon Resource Name (ARN) of the AWS Key Management Service (KMS) key that is used to encrypt environment variables. If this configuration is not provided when environment variables are in use, AWS Lambda uses a default service key. If this configuration is provided when environment variables are not in use, the AWS Lambda API does not save this configuration and Terraform will show a perpetual difference of adding the key. To fix the perpetual difference, remove this configuration."
}

variable "layers" {
  type        = list(string)
  default     = null
  description = "(Optional) List of Lambda Layer Version ARNs (maximum of 5) to attach to your Lambda Function. "
}

variable "logging_config" {
  type = object({
    application_log_level = optional(string)
    # (Optional) for JSON structured logs, choose the detail level of the logs your application sends to CloudWatch when using supported logging libraries.
    log_format = string
    # (Required) select between Text and structured JSON format for your function's logs.
    log_group = optional(string)
    # (Optional) the CloudWatch log group your function sends logs to.
    system_log_level = optional(string)
    # (Optional) for JSON structured logs, choose the detail level of the Lambda platform event logs sent to CloudWatch, such as ERROR, DEBUG, or INFO.
  })
  default     = null
  description = "(Optional) Configuration block used to specify advanced logging settings."
}

variable "memory_size" {
  type        = number
  default     = null
  description = "(Optional) Amount of memory in MB your Lambda Function can use at runtime. Defaults to 128."
}

variable "package_type" {
  type        = string
  default     = null
  description = "(Optional) Lambda deployment package type. Valid values are Zip and Image. Defaults to Zip."
}

variable "publish" {
  type        = bool
  default     = null
  description = "(Optional) Whether to publish creation/change as new Lambda Function Version. Defaults to false."
}

variable "publish_to" {
  type        = string
  default     = null
  description = "(Optional) Whether to publish to an alias or version number. Valid value is LATEST_PUBLISHED."
}

variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed. Defaults to the Region set in the provider configuration."
}

variable "replace_security_groups_on_destroy" {
  type        = bool
  default     = null
  description = "(Optional) Whether to replace security groups on the function VPC configuration before destruction."
}

variable "replacement_security_group_ids" {
  type        = set(string)
  default     = null
  description = "(Optional) Set of security group IDs to assign before function destruction. Requires replace_security_groups_on_destroy."
}

variable "reserved_concurrent_executions" {
  type        = number
  default     = null
  description = "(Optional) Amount of reserved concurrent executions for this lambda function. A value of 0 disables lambda from being triggered and -1 removes any concurrency limitations. Defaults to Unreserved Concurrency Limits -1. "
}

variable "runtime" {
  type        = string
  default     = null
  description = "(Optional) Identifier of the function's runtime."
}

variable "s3_bucket" {
  type        = string
  default     = null
  description = "(Optional) S3 bucket location containing the function's deployment package. This bucket must reside in the same AWS region where you are creating the Lambda function. Exactly one of filename, image_uri, or s3_bucket must be specified. When s3_bucket is set, s3_key is required."
}

variable "s3_key" {
  type        = string
  default     = null
  description = "(Optional) S3 key of an object containing the function's deployment package. When s3_bucket is set, s3_key is required."
}

variable "s3_object_version" {
  type        = string
  default     = null
  description = "(Optional) Object version containing the function's deployment package. Conflicts with filename and image_uri."
}

variable "skip_destroy" {
  type        = bool
  default     = null
  description = "(Optional) Set to true if you do not wish the function to be deleted at destroy time, and instead just remove the function from the Terraform state."
}

variable "source_code_hash" {
  type        = string
  default     = null
  description = "(Optional) Used to trigger updates. Must be set to a base64-encoded SHA256 hash of the package file specified with either filename or s3_key. The usual way to set this is {filebase64sha256(file.zip)} (Terraform 0.11.12 or later) or {base64sha256(file(file.zip))} (Terraform 0.11.11 and earlier), where file.zip is the local filename of the lambda layer source archive."
}

variable "source_kms_key_arn" {
  type        = string
  default     = null
  description = "(Optional) ARN of the KMS key used to encrypt the function ZIP deployment package. Conflicts with image_uri."
}

variable "snap_start" {
  default     = null
  description = "(Optional) Snap start settings for low-latency startups on supported runtimes. Remove this block to delete the associated settings."
  type = object({
    apply_on = string
    # (Required) Conditions where snap start is enabled. Valid values are PublishedVersions.
  })
}

variable "timeout" {
  type        = number
  default     = null
  description = "(Optional) Amount of time your Lambda Function has to run in seconds. Defaults to 3."
}

variable "tenancy_config" {
  type = object({
    tenant_isolation_mode = string
  })
  default     = null
  description = "(Optional, Forces new resource) Configuration block for Lambda tenancy."
}

variable "tracing_config" {
  default     = null
  description = "(Optional) Configuration block"
  type = object({
    mode = string
    # (Required) Whether to sample and trace a subset of incoming requests with AWS X-Ray. Valid values are PassThrough and Active. If PassThrough, Lambda will only trace the request from an upstream service if it contains a tracing header with "sampled=1". If Active, Lambda will respect any tracing header it receives from an upstream service. If no tracing header is received, Lambda will call X-Ray for a tracing decision.
  })
}

variable "vpc_config" {
  default     = null
  description = "(Optional) Configuration block. For network connectivity to AWS resources in a VPC, specify a list of security groups and subnets in the VPC. When you connect a function to a VPC, it can only access resources and the internet through that VPC."
  type = object({
    ipv6_allowed_for_dual_stack = optional(bool)
    # (Optional) Whether to allow outbound IPv6 traffic on VPC functions connected to dual-stack subnets.
    security_group_ids = set(string)
    # (Required) List of security group IDs associated with the Lambda function.
    subnet_ids = set(string)
    # (Required) List of subnet IDs associated with the Lambda function.
  })
}

variable "use_resource_timeout_for_propagation" {
  type        = bool
  default     = null
  description = "(Optional) Whether to use configurable resource timeouts for eventually consistent Lambda API operations."
}

variable "tags" {
  type        = map(string)
  default     = null
  description = "(Optional) A map of tags assigned to all modules."
}

variable "timeouts" {
  default     = null
  description = "(Optional) Timeouts for the service."
  type = object({
    create = optional(string)
    # (Default 10 minutes)
    update = optional(string)
    # (Default 10 minutes)
    delete = optional(string)
    # (Default 10 minutes)
  })
}
