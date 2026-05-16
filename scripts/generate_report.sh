#!/bin/bash

set -euo pipefail

mkdir -p output

./scripts/analyze.sh test_data/sample_fail.log --output output/report.txt

echo "Report generated at output/report.txt"
