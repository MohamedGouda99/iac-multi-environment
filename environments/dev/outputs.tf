output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "load_balancer_dns" {
  description = "Load Balancer DNS name"
  value       = module.load_balancer.load_balancer_dns_name
}

output "database_endpoint" {
  description = "Database endpoint"
  value       = var.create_database ? module.database[0].db_instance_endpoint : null
}

