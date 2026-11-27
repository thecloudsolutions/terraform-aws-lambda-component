variable "function_name" {
  type        = string
  description = "(Required) Name or Amazon Resource Name (ARN) of the Lambda Function."
}

variable "provisioned_concurrent_executions" {
  type        = number
  description = "(Required) Amount of capacity to allocate. Must be greater than or equal to 1."
}

variable "qualifier" {
  type        = string
  description = "(Required) Lambda Function version or Lambda Alias name."
}

variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed. Defaults to the Region set in the provider configuration."
}

variable "skip_destroy" {
  type        = bool
  default     = null
  description = "(Optional) Whether to retain the provisoned concurrency configuration upon destruction. Defaults to false. If set to true, the resource in simply removed from state instead."
}

variable "timeouts" {
  type = object({
    create = optional(string)
    # Default 15 minutes
    update = optional(string)
    # Default 15 minutes
  })
  default     = null
  description = "(Optional) Timeouts for the service."
}
