resource "azurerm_resource_group" "this" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

module "log_analytics_workspace" {
  source  = "Azure/avm-res-operationalinsights-workspace/azurerm"
  version = "0.5.1"

  enable_telemetry    = var.enable_telemetry
  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location
  name                = var.law_name

  log_analytics_workspace_sku                     = var.law_sku
  log_analytics_workspace_retention_in_days       = var.law_retention_in_days
  log_analytics_workspace_daily_quota_gb           = var.law_daily_quota_gb
  log_analytics_workspace_internet_ingestion_enabled = var.law_internet_ingestion_enabled
  log_analytics_workspace_internet_query_enabled  = var.law_internet_query_enabled

  log_analytics_workspace_identity = {
    type = var.law_identity_type
  }

  tags = var.tags
}