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

variable "sftp_storage_account" {
  type = string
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

variable "reference_integration_runtime_name" {
  type = string
}
