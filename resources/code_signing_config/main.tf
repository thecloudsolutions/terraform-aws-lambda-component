resource "aws_lambda_code_signing_config" "this" {
  allowed_publishers {
    signing_profile_version_arns = var.allowed_publishers.signing_profile_version_arns
  }

  description = var.description

  dynamic "policies" {
    for_each = var.policies != null ? [var.policies] : []
    content {
      untrusted_artifact_on_deployment = policies.value.untrusted_artifact_on_deployment
    }
  }

  region = var.region

  tags = var.tags
}
