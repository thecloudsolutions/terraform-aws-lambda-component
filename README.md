<!-- markdownlint-disable -->
[![Release](https://img.shields.io/github/v/release/thecloudsolutions/terraform-aws-lambda-component?style=for-the-badge&color=6150E8)](https://github.com/thecloudsolutions/terraform-aws-lambda-component/releases)
[![Commit](https://img.shields.io/github/last-commit/thecloudsolutions/terraform-aws-lambda-component?style=for-the-badge&color=FF9800)](https://github.com/thecloudsolutions/terraform-aws-lambda-component/commits)
[![Issues](https://img.shields.io/github/issues/thecloudsolutions/terraform-aws-lambda-component?style=for-the-badge&color=BB019E)](https://github.com/thecloudsolutions/terraform-aws-lambda-component/issues)
[![Terraform](https://img.shields.io/badge/IaC-Terraform-009FD2?style=for-the-badge)](#requirements)
[![License](https://img.shields.io/github/license/thecloudsolutions/terraform-aws-lambda-component?style=for-the-badge&color=3FB950)](https://github.com/thecloudsolutions/terraform-aws-lambda-component/blob/main/LICENSE)

# terraform-aws-lambda-component

[![Cloud Solutions Banner][banner]](https://thecloudsolutions.com/)

[![Sponsor Us](https://img.shields.io/badge/sponsor_us-FF9800?style=for-the-badge)](https://github.com/sponsors/thecloudsolutions)
[![Hire Us](https://img.shields.io/badge/hire_us-009FD2?style=for-the-badge)](https://thecloudsolutions.com/contact-us)
[![Maintained By](https://img.shields.io/badge/maintained_by-Cloud_Solutions-6150E8?style=for-the-badge)](https://thecloudsolutions.com/)

## Description

Terraform component that creates and manages AWS Lambda functions, layer versions, aliases, resource-based permissions, event source mappings, and function URLs. Supports configurable runtimes, memory, timeouts, environment variables, deployment packages, code signing configuration, asynchronous invocation settings, provisioned concurrency, runtime management, and recursion controls.

## Variable Naming

In all Cloud Solutions **components** and **modules**, we intentionally use the _map suffix for input variables that accept map(object(...)).

For example:
```hcl
variable "lambda_map" {
  type        = map(object({ ... }))
  description = "Keyed collection of lambda definitions"
}
```
⚠️ This is a deliberate deviation from [Terraform Style Guide](https://developer.hashicorp.com/terraform/language/syntax/style).

We fully acknowledge that this naming convention does not follow the Terraform style guide, which recommends naming variables based on what they represent, not how they're implemented. We understand this, and want to emphasize:

1. This is a deliberate, informed decision, not an oversight.
2. Our primary goal is clarity and consistency for developers using our modules.
3. The intent is to give users immediate understanding of what kind of structure they're supplying.

### ✅ Why we made this decision (for our components and modules only)

This convention exists only within our components and modules structure. Here's why it works well for us:

1. Instant clarity for users - The _map suffix immediately signals that the variable supports multiple instances, each keyed by name. This avoids confusion around whether a variable is singular or plural.
2. Uniformity across all resources - Instead of struggling with awkward plurals (like kmses, rdses, vpcs, cloudfronts, account_managements) or inconsistent suffixes (_configs, _definitions, etc.), we use one simple, predictable pattern.
3. Avoids naming collisions - The _map suffix never conflicts with native Terraform or AWS resource types.
4. Future-proof for contributors - When contributors see _map, they can safely assume the structure is a map(object(...)) without checking variables.tf.

### 🙌 What this means for contributors

If you're contributing to Cloud Solutions components or modules, please:

1. Use the _map suffix when introducing a new map(object(...)) variable.
2. Follow the naming pattern consistently: rds_map, vpc_map, cloudfront_map, etc.
3. Don't apply this convention to Terraform projects outside components or modules - it's a local convention, not a global best practice.

If you have strong opinions or ideas for evolving this standard, you're welcome to open a discussion.

## Usage

```hcl
module "terraform-aws-lambda-component" {
  source = "git::https://github.com/thecloudsolutions/terraform-aws-lambda-component.git"
  # Cloud Solutions recommends to pin every module to a specific version
  # ?ref=x.x.x

  # Required variables
  lambda_map = {
    key = <value>
  }
}
```

> [!IMPORTANT]
> In our examples we don't pin modules to specific versions to keep the documentation aligned with the latest releases.
> However, for your own projects, we recommend to pin each module to the exact version you're using. This approach helps maintain the stability of your infrastructure.
> Additionally, adopting a structured process for version updates will help prevent unexpected changes.

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.15.8 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 6.60.0 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_lambda"></a> [lambda](#module\_lambda) | ./module | n/a |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_lambda_map"></a> [lambda\_map](#input\_lambda\_map) | Keyed collection of lambda definitions | <pre>map(object({<br/>    function = optional(object({<br/>      function_name = string<br/>      role          = string<br/>      architectures = optional(list(string))<br/>      capacity_provider_config = optional(object({<br/>        lambda_managed_instances_capacity_provider_config = object({<br/>          capacity_provider_arn                     = string<br/>          execution_environment_memory_gib_per_vcpu = optional(number)<br/>          per_execution_environment_max_concurrency = optional(number)<br/>        })<br/>      }))<br/>      code_sha256             = optional(string)<br/>      code_signing_config_arn = optional(string)<br/><br/>      dead_letter_config = optional(object({<br/>        target_arn = string<br/>      }))<br/>      description = optional(string)<br/><br/>      durable_config = optional(object({<br/>        execution_timeout = number<br/>        retention_period  = optional(number)<br/>      }))<br/><br/>      environment = optional(object({<br/>        variables = optional(map(string))<br/>      }))<br/><br/>      ephemeral_storage = optional(object({<br/>        size = number<br/>      }))<br/><br/>      file_system_config = optional(object({<br/>        arn              = string<br/>        local_mount_path = string<br/>      }))<br/><br/>      filename = optional(string)<br/>      handler  = optional(string)<br/><br/>      image_config = optional(object({<br/>        command           = optional(list(string))<br/>        entry_point       = optional(list(string))<br/>        working_directory = optional(string)<br/>      }))<br/><br/>      image_uri          = optional(string)<br/>      kms_key_arn        = optional(string)<br/>      layers             = optional(list(string))<br/>      layer_custom_names = optional(list(string))<br/><br/>      logging_config = optional(object({<br/>        log_format            = string<br/>        application_log_level = optional(string)<br/>        log_group             = optional(string)<br/>        system_log_level      = optional(string)<br/>      }))<br/><br/>      memory_size                        = optional(number)<br/>      package_type                       = optional(string)<br/>      publish                            = optional(bool)<br/>      publish_to                         = optional(string)<br/>      region                             = optional(string)<br/>      replace_security_groups_on_destroy = optional(bool)<br/>      replacement_security_group_ids     = optional(set(string))<br/>      reserved_concurrent_executions     = optional(number)<br/>      runtime                            = optional(string)<br/>      s3_bucket                          = optional(string)<br/>      s3_key                             = optional(string)<br/>      s3_object_version                  = optional(string)<br/>      skip_destroy                       = optional(bool)<br/>      source_code_hash                   = optional(string)<br/>      source_kms_key_arn                 = optional(string)<br/><br/>      snap_start = optional(object({<br/>        apply_on = string<br/>      }))<br/><br/>      timeout = optional(number)<br/><br/>      tenancy_config = optional(object({<br/>        tenant_isolation_mode = string<br/>      }))<br/><br/>      tracing_config = optional(object({<br/>        mode = string<br/>      }))<br/><br/>      vpc_config = optional(object({<br/>        ipv6_allowed_for_dual_stack = optional(bool)<br/>        security_group_ids          = set(string)<br/>        subnet_ids                  = set(string)<br/>      }))<br/><br/>      use_resource_timeout_for_propagation = optional(bool)<br/><br/>      tags = optional(map(string))<br/><br/>      timeouts = optional(object({<br/>        create = optional(string)<br/>        update = optional(string)<br/>        delete = optional(string)<br/>      }))<br/><br/>    }))<br/><br/>    layer_versions = optional(map(object({<br/>      layer_name               = string<br/>      compatible_architectures = optional(list(string))<br/>      compatible_runtimes      = optional(list(string))<br/>      description              = optional(string)<br/>      filename                 = optional(string)<br/>      license_info             = optional(string)<br/>      region                   = optional(string)<br/>      s3_bucket                = optional(string)<br/>      s3_key                   = optional(string)<br/>      s3_object_version        = optional(string)<br/>      skip_destroy             = optional(bool)<br/>      source_code_hash         = optional(string)<br/>    })), {})<br/><br/>    permissions = optional(map(object({<br/>      action                   = string<br/>      principal                = string<br/>      function_name            = optional(string)<br/>      alias_custom_name        = optional(string)<br/>      event_source_token       = optional(string)<br/>      function_url_auth_type   = optional(string)<br/>      invoked_via_function_url = optional(bool)<br/>      principal_org_id         = optional(string)<br/>      qualifier                = optional(string)<br/>      region                   = optional(string)<br/>      source_account           = optional(string)<br/>      source_arn               = optional(string)<br/>      statement_id             = optional(string)<br/>      statement_id_prefix      = optional(string)<br/><br/>      timeouts = optional(object({<br/>        create = optional(string)<br/>        read   = optional(string)<br/>        delete = optional(string)<br/>      }))<br/>    })), {})<br/><br/>    aliases = optional(map(object({<br/>      name             = string<br/>      function_name    = optional(string)<br/>      function_version = optional(string)<br/>      description      = optional(string)<br/>      region           = optional(string)<br/>      routing_config = optional(object({<br/>        additional_version_weights = optional(map(number))<br/>      }))<br/>      timeouts = optional(object({<br/>        update = optional(string)<br/>      }))<br/>    })), {})<br/><br/>    code_signing_config = optional(object({<br/>      allowed_publishers = object({<br/>        signing_profile_version_arns = set(string)<br/>      })<br/>      description = optional(string)<br/>      policies = optional(object({<br/>        untrusted_artifact_on_deployment = string<br/>      }))<br/>      region = optional(string)<br/>      tags   = optional(map(string))<br/>    }))<br/><br/>    event_source_mappings = optional(map(object({<br/>      function_name     = optional(string)<br/>      alias_custom_name = optional(string)<br/>      amazon_managed_kafka_event_source_config = optional(object({<br/>        consumer_group_id = optional(string)<br/>        schema_registry_config = optional(object({<br/>          access_config = optional(object({<br/>            type = optional(string)<br/>            uri  = optional(string)<br/>          }))<br/>          event_record_format = optional(string)<br/>          schema_registry_uri = optional(string)<br/>          schema_validation_config = optional(set(object({<br/>            attribute = optional(string)<br/>          })), [])<br/>        }))<br/>      }))<br/>      batch_size                     = optional(number)<br/>      bisect_batch_on_function_error = optional(bool)<br/>      destination_config = optional(object({<br/>        on_failure = optional(object({<br/>          destination_arn = string<br/>        }))<br/>      }))<br/>      document_db_event_source_config = optional(object({<br/>        database_name   = string<br/>        collection_name = optional(string)<br/>        full_document   = optional(string)<br/>      }))<br/>      enabled          = optional(bool)<br/>      event_source_arn = optional(string)<br/>      filter_criteria = optional(object({<br/>        filter = optional(set(object({<br/>          pattern = optional(string)<br/>        })), [])<br/>      }))<br/>      function_response_types            = optional(set(string), [])<br/>      kms_key_arn                        = optional(string)<br/>      maximum_batching_window_in_seconds = optional(number)<br/>      maximum_record_age_in_seconds      = optional(number)<br/>      maximum_retry_attempts             = optional(number)<br/>      metrics_config = optional(object({<br/>        metrics = set(string)<br/>      }))<br/>      parallelization_factor = optional(number)<br/>      provisioned_poller_config = optional(object({<br/>        maximum_pollers   = optional(number)<br/>        minimum_pollers   = optional(number)<br/>        poller_group_name = optional(string)<br/>      }))<br/>      queues = optional(list(string), [])<br/>      region = optional(string)<br/>      scaling_config = optional(object({<br/>        maximum_concurrency = optional(number)<br/>      }))<br/>      self_managed_event_source = optional(object({<br/>        endpoints = map(string)<br/>      }))<br/>      self_managed_kafka_event_source_config = optional(object({<br/>        consumer_group_id = optional(string)<br/>        schema_registry_config = optional(object({<br/>          access_config = optional(object({<br/>            type = optional(string)<br/>            uri  = optional(string)<br/>          }))<br/>          event_record_format = optional(string)<br/>          schema_registry_uri = optional(string)<br/>          schema_validation_config = optional(set(object({<br/>            attribute = optional(string)<br/>          })), [])<br/>        }))<br/>      }))<br/>      source_access_configuration = optional(set(object({<br/>        type = string<br/>        uri  = string<br/>      })), [])<br/>      starting_position                    = optional(string)<br/>      starting_position_timestamp          = optional(string)<br/>      topics                               = optional(set(string), [])<br/>      tumbling_window_in_seconds           = optional(number)<br/>      use_resource_timeout_for_propagation = optional(bool)<br/>      tags                                 = optional(map(string))<br/>      timeouts = optional(object({<br/>        create = optional(string)<br/>        update = optional(string)<br/>        delete = optional(string)<br/>      }))<br/>    })), {})<br/><br/>    function_event_invoke_configs = optional(map(object({<br/>      function_name                = optional(string)<br/>      alias_custom_name            = optional(string)<br/>      maximum_event_age_in_seconds = optional(number)<br/>      maximum_retry_attempts       = optional(number)<br/>      qualifier                    = optional(string)<br/>      region                       = optional(string)<br/>      destination_config = optional(object({<br/>        on_failure = optional(object({<br/>          destination = string<br/>        }))<br/>        on_success = optional(object({<br/>          destination = string<br/>        }))<br/>      }))<br/>    })), {})<br/><br/>    function_urls = optional(map(object({<br/>      authorization_type = string<br/>      function_name      = optional(string)<br/>      alias_custom_name  = optional(string)<br/>      invoke_mode        = optional(string)<br/>      qualifier          = optional(string)<br/>      region             = optional(string)<br/>      cors = optional(object({<br/>        allow_credentials = optional(bool)<br/>        allow_headers     = optional(list(string))<br/>        allow_methods     = optional(list(string))<br/>        allow_origins     = optional(list(string))<br/>        expose_headers    = optional(list(string))<br/>        max_age           = optional(number)<br/>      }))<br/>      timeouts = optional(object({<br/>        create = optional(string)<br/>      }))<br/>    })), {})<br/><br/>    provisioned_concurrency_configs = optional(map(object({<br/>      provisioned_concurrent_executions = number<br/>      function_name                     = optional(string)<br/>      alias_custom_name                 = optional(string)<br/>      qualifier                         = optional(string)<br/>      region                            = optional(string)<br/>      skip_destroy                      = optional(bool)<br/>      timeouts = optional(object({<br/>        create = optional(string)<br/>        update = optional(string)<br/>      }))<br/>    })), {})<br/><br/>    runtime_management_configs = optional(map(object({<br/>      function_name       = optional(string)<br/>      qualifier           = optional(string)<br/>      region              = optional(string)<br/>      runtime_version_arn = optional(string)<br/>      update_runtime_on   = optional(string)<br/>    })), {})<br/><br/>    layer_version_permissions = optional(map(object({<br/>      action            = string<br/>      principal         = string<br/>      statement_id      = string<br/>      layer_name        = optional(string)<br/>      layer_custom_name = optional(string)<br/>      version_number    = optional(number)<br/>      organization_id   = optional(string)<br/>      region            = optional(string)<br/>      skip_destroy      = optional(bool)<br/>    })), {})<br/><br/>    function_recursion_config = optional(object({<br/>      recursive_loop = string<br/>      function_name  = optional(string)<br/>      region         = optional(string)<br/>    }))<br/>  }))</pre> | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_lambda_function_arns"></a> [lambda\_function\_arns](#output\_lambda\_function\_arns) | Amazon Resource Name (ARN) identifying your Lambda Function. |
| <a name="output_lambda_function_code_sha256s"></a> [lambda\_function\_code\_sha256s](#output\_lambda\_function\_code\_sha256s) | Base64-encoded SHA-256 hashes of Lambda function deployment packages. |
| <a name="output_lambda_function_invoke_arns"></a> [lambda\_function\_invoke\_arns](#output\_lambda\_function\_invoke\_arns) | ARN to be used for invoking Lambda Function from API Gateway - to be used in aws\_api\_gateway\_integration's uri. |
| <a name="output_lambda_function_last_modified"></a> [lambda\_function\_last\_modified](#output\_lambda\_function\_last\_modified) | Date this resource was last modified. |
| <a name="output_lambda_function_qualified_arns"></a> [lambda\_function\_qualified\_arns](#output\_lambda\_function\_qualified\_arns) | ARN identifying your Lambda Function Version (if versioning is enabled via publish = true). |
| <a name="output_lambda_function_qualified_invoke_arns"></a> [lambda\_function\_qualified\_invoke\_arns](#output\_lambda\_function\_qualified\_invoke\_arns) | Qualified ARN (ARN with lambda version number) to be used for invoking Lambda Function from API Gateway - to be used in aws\_api\_gateway\_integration's uri. |
| <a name="output_lambda_function_response_streaming_invoke_arns"></a> [lambda\_function\_response\_streaming\_invoke\_arns](#output\_lambda\_function\_response\_streaming\_invoke\_arns) | ARNs used to invoke Lambda functions with response streaming. |
| <a name="output_lambda_function_signing_job_arns"></a> [lambda\_function\_signing\_job\_arns](#output\_lambda\_function\_signing\_job\_arns) | ARN of the signing job. |
| <a name="output_lambda_function_signing_profile_version_arns"></a> [lambda\_function\_signing\_profile\_version\_arns](#output\_lambda\_function\_signing\_profile\_version\_arns) | ARN of the signing profile version. |
| <a name="output_lambda_function_snap_start_optimization_statuses"></a> [lambda\_function\_snap\_start\_optimization\_statuses](#output\_lambda\_function\_snap\_start\_optimization\_statuses) | Optimization status of the snap start configuration. Valid values are On and Off. |
| <a name="output_lambda_function_source_code_sizes"></a> [lambda\_function\_source\_code\_sizes](#output\_lambda\_function\_source\_code\_sizes) | Size in bytes of the function .zip file. |
| <a name="output_lambda_function_tags_all"></a> [lambda\_function\_tags\_all](#output\_lambda\_function\_tags\_all) | A map of tags assigned to the resource, including those inherited from the provider default\_tags configuration block. |
| <a name="output_lambda_function_versions"></a> [lambda\_function\_versions](#output\_lambda\_function\_versions) | Latest published version of your Lambda Function. |
| <a name="output_lambda_function_vpc_config_vpc_ids"></a> [lambda\_function\_vpc\_config\_vpc\_ids](#output\_lambda\_function\_vpc\_config\_vpc\_ids) | ID of the VPC. |
| <a name="output_lambda_function_names"></a> [lambda\_function\_names](#output\_lambda\_function\_names) | Name of the lambda function. |
| <a name="output_lambda_layer_version_arns"></a> [lambda\_layer\_version\_arns](#output\_lambda\_layer\_version\_arns) | ARN of the Lambda Layer with version. |
| <a name="output_lambda_layer_version_created_dates"></a> [lambda\_layer\_version\_created\_dates](#output\_lambda\_layer\_version\_created\_dates) | Date this resource was created. |
| <a name="output_lambda_layer_version_code_sha256s"></a> [lambda\_layer\_version\_code\_sha256s](#output\_lambda\_layer\_version\_code\_sha256s) | Base64-encoded SHA-256 hashes of Lambda layer deployment packages. |
| <a name="output_lambda_layer_version_layer_arns"></a> [lambda\_layer\_version\_layer\_arns](#output\_lambda\_layer\_version\_layer\_arns) | ARN of the Lambda Layer without version. |
| <a name="output_lambda_layer_version_signing_job_arns"></a> [lambda\_layer\_version\_signing\_job\_arns](#output\_lambda\_layer\_version\_signing\_job\_arns) | ARN of a signing job. |
| <a name="output_lambda_layer_version_signing_profile_version_arns"></a> [lambda\_layer\_version\_signing\_profile\_version\_arns](#output\_lambda\_layer\_version\_signing\_profile\_version\_arns) | ARN for a signing profile version. |
| <a name="output_lambda_layer_version_source_code_sizes"></a> [lambda\_layer\_version\_source\_code\_sizes](#output\_lambda\_layer\_version\_source\_code\_sizes) | Size in bytes of the function .zip file. |
| <a name="output_lambda_layer_version_versions"></a> [lambda\_layer\_version\_versions](#output\_lambda\_layer\_version\_versions) | Lambda Layer version. |
| <a name="output_lambda_alias_arns"></a> [lambda\_alias\_arns](#output\_lambda\_alias\_arns) | ARNs of the Lambda aliases. |
| <a name="output_lambda_alias_invoke_arns"></a> [lambda\_alias\_invoke\_arns](#output\_lambda\_alias\_invoke\_arns) | Invoke ARNs of the Lambda aliases. |
| <a name="output_lambda_alias_names"></a> [lambda\_alias\_names](#output\_lambda\_alias\_names) | Names of the Lambda aliases. |
| <a name="output_lambda_code_signing_config_arns"></a> [lambda\_code\_signing\_config\_arns](#output\_lambda\_code\_signing\_config\_arns) | ARN of the Lambda code signing configuration. |
| <a name="output_lambda_code_signing_config_ids"></a> [lambda\_code\_signing\_config\_ids](#output\_lambda\_code\_signing\_config\_ids) | Unique identifier of the Lambda code signing configuration. |
| <a name="output_lambda_code_signing_config_last_modified"></a> [lambda\_code\_signing\_config\_last\_modified](#output\_lambda\_code\_signing\_config\_last\_modified) | Date and time the Lambda code signing configuration was last modified. |
| <a name="output_lambda_code_signing_config_tags_all"></a> [lambda\_code\_signing\_config\_tags\_all](#output\_lambda\_code\_signing\_config\_tags\_all) | Map of tags assigned to the Lambda code signing configuration, including inherited provider default tags. |
| <a name="output_lambda_event_source_mapping_arns"></a> [lambda\_event\_source\_mapping\_arns](#output\_lambda\_event\_source\_mapping\_arns) | ARNs of the Lambda event source mappings. |
| <a name="output_lambda_event_source_mapping_function_arns"></a> [lambda\_event\_source\_mapping\_function\_arns](#output\_lambda\_event\_source\_mapping\_function\_arns) | Function ARNs of the Lambda event source mappings. |
| <a name="output_lambda_event_source_mapping_last_modified"></a> [lambda\_event\_source\_mapping\_last\_modified](#output\_lambda\_event\_source\_mapping\_last\_modified) | Dates the Lambda event source mappings were last modified. |
| <a name="output_lambda_event_source_mapping_last_processing_results"></a> [lambda\_event\_source\_mapping\_last\_processing\_results](#output\_lambda\_event\_source\_mapping\_last\_processing\_results) | Results of the last invocations from the Lambda event source mappings. |
| <a name="output_lambda_event_source_mapping_states"></a> [lambda\_event\_source\_mapping\_states](#output\_lambda\_event\_source\_mapping\_states) | States of the Lambda event source mappings. |
| <a name="output_lambda_event_source_mapping_state_transition_reasons"></a> [lambda\_event\_source\_mapping\_state\_transition\_reasons](#output\_lambda\_event\_source\_mapping\_state\_transition\_reasons) | Reasons for state transitions of the Lambda event source mappings. |
| <a name="output_lambda_event_source_mapping_tags_all"></a> [lambda\_event\_source\_mapping\_tags\_all](#output\_lambda\_event\_source\_mapping\_tags\_all) | Maps of tags assigned to the Lambda event source mappings, including inherited provider default tags. |
| <a name="output_lambda_event_source_mapping_uuids"></a> [lambda\_event\_source\_mapping\_uuids](#output\_lambda\_event\_source\_mapping\_uuids) | UUIDs of the Lambda event source mappings. |
| <a name="output_lambda_function_event_invoke_config_ids"></a> [lambda\_function\_event\_invoke\_config\_ids](#output\_lambda\_function\_event\_invoke\_config\_ids) | Fully qualified function names or ARNs of the Lambda event invoke configurations. |
| <a name="output_lambda_function_url_function_arns"></a> [lambda\_function\_url\_function\_arns](#output\_lambda\_function\_url\_function\_arns) | Function ARNs of the Lambda function URLs. |
| <a name="output_lambda_function_urls"></a> [lambda\_function\_urls](#output\_lambda\_function\_urls) | HTTP endpoints of the Lambda function URLs. |
| <a name="output_lambda_function_url_ids"></a> [lambda\_function\_url\_ids](#output\_lambda\_function\_url\_ids) | Generated IDs of the Lambda function URLs. |
| <a name="output_lambda_provisioned_concurrency_config_ids"></a> [lambda\_provisioned\_concurrency\_config\_ids](#output\_lambda\_provisioned\_concurrency\_config\_ids) | Function names and qualifiers of the Lambda provisioned concurrency configurations. |
| <a name="output_lambda_runtime_management_config_function_arns"></a> [lambda\_runtime\_management\_config\_function\_arns](#output\_lambda\_runtime\_management\_config\_function\_arns) | Function ARNs of the Lambda runtime management configurations. |
| <a name="output_lambda_layer_version_permission_ids"></a> [lambda\_layer\_version\_permission\_ids](#output\_lambda\_layer\_version\_permission\_ids) | Layer names and version numbers of the Lambda layer version permissions. |
| <a name="output_lambda_layer_version_permission_policies"></a> [lambda\_layer\_version\_permission\_policies](#output\_lambda\_layer\_version\_permission\_policies) | Policies of the Lambda layer version permissions. |
| <a name="output_lambda_layer_version_permission_revision_ids"></a> [lambda\_layer\_version\_permission\_revision\_ids](#output\_lambda\_layer\_version\_permission\_revision\_ids) | Revision IDs of the Lambda layer version permission policies. |

## Quick Start

The project is under active development, and we welcome all contributors! 🎉
  
Before you start, please review our [Contributor Guidelines](https://github.com/thecloudsolutions/.github/blob/main/CONTRIBUTING.md) to understand the expectations and processes.
  
Follow these steps to get started:
  
---
  
### 1. **Fork the Repository**
- Click the **"Fork"** button on the repository's GitHub page to create a copy under your GitHub account.

> [!TIP]
> If you're new to GitHub, check out the [GitHub Docs](https://docs.github.com/en/get-started) to familiarize yourself with key concepts like forking, branching, and pull requests.
  
### 2. **Clone the Fork**
- Clone your fork to your local machine using:
  ```bash
  git clone https://github.com/<your-username>/<repository-name>.git
  ```
  
### 3. **Create a Branch**
- Create a new branch for your contribution:
  ```bash
  git checkout -b your-feature-name
  ```
  
### 4. **Make Changes**
- Implement your changes in the codebase.
- Ensure you follow the project's style guide and standards.
  
> [!WARNING]
> Always adhere to the project's coding standards and best practices outlined in the [CONTRIBUTING.md](https://github.com/thecloudsolutions/.github/blob/main/CONTRIBUTING.md) file.
    
### 5. **Test Your Changes**
- Run tests to verify your changes locally.
- Follow any project-specific testing instructions.
    
### 6. **Commit Your Changes**
- Stage and commit your changes with a clear and concise message:
  ```bash
  git add .
  git commit -m "Add description of the change"
  ```

> [!NOTE]
> Use meaningful commit messages in the present tense (e.g., "Add feature X" instead of "Added feature X").
  
### 7. **Push Your Branch**
- Push your branch to your fork:
  ```bash
  git push origin your-feature-name
  ```
    
### 8. **Open a Pull Request (PR)**
- Navigate to the original repository and click the **"New Pull Request"** button.
- Select your branch and submit your PR following the [Pull Request template](https://github.com/thecloudsolutions/.github/blob/main/.github/PULL_REQUEST_TEMPLATE/pull_request_template.md).
- Use keywords like `Closes #123` to link your PR to a related issue.
  
### **🎉 Congratulations, you’ve made your first contribution! 🎉**  
We appreciate your effort and look forward to reviewing your work.

## About Us

**Cloud Solutions: Innovating Open Source for AWS & DevOps**

Cloud Solutions creates and maintains free, open-source tools to help startups thrive in the AWS Cloud and DevOps space. Our mission is to make advanced technology accessible to businesses of all sizes.

With years of experience and a commitment to innovation, we design solutions that simplify workflows, encourage collaboration, and drive growth - removing cost barriers along the way. Every contribution brings us closer to a future where technology empowers all.

Your support makes everything we do possible.

Thank you for being part of our journey to empower innovation and build a stronger Open Source future!

## Contributing

The project is under active development, and we welcome all contributors! 🎉 

Before you start, please review our [Contributor Guidelines](CONTRIBUTING.md) to understand the expectations and processes.

## Blog

Link to our [blog](https://thecloudsolutions.com/blog), where you can explore in-depth articles. Gain valuable insights and expert analysis on AWS cloud solution strategies and trends.

## License

The project is 100% Open Source and licensed under the [APACHE2](LICENSE).

## Trademarks

All other trademarks referenced herein are the property of their respective owners.

## Copyrights

Copyright © 2020-2026 [Cloud Solutions](https://thecloudsolutions.com)

[banner]: https://github.com/thecloudsolutions/.github/blob/main/profile/banner.png