#!/usr/bin/env bash
set -euo pipefail

echo "==> Init"
tofu init

echo "==> Format"
tofu fmt -recursive

echo "==> Validate"
tofu validate

echo "==> Plan"
tofu plan -out tofu.out

echo "==> Apply"
tofu apply -auto-approve tofu.out

echo "==> Output"
tofu output
