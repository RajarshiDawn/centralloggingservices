# ---------------------------------------------------------------------------
# Provider / auth variables
# ---------------------------------------------------------------------------

variable "workload_subscription_id" {
  type        = string
  description = "Azure subscription ID to deploy resources into."
}


# ---------------------------------------------------------------------------
# Resource Group
# ---------------------------------------------------------------------------

variable "resource_group_name" {
  type        = string
  description = "Name of the Resource Group in which the Log Analytics Workspace will exist."
}

variable "location" {
  type        = string
  description = "Azure region where the Log Analytics Workspace and Resource Group should exist."
}

# ---------------------------------------------------------------------------
# Log Analytics Workspace (module inputs)
# ---------------------------------------------------------------------------

variable "law_name" {
  type        = string
  description = "Name of the Log Analytics Workspace."
}

variable "law_sku" {
  type        = string
  description = "SKU of the Log Analytics Workspace (e.g. PerGB2018, CapacityReservation, Free, PerNode, Standard, Premium)."
}

variable "law_retention_in_days" {
  type        = number
  description = "Workspace data retention in days. Must be between 30 and 730."
}

variable "law_daily_quota_gb" {
  type        = number
  description = "Workspace daily ingestion quota in GB. Use -1 for unlimited."
}

variable "law_internet_ingestion_enabled" {
  type        = bool
  description = "Whether ingestion over the public internet is allowed."
}

variable "law_internet_query_enabled" {
  type        = bool
  description = "Whether query over the public internet is allowed."
}

variable "law_identity_type" {
  type        = string
  description = "Managed identity type for the workspace (e.g. SystemAssigned, UserAssigned)."
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to the Log Analytics Workspace."
}

variable "enable_telemetry" {
  type        = bool
  description = "Controls AVM module telemetry collection (true/false)."
}
