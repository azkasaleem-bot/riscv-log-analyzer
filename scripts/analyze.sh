#!/bin/bash

set -euo pipefail

VERBOSE=0
FORMAT="text"
OUTPUT=""

log() {
    if [ "$VERBOSE" -eq 1 ]; then
        echo "[INFO] $1"
    fi
}

usage() {
    echo "Usage: $0 <log_file> [--format text|csv] [--output file] [--verbose]"
    exit 1
}

if [ $# -lt 1 ]; then
    usage
fi

LOG_FILE="$1"
shift

if [ ! -f "$LOG_FILE" ]; then
    echo "Error: Log file not found"
    exit 1
fi

while [[ $# -gt 0 ]]; do
    case "$1" in
        --format)
            FORMAT="$2"
            shift 2
            ;;
        --output)
            OUTPUT="$2"
            shift 2
            ;;
        --verbose)
            VERBOSE=1
            shift
            ;;
        --help)
            usage
            ;;
        *)
            echo "Unknown option: $1"
            usage
            ;;
    esac
done

log "Calculating statistics..."

TOTAL=$(grep -c "TEST START" "$LOG_FILE" || true)
PASS=$(grep -c "TEST PASS" "$LOG_FILE" || true)
FAIL=$(grep -c "TEST FAIL" "$LOG_FILE" || true)
SKIP=$(grep -c "TEST SKIP" "$LOG_FILE" || true)

PASS_RATE=0

if [ "$TOTAL" -gt 0 ]; then
    PASS_RATE=$(awk "BEGIN {printf \"%.2f\", ($PASS/$TOTAL)*100}")
fi

FAILED_TESTS=$(grep "TEST FAIL" "$LOG_FILE" | awk -F': ' '{print $2}' | awk '{print $1}')

TIMES=$(grep -E "TEST PASS|TEST FAIL" "$LOG_FILE" | grep -oP '\([0-9.]+s\)' | tr -d '()s')

MIN_TIME=$(echo "$TIMES" | sort -n | head -1)
MAX_TIME=$(echo "$TIMES" | sort -n | tail -1)
AVG_TIME=$(echo "$TIMES" | awk '{sum+=$1} END {if (NR>0) printf "%.2f", sum/NR}')

REPORT=$(cat <<EOF
=== RISC-V Simulation Log Analysis ===
Log file: $LOG_FILE
Analysis date: $(date)

--- Results Summary ---
Total tests: $TOTAL
Passed: $PASS
Failed: $FAIL
Skipped: $SKIP
Pass rate: ${PASS_RATE}%

--- Failed Tests ---
$FAILED_TESTS

--- Timing Statistics ---
Min time: ${MIN_TIME}s
Max time: ${MAX_TIME}s
Avg time: ${AVG_TIME}s
EOF
)

if [ "$FORMAT" = "csv" ]; then
    REPORT="total_tests,passed,failed,skipped,pass_rate
$TOTAL,$PASS,$FAIL,$SKIP,$PASS_RATE"
fi

if [ -n "$OUTPUT" ]; then
    echo "$REPORT" > "$OUTPUT"
    echo "Report written to $OUTPUT"
else
    echo "$REPORT"
fi

if [ "$FAIL" -gt 0 ]; then
    exit 1
else
    exit 0
fi
chmod +x scripts/analyze.sh

