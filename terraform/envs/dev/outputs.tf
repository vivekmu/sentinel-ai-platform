output "cluster_name" {
  description = "EKS cluster name"
  value       = module.platform.cluster_name
}

output "cluster_endpoint" {
  description = "EKS API server endpoint"
  value       = module.platform.cluster_endpoint
}