# 🚀 Azure Terraform Deployment Guide for MedicineAssist AI

This folder contains the complete Infrastructure-as-Code (IaC) configuration to deploy **MedicineAssist AI** (an ASP.NET 4.7.2 Web Forms application) to **Microsoft Azure** using **Terraform**.

---

## 🏛️ Infrastructure Architecture

The Terraform configuration provisions:
- **Azure Resource Group**: Logical container for all project resources (`rg-medassist-prod`).
- **Windows App Service Plan**: Required for ASP.NET Framework 4.7.2 runtime (`asp-medassist-prod`, SKU: `B1`).
- **Windows Web App**: Hosts the Web Forms application, pre-configured with:
  - `.NET Framework v4.0` (4.8 / 4.7.2)
  - ADO.NET Connection String (`SqlConnection`) pointing to Azure SQL
  - Application settings (SMTP, OCR configs, App Insights keys)
  - `WEBSITE_RUN_FROM_PACKAGE = 0` allowing local write access for scan uploads (`~/File Uploading/`)
- **Azure SQL Database & Server**:
  - Fully managed SQL Server (`sql-medassist-prod-xxxxxx`)
  - Database `MedicineAssist` (Basic tier, ~\$5/mo)
  - Firewall rule allowing Azure Services (App Service) to connect
  - Optional firewall rule allowing your local client IP
- **Log Analytics & Application Insights**: Real-time performance monitoring, failure diagnostics, and application telemetry.

---

## 📋 Prerequisites

1. **Azure CLI**: Install via winget or direct download:
   ```powershell
   winget install Microsoft.AzureCLI
   ```
2. **Terraform CLI**: Install via winget or direct download:
   ```powershell
   winget install Hashicorp.Terraform
   ```
3. An active **Azure Subscription**.

---

## 🛠️ Step-by-Step Deployment

### Step 1: Log in to Azure
Open PowerShell or your terminal and sign in:
```powershell
az login
```
If you have multiple Azure subscriptions, set the active one:
```powershell
az account set --subscription "<Your-Subscription-ID-or-Name>"
```

---

### Step 2: Configure Variables
Navigate to the `terraform` folder:
```powershell
cd terraform
```
Copy `terraform.tfvars.example` to `terraform.tfvars`:
```powershell
cp terraform.tfvars.example terraform.tfvars
```
Edit `terraform.tfvars` if needed (e.g. adjust location, project name, or client IP).

---

### Step 3: Initialize Terraform
Download the `azurerm` and `random` providers:
```powershell
terraform init
```

---

### Step 4: Preview Infrastructure Plan
Inspect the resources Terraform will create:
```powershell
terraform plan
```

---

### Step 5: Provision Infrastructure
Apply the configuration:
```powershell
terraform apply -auto-approve
```
When complete, Terraform displays output values including:
- `app_service_url`: Public URL of your web application
- `sql_server_fqdn`: Azure SQL Server domain name
- `sql_admin_username`: Administrator login

To reveal sensitive outputs (such as generated password and connection string):
```powershell
terraform output -raw sql_admin_password
terraform output -raw sql_connection_string
```

---

## 📦 Deploy Application Code to App Service

Once your Azure infrastructure is created, deploy the compiled .NET application code.

### Option A: Automated PowerShell Deploy (Quickest)
From the project root:
```powershell
cd ..
.\deploy.ps1
```
The script will:
1. Build the solution in `Release` configuration using MSBuild.
2. Package all application files, assemblies, and assets into `build\MedicineAssistAI.zip`.
3. Deploy the package directly to your provisioned Azure App Service using the Azure CLI.

### Option B: Continuous Deployment via GitHub Actions
A complete workflow is provided in `.github/workflows/deploy-azure.yml`.
1. Go to Azure Portal -> your App Service -> **Get publish profile** (download the `.PublishSettings` file).
2. In your GitHub repository, navigate to **Settings > Secrets and variables > Actions**.
3. Create a repository secret named `AZURE_WEBAPP_PUBLISH_PROFILE` and paste the contents of the downloaded publish profile.
4. Push your code to `main` or trigger the workflow manually in GitHub Actions.

---

## 🗄️ Database Schema & Initialization

Good news: **MedicineAssist AI is self-initializing!**
The application code (`Data\DBHelper.cs`) automatically verifies and executes `EnsureSchema()` on first run:
- Automatically creates tables: `Users`, `PatientProfiles`, `HealthRecords`, `MedicineReminders`, `DoseLogs`, `MedicineScans`, `ReportScans`, `HealthAnalytics`, `Clinics`, `ContactInquiries`, `AuditLogs`, etc.
- Seeds default clinic records.

If you ever wish to inspect or run SQL manually:
1. Use Azure Portal -> SQL Database -> **Query editor**.
2. Or open SQL Server Management Studio (SSMS) / Visual Studio using `sql_server_fqdn`, username `medadmin`, and the password from `terraform output -raw sql_admin_password`.

---

## 🧹 Teardown / Destroy Infrastructure

To delete all created Azure resources and stop billing:
```powershell
cd terraform
terraform destroy -auto-approve
```
