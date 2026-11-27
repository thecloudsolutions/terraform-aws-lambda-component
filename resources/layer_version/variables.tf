variable "layer_name" {
  type        = string
  description = "(Required) Unique name for your Lambda Layer"
}

variable "compatible_architectures" {
  type        = list(string)
  default     = null
  description = "(Optional) List of Architectures this layer is compatible with. Currently x86_64 and arm64 can be specified."
}

variable "compatible_runtimes" {
  type        = list(string)
  default     = null
  description = "(Optional) List of Runtimes this layer is compatible with. Up to 5 runtimes can be specified."
}

variable "description" {
  type        = string
  default     = null
  description = "(Optional) Description of what your Lambda Layer does."
}

variable "filename" {
  type        = string
  default     = null
  description = "(Optional) Path to the function's deployment package within the local filesystem. If defined, The s3_-prefixed options cannot be used."
}

variable "license_info" {
  type        = string
  default     = null
  description = "(Optional) License info for your Lambda Layer."
}

variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed. Defaults to the Region set in the provider configuration."
}

variable "s3_bucket" {
  type        = string
  default     = null
  description = "(Optional) S3 bucket location containing the function's deployment package. Conflicts with filename. This bucket must reside in the same AWS region where you are creating the Lambda function."
}

variable "s3_key" {
  type        = string
  default     = null
  description = "(Optional) S3 key of an object containing the function's deployment package. Conflicts with filename."
}

variable "s3_object_version" {
  type        = string
  default     = null
  description = "(Optional) Object version containing the function's deployment package. Conflicts with filename."
}

variable "skip_destroy" {
  type        = bool
  default     = false
  description = "(Optional) Whether to retain the old version of a previously deployed Lambda Layer. Default is false. When this is not set to true, changing any of compatible_architectures, compatible_runtimes, description, filename, layer_name, license_info, s3_bucket, s3_key, s3_object_version, or source_code_hash forces deletion of the existing layer version and creation of a new layer version."
}

variable "source_code_hash" {
  type        = string
  default     = null
  description = "(Optional) Used to trigger updates. Must be set to a base64-encoded SHA256 hash of the package file specified with either filename or s3_key. The usual way to set this is {filebase64sha256(file.zip)} (Terraform 0.11.12 or later) or {base64sha256(file(file.zip))} (Terraform 0.11.11 and earlier), where file.zip is the local filename of the lambda layer source archive."
}
