#!/usr/bin/env bash
set -euo pipefail

CLUSTER_NAME="${1:-aks-enterprise-dev}"

echo "[*] Checking prerequisites..."

command -v kind >/dev/null 2>&1 || { echo "ERROR: kind is not installed. Run: brew install kind"; exit 1; }
command -v kubectl >/dev/null 2>&1 || { echo "ERROR: kubectl is not installed. Run: brew install kubectl"; exit 1; }
command -v docker >/dev/null 2>&1 || { echo "ERROR: docker is not running or installed."; exit 1; }

echo "[*] Checking for existing cluster..."
if kind get clusters 2>/dev/null | grep -q "^${CLUSTER_NAME}$"; then
  echo "[*] Cluster '${CLUSTER_NAME}' already exists."
  kubectl config use-context "kind-${CLUSTER_NAME}"
  exit 0
fi

echo "[*] Creating kind cluster '${CLUSTER_NAME}'..."
cat <<EOF | kind create cluster --name "${CLUSTER_NAME}" --config=-
kind: Cluster
apiVersion: kind.x-k8s.io/v1alpha4
nodes:
  - role: control-plane
    kubeadmConfigPatches:
      - |
        kind: InitConfiguration
        nodeRegistration:
          kubeletExtraArgs:
            node-labels: "ingress-ready=true"
    extraPortMappings:
      - containerPort: 80
        hostPort: 80
      - containerPort: 443
        hostPort: 443
  - role: worker
EOF

echo "[*] Waiting for cluster to be ready..."
kubectl config use-context "kind-${CLUSTER_NAME}"
kubectl wait --for=condition=Ready nodes --all --timeout=120s
kubectl cluster-info

echo "[*] Cluster '${CLUSTER_NAME}' is ready."
echo "[*] To access: kubectl config use-context kind-${CLUSTER_NAME}"
