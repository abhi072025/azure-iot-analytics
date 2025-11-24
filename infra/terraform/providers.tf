
---

## **Step 2 — Terraform Infrastructure**

### 3️⃣ `infra/terraform/providers.tf`

```hcl
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">=3.0.0"
    }
  }
  required_version = ">=1.3.0"
}

provider "azurerm" {
  features {}
}
