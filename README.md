# Azure DevSecOps Hub-and-Spoke CI/CD

![Azure DevOps](https://img.shields.io/badge/Azure_DevOps-0078D7?style=for-the-badge&logo=azure-devops&logoColor=white)
![Checkov](https://img.shields.io/badge/Checkov-IaC_Security-blue?style=for-the-badge)
![Trivy](https://img.shields.io/badge/Trivy-Vulnerability_Scan-1904DA?style=for-the-badge)
![SonarQube](https://img.shields.io/badge/SonarQube-Code_Quality-4E9BCD?style=for-the-badge&logo=sonarqube&logoColor=white)

Reusable multi-stage **DevSecOps CI/CD YAML pipelines** for deploying and governing the Azure Hub-and-Spoke Landing Zone (Hub VNet, Azure Firewall, Bastion, App Gateway WAF, Key Vault, and Web/App/Data Spokes).

---

## Pipeline Architecture

```mermaid
flowchart LR
    Commit["Git Push / PR"] --> Validate["Stage 1: Terraform Validate & Format"]
    Validate --> Security["Stage 2: Security Scan (Checkov + Trivy)"]
    Security --> Quality["Stage 3: Quality Gate (SonarQube)"]
    Quality --> Deploy["Stage 4: Deploy Hub & Spokes"]
    Deploy --> Verify["Post-Deploy Health Check"]
    Verify -->|Failure| Rollback["Stage 5: Automated Rollback"]
```

---

## Repository Structure

```text
azure-devsecops-hub-spoke-cicd/
├── .gitignore
├── README.md
├── azure-pipelines.yml
├── scripts/
│   └── rollback.ps1
└── templates/
    ├── security-scan.yml
    └── terraform-validate.yml
```

---

## Quick Start

1. Import `azure-pipelines.yml` into Azure DevOps Pipelines.
2. Configure Variable Group `hub-spoke-secrets` (linked to Azure Key Vault).
3. Run the pipeline on `main` or via Pull Request.
