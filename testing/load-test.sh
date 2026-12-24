#!/bin/bash
set -euo pipefail

SPIKE=${1:-30}
COOLDOWN=${2:-60}
SUSTAINED=${3:-720}
RECOVERY=${4:-600}

run_load() (
    pids=()

    cleanup() {
        for pid in "${pids[@]}"; do
            kill "$pid" 2>/dev/null || true
            wait "$pid" 2>/dev/null || true
        done
    }

    trap cleanup EXIT
    trap 'exit 130' INT TERM

    for ((i=0; i<$(nproc); i++)); do
        yes > /dev/null &
        pids+=("$!")
    done

    sleep "$1"
)

echo "SPIKE TEST"
date -u
run_load "$SPIKE"

echo "COOL DOWN"
sleep "$COOLDOWN"

echo "SUSTAINED TEST"
date -u
run_load "$SUSTAINED"

echo "RECOVERY TEST"
date -u
sleep "$RECOVERY"

echo "TEST COMPLETED"
date -u
