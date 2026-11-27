variable "function_name" {
  type        = string
  description = "(Required) Name or ARN of the Lambda function."
}

variable "qualifier" {
  type        = string
  default     = null
  description = "(Optional) Function version to manage. This can be $LATEST or a published version number. Defaults to $LATEST."
}

variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed. Defaults to the Region set in the provider configuration."
}

variable "runtime_version_arn" {
  type        = string
  default     = null
  description = "(Optional) ARN of the runtime version. Only required when update_runtime_on is Manual."
}

variable "update_runtime_on" {
  type        = string
  default     = null
  description = "(Optional) Runtime update mode. Valid values are Auto, FunctionUpdate, and Manual. When a function is created, the default mode is Auto."
}
