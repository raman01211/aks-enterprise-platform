#!/usr/bin/env bash
set -euo pipefail

CLUSTER_NAME="${1:-aks-enterprise-dev}"

echo "[*] Deploying AKS Enterprise Platform to cluster: ${CLUSTER_NAME}"

# Ensure cluster context
kubectl config use-context "kind-${CLUSTER_NAME}" 2>/dev/null || {
  echo "[!] Cluster not found. Run 'scripts/setup-kind.sh ${CLUSTER_NAME}' first."
  exit 1
}

echo "[*] Creating namespaces..."
kubectl apply -f k8s/namespace.yaml

echo "[*] Deploying nginx workloads..."
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
kubectl apply -f k8s/hpa.yaml

echo "[*] Applying network policies..."
kubectl apply -f k8s/network-policy.yaml

echo "[*] Deploying ArgoCD manifests (if CRDs exist)..."
kubectl apply -f argocd/ --validate=false 2>/dev/null || echo "[!] ArgoCD CRDs not found. Install ArgoCD first: kubectl apply -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml"

echo "[*] Waiting for deployments to roll out..."
kubectl rollout status deployment/nginx-sample -n team-alpha --timeout=120s 2>/dev/null || true

echo "[*] Verifying pods..."
kubectl get pods --all-namespaces

echo "[*] Platform deployed successfully."

if command -v terraform &>/dev/null; then
  echo "[*] To sync Terraform state: cd terraform && terraform init && terraform apply -auto-approve"
fi
