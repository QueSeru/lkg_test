# ターゲットデータファクトリーを取得--------------------------------------------------------------
data "azurerm_data_factory" "target_factory" {
  name                = var.target_factory_name
  resource_group_name = var.target_resource_group
}

data "azurerm_resource_group" "sourcegroup" {
  name = var.target_resource_group
}

data "azapi_resource_list" "event_subscriptions" {
  type        = "Microsoft.EventGrid/systemTopics/eventSubscriptions@2021-12-01"
  parent_id   = "${data.azurerm_resource_group.sourcegroup.id}/providers/Microsoft.EventGrid/systemTopics/${var.systemTopicsName[var.sftp_storage_account]}"
}

# dataset
locals {  
  dataset_json_files = fileset("${path.module}/dataset", "*.json")

  processed_datasets = {
    for json_file in local.dataset_json_files :
    json_file => merge(
      jsondecode(file("${path.module}/dataset/${json_file}")),
      {
        properties = merge(
          jsondecode(file("${path.module}/dataset/${json_file}")).properties,
          {
            linkedServiceName = merge(
              jsondecode(file("${path.module}/dataset/${json_file}")).properties.linkedServiceName,
              {
                referenceName = lookup(
                  var.reference_linked_service_name_map,
                  jsondecode(file("${path.module}/dataset/${json_file}")).properties.linkedServiceName.referenceName,
                  jsondecode(file("${path.module}/dataset/${json_file}")).properties.linkedServiceName.referenceName
                )
              }
            )
          }
        )
      }
    )
  }

  # dataflow/*.json ファイルを読み込み
  dataflow_json_files = fileset("${path.module}/dataflow", "*.json")

  processed_dataflows = {
    for json_file in local.dataflow_json_files :
    json_file => {
      name       = jsondecode(file("${path.module}/dataflow/${json_file}")).name
      properties = jsondecode(file("${path.module}/dataflow/${json_file}")).properties
    }
  }

  # pipeline/*.json ファイルを読み込み
  pipeline_json_files = fileset("${path.module}/pipeline", "*.json")

  # パイプライン JSON ファイルを処理し、linkedServiceName.referenceName を置換
  processed_pipelines = {
  for json_file in local.pipeline_json_files :
  json_file => {
    name       = jsondecode(file("${path.module}/pipeline/${json_file}")).name
    properties = merge(
      jsondecode(file("${path.module}/pipeline/${json_file}")).properties,
      {
        activities = [
          for activity in jsondecode(file("${path.module}/pipeline/${json_file}")).properties.activities :
          merge(
            activity,
            contains(keys(activity), "linkedServiceName") ? {
              linkedServiceName = can(activity.linkedServiceName.referenceName) ? merge(
                activity.linkedServiceName,
                {
                  referenceName = lookup(
                    var.reference_linked_service_name_map,
                    activity.linkedServiceName.referenceName,
                    activity.linkedServiceName.referenceName
                  )
                }
              ) : activity.linkedServiceName
            } : {},
            contains(keys(activity), "typeProperties") && contains(keys(activity.typeProperties), "connectVia") ? {
              typeProperties = merge(
                activity.typeProperties,
                {
                  connectVia = merge(
                    activity.typeProperties.connectVia,
                    {
                      referenceName = lookup(
                        var.reference_integration_runtime_map,
                        activity.typeProperties.connectVia.referenceName,
                        activity.typeProperties.connectVia.referenceName
                      )
                    }
                  )
                }
              )
            } : {},
            contains(keys(activity), "type") && activity.type == "ExecuteDataFlow" && contains(keys(activity), "typeProperties") && contains(keys(activity.typeProperties), "compute") ? {
              typeProperties = merge(
                {
                  for properties_key, properties_value in activity.typeProperties :
                    properties_key => properties_value
                    if properties_key != "compute"
                },{
                  integrationRuntime = {
                    referenceName = lookup(
                      var.reference_integration_runtime_map,
                      var.reference_integration_runtime_name,
                      var.reference_integration_runtime_name
                    )
                    type = "IntegrationRuntimeReference"
                  }
                }
              )
            } : {},
            contains(keys(activity), "type") && activity.type == "IfCondition" && contains(keys(activity), "typeProperties") ? {
            typeProperties = merge(
              activity.typeProperties,
              contains(keys(activity.typeProperties), "ifTrueActivities") ? {
                ifTrueActivities = [
                  for sub_activity in activity.typeProperties.ifTrueActivities :
                    merge(
                      sub_activity,
                      contains(keys(sub_activity), "type") && sub_activity.type == "ExecuteDataFlow" && contains(keys(sub_activity), "typeProperties") && contains(keys(sub_activity.typeProperties), "compute") ? {
                        typeProperties = merge(
                          {
                            for properties_key, properties_value in sub_activity.typeProperties :
                              properties_key => properties_value
                              if properties_key != "compute"
                          },{
                            integrationRuntime = {
                              referenceName = lookup(
                                var.reference_integration_runtime_map,
                                var.reference_integration_runtime_name,
                                var.reference_integration_runtime_name
                               )
                              type = "IntegrationRuntimeReference"
                            }
                          }
                        )
                      } : {},
                      contains(keys(sub_activity), "type") && sub_activity.type == "WebActivity" && contains(keys(sub_activity), "typeProperties") && contains(keys(sub_activity.typeProperties), "connectVia") ? {
                        typeProperties = merge(
                          sub_activity.typeProperties,
                          {
                            connectVia = merge(
                              sub_activity.typeProperties.connectVia,
                              {
                                referenceName = lookup(
                                  var.reference_integration_runtime_map,
                                  sub_activity.typeProperties.connectVia.referenceName,
                                  sub_activity.typeProperties.connectVia.referenceName
                                )
                              }
                            )
                          }
                        )
                      } : {}
                    )
                  ]
                } : {},
                contains(keys(activity.typeProperties), "ifFalseActivities") ? {
                  ifFalseActivities = [
                    for sub_activity in activity.typeProperties.ifFalseActivities :
                      merge(
                        sub_activity,
                        contains(keys(sub_activity), "type") && sub_activity.type == "ExecuteDataFlow" && contains(keys(sub_activity), "typeProperties") && contains(keys(sub_activity.typeProperties), "compute") ? {
                          typeProperties = merge(
                            {
                              for properties_key, properties_value in sub_activity.typeProperties :
                                properties_key => properties_value
                                if properties_key != "compute"
                            },{
                              integrationRuntime = {
                                referenceName = lookup(
                                  var.reference_integration_runtime_map,
                                  var.reference_integration_runtime_name,
                                  var.reference_integration_runtime_name
                                )
                              type = "IntegrationRuntimeReference"
                            }
                          }
                        )
                      } : {}
                    )
                  ]
                } : {},
              )
            } : {},
            contains(keys(activity), "type") && activity.type == "ForEach" && contains(keys(activity.typeProperties), "activities") ? {
                typeProperties = merge(
                  activity.typeProperties,
                  {
                    activities = [
                      for sub_activity in activity.typeProperties.activities :
                      merge(
                        sub_activity,
                        contains(keys(sub_activity), "type") && sub_activity.type == "IfCondition" ? {
                          typeProperties = merge(
                            sub_activity.typeProperties,
                            contains(keys(sub_activity.typeProperties), "ifTrueActivities") ? {
                              ifTrueActivities = [
                                for true_activity in sub_activity.typeProperties.ifTrueActivities :
                                merge(
                                  true_activity,
                                  contains(keys(true_activity), "linkedServiceName") ? {
                                    linkedServiceName = can(true_activity.linkedServiceName.referenceName) ? merge(
                                      true_activity.linkedServiceName,
                                      {
                                        referenceName = lookup(
                                          var.reference_linked_service_name_map,
                                          true_activity.linkedServiceName.referenceName,
                                          true_activity.linkedServiceName.referenceName
                                        )
                                      }
                                    ) : true_activity.linkedServiceName
                                  } : {},
                                  contains(keys(true_activity), "type") && true_activity.type == "WebActivity" && contains(keys(true_activity), "typeProperties") && contains(keys(true_activity.typeProperties), "connectVia") ? {
                                    typeProperties = merge(
                                       true_activity.typeProperties,
                                       {
                                         connectVia = merge(
                                           true_activity.typeProperties.connectVia,
                                           {
                                             referenceName = lookup(
                                               var.reference_integration_runtime_map,
                                                true_activity.typeProperties.connectVia.referenceName,
                                                true_activity.typeProperties.connectVia.referenceName
                                             )
                                           }
                                         )
                                       }
                                     )
                                  } : {}
                                )
                              ]
                            } : {},
                            contains(keys(sub_activity.typeProperties), "ifFalseActivities") ? {
                              ifFalseActivities = [
                                for false_activity in sub_activity.typeProperties.ifFalseActivities :
                                merge(
                                  false_activity,
                                  contains(keys(false_activity), "type") && false_activity.type == "WebActivity" && contains(keys(false_activity), "typeProperties") && contains(keys(false_activity.typeProperties), "connectVia") ? {
                                    typeProperties = merge(
                                      false_activity.typeProperties,
                                      {
                                        connectVia = merge(
                                           false_activity.typeProperties.connectVia,
                                           {
                                             referenceName = lookup(
                                               var.reference_integration_runtime_map,
                                               false_activity.typeProperties.connectVia.referenceName,
                                               false_activity.typeProperties.connectVia.referenceName
                                            )
                                          }
                                       )
                                     }
                                   )
                                 } : {}
                               )
                             ]
                           } : {}
                         )
                       } : {}
                     )
                   ]
                 }
               )
            } : {}
          )
        ],
        parameters = contains(keys(jsondecode(file("${path.module}/pipeline/${json_file}")).properties), "parameters") ? {
          for param_key, param_value in jsondecode(file("${path.module}/pipeline/${json_file}")).properties.parameters :
          param_key => merge(
            param_value,
            can(param_value.defaultValue) && contains(keys(var.reference_pipeline_parameters), param_key) && can(var.reference_pipeline_parameters[param_key][param_value.defaultValue]) ? {
              defaultValue = lookup(
                var.reference_pipeline_parameters[param_key],
                param_value.defaultValue,
                param_value.defaultValue
              )
            } : {}
          )
        } : null
      }
    )
  }
}

  # 各 JSON ファイルを解析し、依存関係を抽出
  pipeline_dependencies = {
    for json_file in local.pipeline_json_files :
    json_file => {
      name = jsondecode(file("${path.module}/pipeline/${json_file}")).name
      dependencies = distinct(flatten([
        for activity in jsondecode(file("${path.module}/pipeline/${json_file}")).properties.activities : concat(
          // トップレベルの ExecutePipeline 活動をチェック
          activity.type == "ExecutePipeline" ? [activity.typeProperties.pipeline.referenceName] : [],
          // IfCondition 内の ifTrueActivities をチェック
          (activity.type == "IfCondition" && can(activity.typeProperties.ifTrueActivities) ? [
            for true_activity in activity.typeProperties.ifTrueActivities :
            true_activity.typeProperties.pipeline.referenceName
            if true_activity.type == "ExecutePipeline"
          ] : []),
          // IfCondition 内の ifFalseActivities をチェック
          (activity.type == "IfCondition" && can(activity.typeProperties.ifFalseActivities) ? [
            for false_activity in activity.typeProperties.ifFalseActivities :
              false_activity.typeProperties.pipeline.referenceName
              if false_activity.type == "ExecutePipeline"
          ] : [])
        )
      ]))
    }
  }

  # 依存関係のないパイプラインを抽出（level1_pipelines）
  level1_pipelines = {
    for key, value in local.pipeline_dependencies :
    key => value if length(value.dependencies) == 0
  }

  # level1_pipelines に依存するパイプラインを抽出（level2_pipelines_tmp）
  level2_pipelines_tmp = {
    for key, value in local.pipeline_dependencies :
    key => value if length([for dep in value.dependencies : dep if contains([for k, v in local.level1_pipelines : v.name], dep)]) > 0
  }

  # level2_pipelines_tmp に依存するパイプラインを抽出（level3_pipelines_tmp）
  level3_pipelines_tmp = {
    for key, value in local.pipeline_dependencies :
    key => value if length([for dep in value.dependencies : dep if contains([for k, v in local.level2_pipelines_tmp : v.name], dep)]) > 0
  }

  # level3_pipelines_tmp に依存するパイプラインを抽出（level4_pipelines）
  level4_pipelines = {
    for key, value in local.pipeline_dependencies :
    key => value if length([for dep in value.dependencies : dep if contains([for k, v in local.level3_pipelines_tmp : v.name], dep)]) > 0
  }

  # level4_pipelines に分類されたパイプラインを除外し、level3_pipelines　を作成
  level3_pipelines = {
    for key, value in local.level3_pipelines_tmp :
    key => value if !contains([for k, v in local.level4_pipelines : v.name], value.name)
  }

  # level3_pipelinesとlevel4_pipelines に分類されたパイプラインを除外し、level2_pipelines　を作成
  level2_pipelines = {
    for key, value in local.level2_pipelines_tmp :
    key => value if (!contains([for k, v in local.level3_pipelines : v.name], value.name) && !contains([for k, v in local.level4_pipelines : v.name], value.name))
  }

  # trigger フォルダ内のすべての JSON ファイルを取得
  trigger_json_files = fileset("${path.module}/trigger", "*.json")

  # トリガー JSON ファイルを処理
  processed_triggers = {
    for json_file in local.trigger_json_files :
    basename(json_file) => {
      name       = jsondecode(file("${path.module}/trigger/${json_file}")).name
      properties = merge(
        jsondecode(file("${path.module}/trigger/${json_file}")).properties,
        {
          typeProperties = merge(
            jsondecode(file("${path.module}/trigger/${json_file}")).properties.typeProperties,
            {
              scope = can(
                jsondecode(file("${path.module}/trigger/${json_file}")).properties.typeProperties.scope
              ) ? replace(
                replace(
                  replace(
                    jsondecode(file("${path.module}/trigger/${json_file}")).properties.typeProperties.scope,
                    "/subscriptions/[^/]+/",
                    "subscriptions/${var.target_subscription_id}"
                  ),
                  "/resourceGroups/${split("/", jsondecode(file("${path.module}/trigger/${json_file}")).properties.typeProperties.scope)[4]}",
                  "/resourceGroups/${var.target_resource_group}"
                ),
                "/storageAccounts/${split("/", jsondecode(file("${path.module}/trigger/${json_file}")).properties.typeProperties.scope)[8]}",
                "/storageAccounts/${lookup(var.reference_storageAccounts_map, split("/", jsondecode(file("${path.module}/trigger/${json_file}")).properties.typeProperties.scope)[8], split("/", jsondecode(file("${path.module}/trigger/${json_file}")).properties.typeProperties.scope)[8])}"
              ) : null
            }
          )
        }
      )
    }
  }
  
}

