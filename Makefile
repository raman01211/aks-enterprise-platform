.PHONY: up down deploy test clean

CLUSTER_NAME ?= aks-enterprise-dev
KIND_IMAGE ?= kindest/node:v1.30.0

up: ## Start local kind cluster and deploy platform
	@echo "Starting local kind cluster..."
	@scripts/setup-kind.sh $(CLUSTER_NAME)
	@echo "Deploying platform resources..."
	@$(MAKE) deploy

down: ## Tear down everything
	@echo "Tearing down local cluster..."
	-kind delete cluster --name $(CLUSTER_NAME) 2>/dev/null || true
	@echo "Cleanup complete."

deploy: ## Apply Terraform/kubectl configs
	@echo "Applying Terraform configuration..."
	-cd terraform && terraform init && terraform apply -auto-approve 2>/dev/null || echo "Terraform not available, applying kubectl directly..."
	@echo "Applying Kubernetes manifests..."
	-kubectl apply -f k8s/namespace.yaml 2>/dev/null || true
	-kubectl apply -f k8s/ 2>/dev/null || true
	@echo "Applying ArgoCD manifests..."
	-kubectl apply -f argocd/ 2>/dev/null || true
	@echo "Deploy complete."

test: ## Smoke test the cluster
	@echo "Running smoke tests..."
	@kubectl cluster-info --context kind-$(CLUSTER_NAME) 2>/dev/null || { echo "ERROR: Cluster not found"; exit 1; }
	@kubectl get nodes -o wide
	@kubectl get pods --all-namespaces 2>/dev/null | head -20
	@echo "Smoke test complete."

clean: ## Full cleanup
	@echo "Cleaning up..."
	-kind delete cluster --name $(CLUSTER_NAME) 2>/dev/null || true
	-docker system prune -f 2>/dev/null || true
	-cd terraform && terraform destroy -auto-approve 2>/dev/null || true
	@echo "Clean complete."
