# Generate random suffix for globally unique resource names
resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

# Auto-generate secure SQL Server password if none provided
resource "random_password" "sql_admin_password" {
  count            = var.sql_admin_password == "" ? 1 : 0
  length           = 24
  special          = true
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

locals {
  app_name           = "app-${var.project_name}-${var.environment}-${random_string.suffix.result}"
  sql_server_name    = "sql-${var.project_name}-${var.environment}-${random_string.suffix.result}"
  sql_admin_password = var.sql_admin_password != "" ? var.sql_admin_password : random_password.sql_admin_password[0].result
  common_tags = {
    Project     = "MedicineAssistAI"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# 1. Resource Group
resource "azurerm_resource_group" "rg" {
  name     = "rg-${var.project_name}-${var.environment}"
  location = var.location
  tags     = local.common_tags
}

# 2. Azure SQL Server & Database
resource "azurerm_mssql_server" "sql_server" {
  name                         = local.sql_server_name
  resource_group_name          = azurerm_resource_group.rg.name
  location                     = azurerm_resource_group.rg.location
  version                      = "12.0"
  administrator_login          = var.sql_admin_username
  administrator_login_password = local.sql_admin_password
  minimum_tls_version          = "1.2"
  tags                         = local.common_tags
}

resource "azurerm_mssql_database" "sql_db" {
  name         = "MedicineAssist"
  server_id    = azurerm_mssql_server.sql_server.id
  collation    = "SQL_Latin1_General_CP1_CI_AS"
  sku_name     = var.sql_db_sku
  max_size_gb  = var.sql_db_max_size_gb
  tags         = local.common_tags
}

# Firewall rule allowing Azure Services (including App Service) to connect
resource "azurerm_mssql_firewall_rule" "allow_azure_services" {
  name             = "AllowAzureServices"
  server_id        = azurerm_mssql_server.sql_server.id
  start_ip_address = "0.0.0.0"
  end_ip_address   = "0.0.0.0"
}

# Optional firewall rule allowing developer client IP to access SQL Database
resource "azurerm_mssql_firewall_rule" "allow_client_ip" {
  count            = var.client_ip != "" ? 1 : 0
  name             = "AllowClientIP"
  server_id        = azurerm_mssql_server.sql_server.id
  start_ip_address = var.client_ip
  end_ip_address   = var.client_ip
}

# 3. Log Analytics & Application Insights (Monitoring & Health)
resource "azurerm_log_analytics_workspace" "log_workspace" {
  name                = "log-${var.project_name}-${var.environment}"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  sku                 = "PerGB2018"
  retention_in_days   = 30
  tags                = local.common_tags
}

resource "azurerm_application_insights" "app_insights" {
  name                = "appi-${var.project_name}-${var.environment}"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  workspace_id        = azurerm_log_analytics_workspace.log_workspace.id
  application_type    = "web"
  tags                = local.common_tags
}

# 4. Windows App Service Plan
# (ASP.NET 4.7.2 Web Forms requires a Windows OS environment)
resource "azurerm_service_plan" "app_plan" {
  name                = "asp-${var.project_name}-${var.environment}"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  os_type             = "Windows"
  sku_name            = var.app_service_sku
  tags                = local.common_tags
}

# 5. Windows Web App Service
resource "azurerm_windows_web_app" "app" {
  name                = local.app_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  service_plan_id     = azurerm_service_plan.app_plan.id
  https_only          = true

  site_config {
    always_on           = var.app_service_sku == "F1" || var.app_service_sku == "D1" ? false : true
    ftps_state          = "FtpsOnly"
    minimum_tls_version = "1.2"
    use_32_bit_worker   = true

    application_stack {
      current_stack  = "dotnet"
      dotnet_version = "v4.0" # Maps to .NET Framework 4.8 / 4.7.2 runtime
    }
  }

  app_settings = {
    # Keep file system writable so Server.MapPath("~/File Uploading/") works seamlessly
    "WEBSITE_RUN_FROM_PACKAGE"                  = "0"
    "ValidationSettings:UnobtrusiveValidationMode" = "None"
    "TesseractLanguage"                         = var.tesseract_language
    "TesseractPsm"                              = var.tesseract_psm
    "TesseractTimeoutSeconds"                   = var.tesseract_timeout_seconds
    "SmtpServer"                                = var.smtp_server
    "SmtpPort"                                  = tostring(var.smtp_port)
    "SmtpSenderEmail"                           = var.smtp_sender_email
    "SmtpSenderPassword"                        = var.smtp_sender_password
    "SmtpSenderDisplayName"                     = var.smtp_sender_display_name
    "SmtpEnableSSL"                             = tostring(var.smtp_enable_ssl)
    "APPINSIGHTS_INSTRUMENTATIONKEY"            = azurerm_application_insights.app_insights.instrumentation_key
    "APPLICATIONINSIGHTS_CONNECTION_STRING"     = azurerm_application_insights.app_insights.connection_string
  }

  # Injected connection string for ConfigurationManager.ConnectionStrings["SqlConnection"]
  connection_string {
    name  = "SqlConnection"
    type  = "SQLAzure"
    value = "Server=tcp:${azurerm_mssql_server.sql_server.fully_qualified_domain_name},1433;Initial Catalog=${azurerm_mssql_database.sql_db.name};Persist Security Info=False;User ID=${var.sql_admin_username};Password=${local.sql_admin_password};MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  }

  tags = local.common_tags
}
