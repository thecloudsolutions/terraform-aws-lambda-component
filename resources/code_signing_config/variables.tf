variable "allowed_publishers" {
  type = object({
    signing_profile_version_arns = set(string)
    # (Required) The Amazon Resource Name (ARN) for each of the signing profiles. A signing profile defines a trusted user who can sign a code package.
  })
  description = "(Required) A configuration block of allowed publishers as signing profiles for this code signing configuration."
}

variable "description" {
  type        = string
  default     = null
  description = "(Optional) Descriptive name for this code signing configuration."
}

variable "policies" {
  type = object({
    untrusted_artifact_on_deployment = string
    # (Required) Code signing configuration policy for deployment validation failure. If you set the policy to Enforce, Lambda blocks the deployment request if code-signing validation checks fail. If you set the policy to Warn, Lambda allows the deployment and creates a CloudWatch log. Valid values: Warn, Enforce. Default value: Warn.
  })
  default     = null
  description = "(Optional) A configuration block of code signing policies that define the actions to take if the validation checks fail."
}

variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed. Defaults to the Region set in the provider configuration."
}

variable "tags" {
  type        = map(string)
  default     = null
  description = "(Optional) A map of tags assigned to the resource."
}
