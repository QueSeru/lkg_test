# datafactory--------------------------------------------------------------------------
variable "api_version" {
  type        = string
  description = "API バージョン"
}

variable "target_factory_name" {
  type        = string
  description = "デプロイ先ファクトリー名"
}

variable "target_subscription_id" {
  type        = string
}

variable "target_resource_group" {
  type        = string
  description = "デプロイ先リソースグループ"
}

variable "reference_storageAccounts_map" {
  type = map(string)
}
variable "reference_linked_service_name_map" {
  type = map(string)
}

variable "reference_integration_runtime_map" {
  type = map(string)
}

variable "reference_pipeline_parameters" {
  type = map(map(string))
}

variable "trigger_list" {
  type = map(map(string))
}

variable "systemTopicsName" {
  type = map(string)
}

variable "target_principal_id" {
  type = string
}

variable "target_pipeline_scops" {
  type = list(string)
}

variable "custom_role_name" {
  type = string
}

# apim-------------------------------------------------------------------------

variable "target_api_management" {
  type        = string
  description = "Azure Apimanagement ID"
}

variable "apim_api_version" {
  type        = string
  description = "Azure Apiversion ID"
}

variable "apim_api_headers" {
  type = map(object({
    name   = string
    header = string
    serviceurl = string
    operation = string
  }))
}

variable "apim_api_key_vault_list" {
  type = map(object({
    displayName = string
    keyVaultName = string
    keySecret  = string
  }))
}


variable "apim_product_to_api" {
  type = map(object({
    productName = string
    apiName = string
  }))
}

variable "sftp_storage_account" {
  type = string
}

variable "reference_integration_runtime_name" {
  type = string
}
