#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
MODULES=("modules/aks" "modules/networking" "modules/postgresql" "modules/monitoring" "modules/keyvault")

if ! command -v terraform-docs &> /dev/null; then
  echo "ERROR: terraform-docs is not installed."
  echo "Install from: https://terraform-docs.io"
  exit 1
fi

echo "========================================="
echo "  Generating Module Documentation"
echo "========================================="

for mod in "${MODULES[@]}"; do
  echo ""
  echo ">>> Generating docs for $mod..."
  terraform-docs markdown "$ROOT_DIR/$mod" --config "$ROOT_DIR/.terraform-docs.yml" > "$ROOT_DIR/$mod/README.md"
  echo "    ✓ $mod/README.md updated"
done

echo ""
echo "========================================="
echo "  Documentation generation complete!"
echo "========================================="
