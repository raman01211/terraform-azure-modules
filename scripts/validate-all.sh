#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
MODULES=("modules/aks" "modules/networking" "modules/postgresql" "modules/monitoring" "modules/keyvault")
EXAMPLE="examples/complete-platform"
FAILED=0

echo "========================================="
echo "  Terraform Module Validation"
echo "========================================="

for mod in "${MODULES[@]}"; do
  echo ""
  echo ">>> Initializing $mod..."
  terraform -chdir="$ROOT_DIR/$mod" init -backend=false
  echo ">>> Validating $mod..."
  if terraform -chdir="$ROOT_DIR/$mod" validate; then
    echo "    ✓ $mod passed"
  else
    echo "    ✗ $mod FAILED"
    FAILED=1
  fi
done

echo ""
echo ">>> Initializing $EXAMPLE..."
terraform -chdir="$ROOT_DIR/$EXAMPLE" init -backend=false
echo ">>> Validating $EXAMPLE..."
if terraform -chdir="$ROOT_DIR/$EXAMPLE" validate; then
  echo "    ✓ $EXAMPLE passed"
else
  echo "    ✗ $EXAMPLE FAILED"
  FAILED=1
fi

echo ""
echo "========================================="
if [ "$FAILED" -eq 0 ]; then
  echo "  All modules validated successfully!"
else
  echo "  Some modules FAILED validation!"
fi
echo "========================================="
exit "$FAILED"
