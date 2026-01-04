#!/bin/bash

set -e

ENVIRONMENT=${1:-dev}

if [[ ! "$ENVIRONMENT" =~ ^(dev|staging|production)$ ]]; then
    echo "❌ Invalid environment. Use: dev, staging, or production"
    exit 1
fi

echo "🚀 Deploying infrastructure to $ENVIRONMENT environment..."

cd "environments/$ENVIRONMENT"

# Initialize Terraform
echo "📦 Initializing Terraform..."
terraform init

# Validate configuration
echo "✅ Validating configuration..."
terraform validate

# Plan
echo "📋 Planning changes..."
terraform plan -out=tfplan

# Apply
echo "🚀 Applying changes..."
terraform apply tfplan

# Cleanup
rm -f tfplan

echo "✅ Deployment complete!"

