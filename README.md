<p align="center">
  <a href="https://github.com/raman01211/aks-enterprise-platform"><img src="https://img.shields.io/github/stars/raman01211/aks-enterprise-platform?style=for-the-badge&logo=github" alt="Stars"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-blue?style=for-the-badge" alt="License"></a>
  <a href="https://www.docker.com/"><img src="https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white" alt="Docker"></a>
  <a href="https://kubernetes.io/"><img src="https://img.shields.io/badge/Kubernetes-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white" alt="Kubernetes"></a>
  <a href="https://www.terraform.io/"><img src="https://img.shields.io/badge/Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white" alt="Terraform"></a>
  <a href="./Makefile"><img src="https://img.shields.io/badge/Run-Locally-blue?style=for-the-badge" alt="Run Locally"></a>
</p>

# AKS Enterprise Platform

Production-grade multi-tenant Azure Kubernetes Service (AKS) platform with enterprise security, GitOps, and observability.

## Quick Start

```bash
# Prerequisites: Docker, kind, kubectl, terraform
make up
```

Or step by step:

```bash
# 1. Create local kind cluster
scripts/setup-kind.sh

# 2. Deploy all resources
make deploy

# 3. Verify with smoke test
make test

# 4. Tear down when done
make down
```

### Prerequisites

- [Docker](https://docs.docker.com/get-docker/) (required for kind)
- [kind](https://kind.sigs.k8s.io/docs/user/quick-start/) (`brew install kind`)
- [kubectl](https://kubernetes.io/docs/tasks/tools/) (`brew install kubectl`)
- [Terraform](https://developer.hashicorp.com/terraform/downloads) (`brew install terraform`)

### Available Make Commands

| Command | Description |
|---------|-------------|
| `make up` | Start local kind cluster and deploy platform |
| `make down` | Tear down everything |
| `make deploy` | Apply Terraform/kubectl configs |
| `make test` | Run smoke tests |
| `make clean` | Full cleanup |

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
make up
```

---

*More at [ramansrivastava.dev](https://ramansrivastava.dev) | [github.com/raman01211](https://github.com/raman01211)*