# dataset リソースを作成
resource "azapi_resource" "adf_datasets" {
  for_each = local.processed_datasets

  type      = "Microsoft.DataFactory/factories/datasets@${var.api_version}"
  name      = each.value.name
  parent_id = data.azurerm_data_factory.target_factory.id
  schema_validation_enabled = false
  body = {
    properties = each.value.properties
  }
}

# dataflow リソースを作成
resource "azapi_resource" "adf_dataflow" {
  for_each = local.processed_dataflows

  type      = "Microsoft.DataFactory/factories/dataflows@${var.api_version}"
  name      = each.value.name
  parent_id = data.azurerm_data_factory.target_factory.id

  body = {
    properties = each.value.properties
  }

  depends_on = [
    azapi_resource.adf_datasets
  ]
}

# レベル1パイプラインリソースを作成（依存関係のないパイプライン）
resource "azapi_resource" "adf_pipeline_level1" {
  for_each = local.level1_pipelines

  schema_validation_enabled = false
  type      = "Microsoft.DataFactory/factories/pipelines@${var.api_version}"
  name      = each.value.name
  parent_id = data.azurerm_data_factory.target_factory.id

  body = {
    properties = local.processed_pipelines[each.key].properties
  }

  depends_on = [
    azapi_resource.adf_dataflow
  ]
}

