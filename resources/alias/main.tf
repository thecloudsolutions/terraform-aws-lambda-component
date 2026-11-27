resource "aws_lambda_alias" "this" {
  function_name    = var.function_name
  function_version = var.function_version
  name             = var.name
  description      = var.description
  region           = var.region

  dynamic "routing_config" {
    for_each = var.routing_config != null ? [var.routing_config] : []
    content {
      additional_version_weights = lookup(routing_config.value, "additional_version_weights", null)
    }
  }

  dynamic "timeouts" {
    for_each = var.timeouts != null ? [var.timeouts] : []
    content {
      update = lookup(timeouts.value, "update", null)
    }
  }
}
