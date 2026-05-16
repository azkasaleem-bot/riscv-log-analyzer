# Usage Guide

## Running the Analyzer

Basic usage:

./scripts/analyze.sh test_data/sample_fail.log

## Verbose Mode

./scripts/analyze.sh test_data/sample_fail.log --verbose

## CSV Output

./scripts/analyze.sh test_data/sample_fail.log --format csv

## Writing Output to File

./scripts/analyze.sh test_data/sample_fail.log --output output/report.txt

## Makefile Automation

make setup
make all
make test
make report
make clean
