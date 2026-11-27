variable "action" {
  type        = string
  description = "(Required) Action, which will be allowed. lambda:GetLayerVersion value is suggested by AWS documantation."
}

variable "layer_name" {
  type        = string
  description = "(Required) The name or ARN of the Lambda Layer, which you want to grant access to."
}

variable "organization_id" {
  type        = string
  default     = null
  description = "(Optional) An identifier of AWS Organization, which should be able to use your Lambda Layer. principal should be equal to * if organization_id provided."
}

variable "principal" {
  type        = string
  description = "(Required) AWS account ID which should be able to use your Lambda Layer. * can be used here, if you want to share your Lambda Layer widely."
}

variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed. Defaults to the Region set in the provider configuration."
}

variable "statement_id" {
  type        = string
  description = "(Required) The name of Lambda Layer Permission, for example dev-account - human readable note about what is this permission for."
}

variable "version_number" {
  type        = number
  description = "(Required) Version of Lambda Layer, which you want to grant access to. Note: permissions only apply to a single version of a layer."
}

variable "skip_destroy" {
  type        = bool
  default     = null
  description = "(Optional) Whether to retain the layer version permission when the resource is destroyed. Default is false."
}
