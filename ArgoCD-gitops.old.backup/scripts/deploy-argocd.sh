#!/bin/bash
set -euo pipefail

GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

ENVIRONMENT=${1:-dev}

echo -e "${BLUE}Deploying ArgoCD to $ENVIRONMENT...${NC}"

if ! kubectl cluster-info &> /dev/null; then
    echo -e "${RED}Cannot connect to cluster${NC}"
    exit 1
fi

echo -e "${BLUE}Applying ArgoCD manifests...${NC}"
kubectl apply -k ../TOOLS/argocd/overlays/$ENVIRONMENT/

echo -e "${BLUE}Waiting for ArgoCD pods...${NC}"
kubectl wait --for=condition=available --timeout=600s deployment/argocd-server -n argocd || true

echo -e "${GREEN}Deployment completed!${NC}"
echo "Get admin password with: ./scripts/get-argocd-password.sh"
