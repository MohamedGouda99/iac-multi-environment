#!/bin/bash

set -e

ENVIRONMENT=${1:-dev}

if [[ ! "$ENVIRONMENT" =~ ^(dev|staging|production)$ ]]; then
    echo "❌ Invalid environment. Use: dev, staging, or production"
    exit 1
fi

echo "⚠️  WARNING: This will destroy all infrastructure in $ENVIRONMENT environment!"
read -p "Are you sure? (yes/no): " confirm

if [ "$confirm" != "yes" ]; then
    echo "❌ Destruction cancelled"
    exit 1
fi

echo "🗑️  Destroying infrastructure in $ENVIRONMENT environment..."

cd "environments/$ENVIRONMENT"

terraform destroy

echo "✅ Destruction complete!"

