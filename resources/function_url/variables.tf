variable "authorization_type" {
  type        = string
  description = "(Required) The type of authentication that the function URL uses. Set to AWS_IAM to restrict access to authenticated IAM users only. Set to NONE to bypass IAM authentication and create a public endpoint. See the AWS documentation for more details."
}

variable "cors" {
  type = object({
    allow_credentials = optional(bool)
    # (Optional) Whether to allow cookies or other credentials in requests to the function URL. The default is false.
    allow_headers = optional(list(string))
    # (Optional) The HTTP headers that origins can include in requests to the function URL. For example: ["date", "keep-alive", "x-custom-header"].
    allow_methods = optional(list(string))
    # (Optional) The HTTP methods that are allowed when calling the function URL. For example: ["GET", "POST", "DELETE"], or the wildcard character (["*"]).
    allow_origins = optional(list(string))
    # (Optional) The origins that can access the function URL. You can list any number of specific origins (or the wildcard character ("*")), separated by a comma. For example: ["https://www.example.com", "http://localhost:60905"].
    expose_headers = optional(list(string))
    # (Optional) The HTTP headers in your function response that you want to expose to origins that call the function URL.
    max_age = optional(number)
    # (Optional) The maximum amount of time, in seconds, that web browsers can cache results of a preflight request. By default, this is set to 0, which means that the browser doesn't cache results. The maximum value is 86400.
  })
  default     = null
  description = "(Optional) The cross-origin resource sharing (CORS) settings for the function URL."
}

variable "function_name" {
  type        = string
  description = "(Required) The name (or ARN) of the Lambda function."
}

variable "invoke_mode" {
  type        = string
  default     = null
  description = "(Optional) Determines how the Lambda function responds to an invocation. Valid values are BUFFERED (default) and RESPONSE_STREAM. "
}

variable "qualifier" {
  type        = string
  default     = null
  description = "(Optional) The alias name or $LATEST."
}

variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed. Defaults to the Region set in the provider configuration."
}

variable "timeouts" {
  type = object({
    create = optional(string)
  })
  default     = null
  description = "(Optional) Timeouts for the service."
}
