<!-- BEGIN_TF_DOCS-->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | 1.11.4 |
| <a name="requirement_azapi"></a> [azapi](#requirement\_azapi) | =2.3.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | =4.22.0 |

## Providers

No providers.

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_api_management"></a> [api\_management](#module\_api\_management) | ./modules/api_management | n/a |
| <a name="module_data_factory"></a> [data\_factory](#module\_data\_factory) | ./modules/data_factory | n/a |

## Resources

No resources.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_api_version"></a> [api\_version](#input\_api\_version) | API バージョン | `string` | n/a | yes |
| <a name="input_apim_api_headers"></a> [apim\_api\_headers](#input\_apim\_api\_headers) | n/a | <pre>map(object({<br/>    name   = string<br/>    header = string<br/>    serviceurl = string<br/>    operation = string<br/>  }))</pre> | n/a | yes |
| <a name="input_apim_api_key_vault_list"></a> [apim\_api\_key\_vault\_list](#input\_apim\_api\_key\_vault\_list) | n/a | <pre>map(object({<br/>    displayName = string<br/>    keyVaultName = string<br/>    keySecret  = string<br/>  }))</pre> | n/a | yes |
| <a name="input_apim_api_version"></a> [apim\_api\_version](#input\_apim\_api\_version) | Azure Apiversion ID | `string` | n/a | yes |
| <a name="input_apim_product_to_api"></a> [apim\_product\_to\_api](#input\_apim\_product\_to\_api) | n/a | <pre>map(object({<br/>    productName = string<br/>    apiName = string<br/>  }))</pre> | n/a | yes |
| <a name="input_reference_integration_runtime_map"></a> [reference\_integration\_runtime\_map](#input\_reference\_integration\_runtime\_map) | n/a | `map(string)` | n/a | yes |
| <a name="input_reference_linked_service_name_map"></a> [reference\_linked\_service\_name\_map](#input\_reference\_linked\_service\_name\_map) | n/a | `map(string)` | n/a | yes |
| <a name="input_reference_pipeline_parameters"></a> [reference\_pipeline\_parameters](#input\_reference\_pipeline\_parameters) | n/a | `map(map(string))` | n/a | yes |
| <a name="input_reference_storageAccounts_map"></a> [reference\_storageAccounts\_map](#input\_reference\_storageAccounts\_map) | n/a | `map(string)` | n/a | yes |
| <a name="input_sftp_storage_account"></a> [sftp\_storage\_account](#input\_sftp\_storage\_account) | n/a | `string` | n/a | yes |
| <a name="input_systemTopicsName"></a> [systemTopicsName](#input\_systemTopicsName) | n/a | `map(string)` | n/a | yes |
| <a name="input_target_api_management"></a> [target\_api\_management](#input\_target\_api\_management) | Azure Apimanagement ID | `string` | n/a | yes |
| <a name="input_target_factory_name"></a> [target\_factory\_name](#input\_target\_factory\_name) | デプロイ先ファクトリー名 | `string` | n/a | yes |
| <a name="input_target_resource_group"></a> [target\_resource\_group](#input\_target\_resource\_group) | デプロイ先リソースグループ | `string` | n/a | yes |
| <a name="input_trigger_list"></a> [trigger\_list](#input\_trigger\_list) | n/a | `map(map(string))` | n/a | yes |

## Outputs

No outputs.
<!-- END_TF_DOCS  -->