# レベル2パイプラインリソースを作成（レベル1に依存するパイプライン）
resource "azapi_resource" "adf_pipeline_level2" {
  for_each = local.level2_pipelines

  schema_validation_enabled = false
  type      = "Microsoft.DataFactory/factories/pipelines@${var.api_version}"
  name      = each.value.name
  parent_id = data.azurerm_data_factory.target_factory.id
  
  body = {
    properties = local.processed_pipelines[each.key].properties
  }
  
  depends_on = [
    azapi_resource.adf_pipeline_level1
  ]
}

# レベル3パイプラインリソースを作成（レベル2に依存するパイプライン）
resource "azapi_resource" "adf_pipeline_level3" {
  for_each = local.level3_pipelines

  schema_validation_enabled = false
  type      = "Microsoft.DataFactory/factories/pipelines@${var.api_version}"
  name      = each.value.name
  parent_id = data.azurerm_data_factory.target_factory.id

  body = {
    properties = local.processed_pipelines[each.key].properties
  }

  depends_on = [
    azapi_resource.adf_pipeline_level2
  ]
}

# レベル4パイプラインリソースを作成（レベル3に依存するパイプライン）
resource "azapi_resource" "adf_pipeline_level4" {
  for_each = local.level4_pipelines

  schema_validation_enabled = false
  type      = "Microsoft.DataFactory/factories/pipelines@${var.api_version}"
  name      = each.value.name
  parent_id = data.azurerm_data_factory.target_factory.id

  body = {
    properties = local.processed_pipelines[each.key].properties
  }

  depends_on = [
    azapi_resource.adf_pipeline_level3
  ]
}

