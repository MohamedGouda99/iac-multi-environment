terraform {
  required_version = ">= 1.0"
  
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

# Common tags
locals {
  common_tags = {
    Environment   = var.environment
    ManagedBy     = "Terraform"
    Project       = "DevOps Portfolio"
    CostCenter    = "Engineering"
  }
}

# VPC Module
module "vpc" {
  source = "../../modules/vpc"
  
  environment = var.environment
  region     = var.region
  cidr_block = var.vpc_cidr
  
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  
  allowed_ssh_cidr_blocks = var.allowed_ssh_cidr_blocks
  common_tags            = local.common_tags
}

# Load Balancer Module
module "load_balancer" {
  source = "../../modules/load-balancer"
  
  environment              = var.environment
  vpc_id                   = module.vpc.vpc_id
  public_subnet_ids        = module.vpc.public_subnet_ids
  enable_deletion_protection = false
  common_tags              = local.common_tags
}

# Compute Module
module "compute" {
  source = "../../modules/compute"
  
  environment       = var.environment
  ami_id            = var.ami_id
  instance_type     = var.instance_type
  key_name          = var.key_name
  subnet_ids        = module.vpc.private_subnet_ids
  security_group_id = module.vpc.security_group_id
  target_group_arns = [module.load_balancer.target_group_arn]
  
  min_size         = var.min_size
  max_size         = var.max_size
  desired_capacity = var.desired_capacity
  volume_size      = var.volume_size
  
  common_tags = local.common_tags
}

# Database Module (optional for dev)
module "database" {
  count = var.create_database ? 1 : 0
  
  source = "../../modules/database"
  
  environment              = var.environment
  vpc_id                   = module.vpc.vpc_id
  private_subnet_ids       = module.vpc.private_subnet_ids
  allowed_security_group_ids = [module.vpc.security_group_id]
  
  engine         = var.db_engine
  engine_version = var.db_engine_version
  instance_class = var.db_instance_class
  
  db_name     = var.db_name
  db_username = var.db_username
  db_password = var.db_password
  
  skip_final_snapshot = true
  
  common_tags = local.common_tags
}

