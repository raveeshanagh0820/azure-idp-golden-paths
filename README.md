# Azure Internal Developer Platform (IDP) & Golden Paths

[![Platform Engineering](https://img.shields.io/badge/Platform-Internal%20Developer%20Platform-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)](https://github.com/raveeshanagh0820/azure-idp-golden-paths)
[![Kubernetes](https://img.shields.io/badge/AKS-Golden%20Paths-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)](https://github.com/raveeshanagh0820/azure-idp-golden-paths)
[![Terraform](https://img.shields.io/badge/IaC-Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)](https://github.com/raveeshanagh0820/azure-idp-golden-paths)
[![Backstage](https://img.shields.io/badge/Portal-Backstage-9BF0E1?style=for-the-badge&logo=backstage&logoColor=black)](https://github.com/raveeshanagh0820/azure-idp-golden-paths)

> Self-service infrastructure provisioning, reusable Golden Path templates, AKS namespace onboarding, Helm chart standardization, automated RBAC, resource quotas, and Kyverno policy enforcement.

---

## Architecture Overview

```mermaid
flowchart LR
    DEV["Developer / App Team"] --> BS["Backstage Developer Portal"]
    BS --> GP["Golden Path Templates"]
    GP --> TF["Terraform AKS Namespace Module"]
    GP --> HELM["Standardized Helm Chart"]
    TF --> RBAC["Automated RBAC & Resource Quotas"]
    TF --> KYV["Kyverno Policy Enforcement"]
    RBAC --> AKS["Azure Kubernetes Service (AKS)"]
    HELM --> AKS
    KYV --> AKS
```

---

## Repository Structure

```text
azure-idp-golden-paths/
├── .gitignore
├── README.md
├── backstage/
│   └── catalog-info.yaml
├── helm/
│   └── golden-service/
│       ├── Chart.yaml
│       └── values.yaml
├── policies/
│   └── kyverno-require-limits.yaml
└── terraform/
    └── modules/
        └── aks-namespace/
            ├── main.tf
            ├── variables.tf
            └── terraform.tfvars.example
```

---

## Quick Start

```bash
# 1. Initialize Terraform for AKS namespace onboarding
cd terraform/modules/aks-namespace
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan -var-file="terraform.tfvars"

# 2. Apply Kyverno guardrails
kubectl apply -f ../../../policies/kyverno-require-limits.yaml

# 3. Deploy standardized microservice via Helm
helm upgrade --install payments-api ../../../helm/golden-service -n payments-prod --create-namespace
```
