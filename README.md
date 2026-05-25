# AKS Enterprise Platform

Production-grade multi-tenant Azure Kubernetes Service (AKS) platform with enterprise security, GitOps, and observability.

## Architecture

- **Kubernetes**: Multi-tenant AKS cluster with node pools, taints/tolerations, and HPA/KEDA autoscaling
- **GitOps**: ArgoCD for declarative continuous delivery with environment promotion across dev/staging/prod
- **Networking**: Azure CNI, Kubernetes network policies, Istio service mesh with mutual TLS (mTLS)
- **Security**: Azure Policy initiatives, Kubernetes RBAC, Pod Security Standards, Azure Key Vault integration
- **Observability**: Prometheus + Grafana, Azure Monitor, ELK Stack, OpenTelemetry

## Tech Stack

| Category | Technology |
|----------|-----------|
| Cloud | Azure Kubernetes Service (AKS) |
| Infrastructure | Terraform, Helm, Kustomize |
| GitOps | ArgoCD, Argo Rollouts |
| Service Mesh | Istio, Linkerd |
| Autoscaling | KEDA, HPA, Cluster Autoscaler |
| Security | Azure Policy, Key Vault, OPA, Kyverno |
| Monitoring | Prometheus, Grafana, Azure Monitor, ELK, Dynatrace |

## Features

- Zero-downtime cluster upgrades with managed node pools
- Event-driven autoscaling with KEDA (Kubernetes Event-Driven Autoscaling)
- Canary and blue-green deployments via Argo Rollouts
- Centralized secrets management with Azure Key Vault + CSI driver
- Full observability stack with pre-built Grafana dashboards
- Azure Policy enforcement for compliance (SOC 2, PCI-DSS)
- Cost optimization with right-sizing and spot node pools

## Project Structure

```
infrastructure/
├── terraform/
│   ├── modules/ (aks-cluster, networking, monitoring, security)
│   └── environments/ (dev, staging, prod)
├── helm/
└── argocd/
```

## Getting Started

```bash
git clone https://github.com/raman01211/aks-enterprise-platform.git
cd aks-enterprise-platform
terraform init
terraform workspace new dev
terraform plan
```

---

*More at [ramansrivastava.dev](https://ramansrivastava.dev) | [github.com/raman01211](https://github.com/raman01211)*
