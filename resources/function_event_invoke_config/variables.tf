variable "function_name" {
  type        = string
  description = "(Required) Name or Amazon Resource Name (ARN) of the Lambda Function, omitting any version or alias qualifier."
}

variable "destination_config" {
  type = object({
    on_failure = optional(object({
      # (Optional) Configuration block with destination configuration for failed asynchronous invocations.
      destination = string
      # (Required) Amazon Resource Name (ARN) of the destination resource.
    }))

    on_success = optional(object({
      # (Optional) Configuration block with destination configuration for successful asynchronous invocations.
      destination = string
      # (Required) Amazon Resource Name (ARN) of the destination resource.
    }))
  })
  default     = null
  description = "(Optional) Configuration block with destination configuration."
}

variable "maximum_event_age_in_seconds" {
  type        = number
  default     = null
  description = "(Optional) Maximum age of a request that Lambda sends to a function for processing. Valid values are between 60 and 21600."
}

variable "maximum_retry_attempts" {
  type        = number
  default     = null
  description = "(Optional) Maximum number of times to retry when the function returns an error. Valid values are between 0 and 2."
}

variable "qualifier" {
  type        = string
  default     = null
  description = "(Optional) Lambda Function published version, $LATEST, or Lambda Alias name."
}

variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed. Defaults to the Region set in the provider configuration."
}
