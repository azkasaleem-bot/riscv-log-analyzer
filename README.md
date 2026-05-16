# RISC-V Simulation Log Analyzer
A shell-based log analysis tool developed for MEDS Module 1.

## Features

- Parses RISC-V simulation logs
- Calculates pass/fail statistics
- Extracts failing test names
- Generates summary reports
- Supports text and CSV output
- Uses Makefile automation

## Project Structure

scripts/     -> Shell scripts
test_data/   -> Sample logs
output/      -> Generated reports
docs/        -> Usage documentation

## Usage

./scripts/analyze.sh test_data/sample_fail.log

## Verbose Mode

./scripts/analyze.sh test_data/sample_fail.log --verbose

## CSV Mode

./scripts/analyze.sh test_data/sample_fail.log --format csv

## Makefile Commands

make all
make test
make report
make clean
make setup