# トリガーリソースを作成
resource "azapi_resource" "adf_triggers" {
  for_each = local.processed_triggers

  schema_validation_enabled = false
  type      = "Microsoft.DataFactory/factories/triggers@${var.api_version}"
  name      = each.value.name
  parent_id = data.azurerm_data_factory.target_factory.id

  body = {
    properties = each.value.properties
  }

  depends_on = [
    azapi_resource.adf_pipeline_level4
  ]
}

# イベント関連

# すべてのWebhookタイプのサブスクリプション
locals {
  webhook_event_subs = {
    for s in data.azapi_resource_list.event_subscriptions.output.value :
    s.name => s
    if try(s.properties.destination.endpointType, "") == "WebHook"
  }
}

# URLを取得
data "azapi_resource_action" "get_urls" {
  for_each    = local.webhook_event_subs
  type        = "Microsoft.EventGrid/systemTopics/eventSubscriptions@2021-12-01"
  resource_id = each.value.id
  action      = "getFullUrl"
  response_export_values = ["endpointUrl"]
}

locals {
  trigger_list = var.trigger_list
}

# すべてのエンドポイントURLのマッピング
locals {
  endpoint_urls = {
    for sub_name, url_data in data.azapi_resource_action.get_urls :
    sub_name => url_data.output["endpointUrl"]
  }
}

