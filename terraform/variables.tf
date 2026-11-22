variable "project_name" {
  description = "Base name for all created Azure resources"
  type        = string
  default     = "medassist"
}

variable "environment" {
  description = "Deployment environment name (e.g., dev, test, prod)"
  type        = string
  default     = "prod"
}

variable "location" {
  description = "Azure region where resources will be hosted"
  type        = string
  default     = "eastasia"
}

variable "app_service_sku" {
  description = "SKU for the Windows App Service Plan (e.g., B1, B2, S1, P1v2). B1 (Basic) is recommended for cost-effective hosting."
  type        = string
  default     = "B1"
}

variable "sql_db_sku" {
  description = "SKU for Azure SQL Database (e.g., Basic, S0, S1, GP_Gen5_2). Basic is ~$5/month."
  type        = string
  default     = "Basic"
}

variable "sql_db_max_size_gb" {
  description = "Maximum storage size in GB for Azure SQL Database (2 for Basic tier)"
  type        = number
  default     = 2
}

variable "sql_admin_username" {
  description = "Administrator login username for Azure SQL Server"
  type        = string
  default     = "medadmin"
}

variable "sql_admin_password" {
  description = "Administrator password for Azure SQL Server. If left empty, a secure 24-character password is generated automatically."
  type        = string
  default     = ""
  sensitive   = true
}

variable "client_ip" {
  description = "Optional: Your local public IP address to allow direct connection to Azure SQL Server (via SSMS / Visual Studio)"
  type        = string
  default     = ""
}

# ==============================================================================
# Application & SMTP Configuration Settings
# ==============================================================================

variable "smtp_server" {
  description = "SMTP server hostname for password reset and OTP emails"
  type        = string
  default     = "smtp.gmail.com"
}

variable "smtp_port" {
  description = "SMTP server port"
  type        = number
  default     = 587
}

variable "smtp_sender_email" {
  description = "Sender email address for outgoing system emails"
  type        = string
  default     = "dudhaiyarachit45@gmail.com"
}

variable "smtp_sender_password" {
  description = "App password or credential for SMTP sender email"
  type        = string
  default     = "ilji tvcw fnic sncp"
  sensitive   = true
}

variable "smtp_sender_display_name" {
  description = "Sender display name for outgoing system emails"
  type        = string
  default     = "MedicineAssist AI Support"
}

variable "smtp_enable_ssl" {
  description = "Whether SSL is enabled for SMTP communication"
  type        = bool
  default     = true
}

variable "tesseract_language" {
  description = "Language dataset used by Tesseract OCR"
  type        = string
  default     = "eng"
}

variable "tesseract_psm" {
  description = "Page segmentation mode for Tesseract OCR (default 3: fully automatic page segmentation)"
  type        = string
  default     = "3"
}

variable "tesseract_timeout_seconds" {
  description = "Timeout in seconds for OCR processing"
  type        = string
  default     = "60"
}
