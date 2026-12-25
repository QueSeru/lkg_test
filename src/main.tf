module "data_factory" {
  source = "./modules/data_factory"
  api_version = var.api_version
  target_factory_name = var.target_factory_name
  target_resource_group = var.target_resource_group
  reference_storageAccounts_map = var.reference_storageAccounts_map
  reference_linked_service_name_map = var.reference_linked_service_name_map
  reference_integration_runtime_map = var.reference_integration_runtime_map
  reference_pipeline_parameters = var.reference_pipeline_parameters
  trigger_list = var.trigger_list
  systemTopicsName = var.systemTopicsName
  sftp_storage_account = var.sftp_storage_account
  target_subscription_id = var.target_subscription_id
  target_principal_id = var.target_principal_id
  target_pipeline_scops = var.target_pipeline_scops
  custom_role_name = var.custom_role_name
  reference_integration_runtime_name = var.reference_integration_runtime_name
}

module "api_management" {
  source = "./modules/api_management"
  target_resource_group = var.target_resource_group
  target_api_management = var.target_api_management
  apim_api_version = var.apim_api_version
  apim_api_headers = var.apim_api_headers
  apim_api_key_vault_list = var.apim_api_key_vault_list
  apim_product_to_api = var.apim_product_to_api
}
