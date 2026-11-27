resource "aws_lambda_permission" "this" {
  action                   = var.action
  function_name            = var.function_name
  principal                = var.principal
  event_source_token       = var.event_source_token
  function_url_auth_type   = var.function_url_auth_type
  invoked_via_function_url = var.invoked_via_function_url
  principal_org_id         = var.principal_org_id
  qualifier                = var.qualifier
  region                   = var.region
  source_account           = var.source_account
  source_arn               = var.source_arn
  statement_id             = var.statement_id
  statement_id_prefix      = var.statement_id_prefix

  dynamic "timeouts" {
    for_each = var.timeouts != null ? [var.timeouts] : []
    content {
      create = lookup(timeouts.value, "create", null)
      read   = lookup(timeouts.value, "read", null)
      delete = lookup(timeouts.value, "delete", null)
    }
  }
}
