output "resource_group_name" {
  description = "Name of the created Azure Resource Group"
  value       = azurerm_resource_group.rg.name
}

output "app_service_name" {
  description = "Name of the Azure App Service (Windows Web App)"
  value       = azurerm_windows_web_app.app.name
}

output "app_service_url" {
  description = "Public URL of the MedicineAssist AI application"
  value       = "https://${azurerm_windows_web_app.app.default_hostname}"
}

output "app_service_default_hostname" {
  description = "Default hostname of the Azure App Service"
  value       = azurerm_windows_web_app.app.default_hostname
}

output "sql_server_name" {
  description = "Name of the Azure SQL Server"
  value       = azurerm_mssql_server.sql_server.name
}

output "sql_server_fqdn" {
  description = "Fully Qualified Domain Name of the Azure SQL Server"
  value       = azurerm_mssql_server.sql_server.fully_qualified_domain_name
}

output "sql_database_name" {
  description = "Name of the Azure SQL Database"
  value       = azurerm_mssql_database.sql_db.name
}

output "sql_admin_username" {
  description = "Administrator username for Azure SQL Server"
  value       = var.sql_admin_username
}

output "sql_admin_password" {
  description = "Administrator password for Azure SQL Server"
  value       = local.sql_admin_password
  sensitive   = true
}

output "sql_connection_string" {
  description = "Complete ADO.NET Connection String for the Azure SQL Database"
  value       = "Server=tcp:${azurerm_mssql_server.sql_server.fully_qualified_domain_name},1433;Initial Catalog=${azurerm_mssql_database.sql_db.name};Persist Security Info=False;User ID=${var.sql_admin_username};Password=${local.sql_admin_password};MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  sensitive   = true
}
