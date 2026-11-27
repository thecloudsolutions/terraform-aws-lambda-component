variable "function_name" {
  type        = string
  description = "(Required) Name of the Lambda function."
}

variable "recursive_loop" {
  type        = string
  description = "(Required) Lambda function recursion configuration. Valid values are Allow and Terminate."
}

variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed. Defaults to the Region set in the provider configuration."
}
