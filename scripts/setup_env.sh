#!/bin/bash

set -euo pipefail

TOOLS=("bash" "grep" "awk" "sed")

echo "Checking required tools..."

for tool in "${TOOLS[@]}"; do
    if command -v "$tool" >/dev/null 2>&1; then
        echo "[OK] $tool installed"
    else
        echo "[MISSING] $tool"
    fi
done
