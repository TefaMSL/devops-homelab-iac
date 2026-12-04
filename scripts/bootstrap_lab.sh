#!/usr/bin/env bash
# Validate Terraform formatting and Ansible syntax locally before pushing.
set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if command -v terraform >/dev/null 2>&1; then
  echo "==> Checking Terraform formatting..."
  terraform -chdir="${ROOT_DIR}/terraform" fmt -check -recursive
else
  echo "terraform not installed — skipping fmt check"
fi

if command -v ansible-playbook >/dev/null 2>&1; then
  echo "==> Checking Ansible playbook syntax..."
  (
    cd "${ROOT_DIR}/ansible"
    ansible-playbook --syntax-check playbooks/site.yml
  )
else
  echo "ansible-playbook not installed — skipping syntax check"
fi

echo "Validation complete."
