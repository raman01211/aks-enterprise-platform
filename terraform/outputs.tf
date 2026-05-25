output "cluster_name" {
  description = "Name of the Kind cluster"
  value       = kind_cluster.default.name
}

output "cluster_endpoint" {
  description = "Kubernetes API server endpoint"
  value       = kind_cluster.default.endpoint
}

output "namespaces" {
  description = "List of created namespaces"
  value       = var.namespaces
}

output "kubeconfig" {
  description = "Path to kubeconfig file"
  value       = kind_cluster.default.kubeconfig
  sensitive   = true
}
