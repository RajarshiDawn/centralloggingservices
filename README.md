# Central Logging Services — Log Analytics Workspace (Terraform)

## Purpose

This repository provisions a centralized Azure Log Analytics Workspace for the organization's logging and monitoring needs, using the Azure Verified Module (AVM) for Log Analytics Workspaces. It serves as the foundational workspace that downstream services — such as Microsoft Sentinel, Azure Monitor diagnostic settings, and AVD session host telemetry — ingest data into, enabling centralized log collection, security monitoring, and cost-governed data retention across the environment.

Deployment is automated via GitHub Actions using OIDC federated authentication, ensuring no long-lived credentials are stored, with infrastructure changes reviewed and scanned (via Checkov) prior to being applied to production.