# トリガー名に基づいてURLにtrigger_nameが含まれるサブスクリプションをマッチング
locals {
  triggers_to_update = {
    for trigger_name, trigger_config in local.trigger_list :
    trigger_name => {
      sub_name = element([
        for sub_name, url in local.endpoint_urls :
        sub_name
        if strcontains(lower(url), lower(trigger_name))
      ], 0)
      type = trigger_config.type
    }
    if length([
      for _, url in local.endpoint_urls :
      true if strcontains(lower(url), lower(trigger_name))
    ]) > 0
  }
}

# 最終構造：trigger_name -> 対応するサブスクリプションsub_name + URL + タイプ
locals {
  matched_trigger_urls = {
    for trigger_name, t in local.triggers_to_update :
    trigger_name => {
      sub_name = t.sub_name
      endpoint = local.endpoint_urls[t.sub_name]
      type     = t.type
    }
  }
}

locals {
  triggers_with_updated_filter = {
    for trigger_name, t in local.matched_trigger_urls :
    trigger_name => {
      # サブスクリプションIDを取得
      id = local.webhook_event_subs[t.sub_name].id

      # イベントサブスクリプションのURLを取得（既存のendpointを直接使用、azapiを再度問い合わせる必要なし）
      endpoint = t.endpoint

      # 既存のフィルターと新しい条件をマージ
      filter = merge(
        try(local.webhook_event_subs[t.sub_name].properties.filter, {}),
        {
          subjectBeginsWith = try(local.webhook_event_subs[t.sub_name].properties.filter.subjectBeginsWith, ""),
          subjectEndsWith   = try(local.webhook_event_subs[t.sub_name].properties.filter.subjectEndsWith, ""),
          advancedFilters = [
            for f in try(local.webhook_event_subs[t.sub_name].properties.filter.advancedFilters, []) :
              merge(f, f.key == "data.api" && f.operatorType == "StringIn" ? {
                values = distinct(concat(
                  try(f.values, []),
                  [t.type == "create" ? "SftpCommit" : "SftpRemove"]
                ))
              } : {})
            ]
        }
      )
      # スキーマ、デフォルトはEventGridSchema
      schema = try(local.webhook_event_subs[t.sub_name].properties.eventDeliverySchema, "EventGridSchema")
    }
  }
}

resource "azapi_update_resource" "update_event_subs" {
  for_each = local.triggers_with_updated_filter

  type        = "Microsoft.EventGrid/systemTopics/eventSubscriptions@2021-12-01"
  resource_id = each.value.id  # 各トリガーのidを使用

  body = {
    properties = {
      destination = {
        properties = {
          endpointUrl = each.value.endpoint  # 各トリガーのendpointを使用
        }
      }
      filter = {
        subjectBeginsWith = try(each.value.filter.subjectBeginsWith, "")
        subjectEndsWith   = try(each.value.filter.subjectEndsWith, "")
        includedEventTypes = each.value.filter.includedEventTypes
        advancedFilters = each.value.filter.advancedFilters
      }
      eventDeliverySchema = each.value.schema  # 各トリガーのスキーマを使用
    }
  }
}

# パイプラインに権限を付与------------------------------------------------------------
data "azurerm_role_definition" "existing_role" {
  name   = var.custom_role_name
  scope  = "/subscriptions/${var.target_subscription_id}"
}

resource "azurerm_role_assignment" "assign_custom_role" {
  for_each           = toset(var.target_pipeline_scops)
  scope              = "${data.azurerm_data_factory.target_factory.id}/pipelines/${each.value}"
  role_definition_id = data.azurerm_role_definition.existing_role.id
  principal_id       = var.target_principal_id
}
