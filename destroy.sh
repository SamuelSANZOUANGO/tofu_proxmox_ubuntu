#!/usr/bin/env bash
set -euo pipefail

echo "==> Destroy"
tofu destroy -auto-approve

echo "==> Cleanup local"
rm -rf .terraform* tofu.out terraform.tfstate*

echo "==> Done"
