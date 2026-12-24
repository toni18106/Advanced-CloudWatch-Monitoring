#!/bin/bash

run_load() (
    pids=""
    trap 'kill $pids 2>/dev/null || true' EXIT
    trap 'exit 130' INT TERM

    for ((i=0; i<$(nproc); i++)); do
        yes > /dev/null &
        pids="$pids $!"
    done

    sleep "$1"
)

echo "SPIKE TEST"
date -u
run_load 30

echo "COOL DOWN"
sleep 60

echo "SUSTAINED TEST"
date -u
run_load 720

echo "RECOVERY TEST"
date -u
sleep 600

echo "TEST COMPLETED"
date -u
