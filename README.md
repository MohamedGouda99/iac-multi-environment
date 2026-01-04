# Infrastructure as Code (IaC) Multi-Environment Setup

## 🚀 Project Overview

This project demonstrates a production-ready Infrastructure as Code (IaC) setup using Terraform to provision and manage multi-environment infrastructure (Dev, Staging, Production) across AWS, Azure, and GCP. It includes best practices for state management, module organization, and cost optimization.

## 📋 Features

- **Multi-Cloud Support**: AWS, Azure, and GCP infrastructure
- **Multi-Environment**: Separate Dev, Staging, and Production environments
- **Terraform Modules**: Reusable, modular infrastructure components
- **Remote State Management**: Secure state storage with locking
- **Cost Optimization**: Resource tagging and cost monitoring
- **Security Best Practices**: VPCs, security groups, IAM roles
- **High Availability**: Multi-AZ deployments, load balancers
- **Automated Provisioning**: Scripts for easy deployment

## 🏗️ Architecture

```
┌─────────────────────────────────────┐
│         Terraform Workspace          │
├─────────────────────────────────────┤
│  ┌──────────┐  ┌──────────┐        │
│  │   Dev    │  │ Staging   │        │
│  └────┬─────┘  └────┬──────┘        │
│       │             │                │
│       └──────┬──────┘                │
│              │                       │
│         ┌────▼─────┐                │
│         │Production │                │
│         └────┬──────┘                │
└──────────────┼───────────────────────┘
               │
    ┌──────────┼──────────┐
    │          │          │
┌───▼───┐ ┌───▼───┐ ┌───▼───┐
│  AWS  │ │ Azure │ │  GCP  │
└───────┘ └───────┘ └───────┘
```

## 📁 Project Structure

```
.
├── environments/
│   ├── dev/
│   │   ├── main.tf
│   │   ├── terraform.tfvars
│   │   └── backend.tf
│   ├── staging/
│   │   ├── main.tf
│   │   ├── terraform.tfvars
│   │   └── backend.tf
│   └── production/
│       ├── main.tf
│       ├── terraform.tfvars
│       └── backend.tf
├── modules/
│   ├── vpc/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── compute/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── database/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── load-balancer/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── scripts/
│   ├── deploy.sh
│   ├── destroy.sh
│   └── validate.sh
├── .github/
│   └── workflows/
│       └── terraform.yml
└── README.md
```

## 🛠️ Prerequisites

- Terraform >= 1.0
- AWS CLI configured
- Azure CLI configured
- GCP CLI configured
- Appropriate cloud provider credentials

## 🚀 Quick Start

### 1. Clone the Repository

```bash
git clone <your-repo-url>
cd 2-iac-multi-environment
```

### 2. Configure Backend

Edit `environments/<env>/backend.tf` to configure your remote state backend:

```hcl
terraform {
  backend "s3" {
    bucket = "your-terraform-state-bucket"
    key    = "environments/dev/terraform.tfstate"
    region = "us-east-1"
    encrypt = true
    dynamodb_table = "terraform-state-lock"
  }
}
```

### 3. Set Environment Variables

```bash
export AWS_ACCESS_KEY_ID="your-aws-key"
export AWS_SECRET_ACCESS_KEY="your-aws-secret"
export ARM_CLIENT_ID="your-azure-client-id"
export ARM_CLIENT_SECRET="your-azure-secret"
export ARM_SUBSCRIPTION_ID="your-azure-subscription"
export ARM_TENANT_ID="your-azure-tenant"
export GOOGLE_APPLICATION_CREDENTIALS="path/to/gcp-key.json"
```

### 4. Deploy Infrastructure

Deploy to Dev environment:

```bash
cd environments/dev
terraform init
terraform plan
terraform apply
```

Or use the deployment script:

```bash
chmod +x scripts/deploy.sh
./scripts/deploy.sh dev
```

### 5. Deploy to Other Environments

```bash
./scripts/deploy.sh staging
./scripts/deploy.sh production
```

## 📝 Configuration

### Environment Variables

Each environment has its own `terraform.tfvars`:

```hcl
# environments/dev/terraform.tfvars
environment = "dev"
region      = "us-east-1"
instance_type = "t3.small"
min_size     = 1
max_size     = 3
```

### Module Usage

Modules are reusable across environments:

```hcl
module "vpc" {
  source = "../../modules/vpc"
  
  environment = var.environment
  region     = var.region
  cidr_block = "10.0.0.0/16"
}
```

## 🔒 Security Features

- **VPC Isolation**: Separate VPCs per environment
- **Security Groups**: Restrictive firewall rules
- **IAM Roles**: Least privilege access
- **Encryption**: Encrypted state and data at rest
- **Secrets Management**: Integration with AWS Secrets Manager, Azure Key Vault, GCP Secret Manager

## 💰 Cost Optimization

- **Resource Tagging**: Automatic cost allocation tags
- **Auto Scaling**: Scale down during off-hours
- **Reserved Instances**: Recommendations for production
- **Cost Monitoring**: CloudWatch/Billing alerts

## 🧪 Testing

Validate Terraform configuration:

```bash
terraform validate
terraform fmt -check
terraform plan
```

Or use the validation script:

```bash
chmod +x scripts/validate.sh
./scripts/validate.sh
```

## 📊 Monitoring

- **CloudWatch/Azure Monitor/Stackdriver**: Infrastructure metrics
- **Cost Explorer**: Cost tracking and optimization
- **Terraform Cloud**: State management and collaboration

## 🔄 CI/CD Integration

The project includes GitHub Actions workflow for:
- Terraform validation
- Security scanning
- Automated deployment on merge to main
- State locking and unlocking

## 📚 Additional Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [Azure Provider](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [GCP Provider](https://registry.terraform.io/providers/hashicorp/google/latest/docs)

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## 📄 License

MIT License

## 👤 Author

Your Name - DevOps Engineer

