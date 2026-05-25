variable "cluster_name" {
  description = "Name of the Kind cluster"
  type        = string
  default     = "aks-enterprise-dev"
}

variable "namespaces" {
  description = "List of multi-tenant namespaces to create"
  type        = list(string)
  default     = ["team-alpha", "team-beta", "team-gamma"]
}

variable "kubernetes_version" {
  description = "Kubernetes version for the cluster"
  type        = string
  default     = "v1.30.0"
}
