variable "function_name" {
  type        = string
  description = "(Required) Lambda Function name or ARN."
}

variable "function_version" {
  type        = string
  description = "(Required) Lambda function version for which you are creating the alias. Pattern: ($LATEST|[0-9]+)."
}

variable "name" {
  type        = string
  description = "(Required) Name for the alias you are creating. Pattern: (?!^[0-9]+$)([a-zA-Z0-9-_]+)"
}

variable "description" {
  type        = string
  default     = null
  description = "(Optional) Description of the alias."
}

variable "routing_config" {
  type = object({
    additional_version_weights = optional(map(number))
    # (Optional) A map that defines the proportion of events that should be sent to different versions of a lambda function.
  })
  default     = null
  description = "(Optional) The Lambda alias' route configuration settings."
}

variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed. Defaults to the Region set in the provider configuration."
}

variable "timeouts" {
  type = object({
    update = optional(string)
    # Default 15 minutes
  })
  default     = null
  description = "(Optional) Timeouts for the service."
}
