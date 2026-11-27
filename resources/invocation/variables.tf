variable "function_name" {
  type        = string
  description = "(Required) Name of the lambda function."
}

variable "input" {
  type        = string
  description = "(Required) JSON payload to the lambda function."
}

variable "lifecycle_scope" {
  type        = string
  default     = null
  description = "(Optional) Lifecycle scope of the resource to manage. Valid values are CREATE_ONLY and CRUD. Defaults to CREATE_ONLY. CREATE_ONLY will invoke the function only on creation or replacement. CRUD will invoke the function on each lifecycle event, and augment the input JSON payload with additional lifecycle information."
}

variable "qualifier" {
  type        = string
  default     = null
  description = "(Optional) Qualifier (i.e., version) of the lambda function. Defaults to $LATEST."
}

variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed. Defaults to the Region set in the provider configuration."
}

variable "tenant_id" {
  type        = string
  default     = null
  description = "(Optional) Tenant ID from which to serve the invocation."
}

variable "terraform_key" {
  type        = string
  default     = null
  description = "(Optional) The JSON key used to store lifecycle information in the input JSON payload. Defaults to tf. This additional key is only included when lifecycle_scope is set to CRUD."
}

variable "triggers" {
  type        = map(string)
  default     = null
  description = "(Optional) Map of arbitrary keys and values that, when changed, will trigger a re-invocation. To force a re-invocation without changing these keys/values, use the terraform taint command."
}
