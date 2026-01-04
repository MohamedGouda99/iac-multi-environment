#!/bin/bash

set -e

echo "🔍 Validating Terraform configurations..."

for env in dev staging production; do
    echo "📋 Validating $env environment..."
    cd "environments/$env"
    
    terraform init -backend=false
    terraform validate
    terraform fmt -check
    
    cd ../..
done

echo "✅ All validations passed!"

