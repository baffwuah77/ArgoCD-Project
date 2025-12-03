#!/bin/bash
set -euo pipefail

GREEN='\033[0;32m'
NC='\033[0m'

PASSWORD=$(kubectl -n argocd get secret argocd-initial-admin-secret \
    -o jsonpath="{.data.password}" 2>/dev/null | base64 -d) || PASSWORD="Check manually"

echo -e "${GREEN}================================${NC}"
echo "ArgoCD Admin Credentials"
echo "================================"
echo "Username: admin"
echo "Password: $PASSWORD"
echo "================================"
