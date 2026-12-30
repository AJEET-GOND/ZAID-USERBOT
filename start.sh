#!/usr/bin/env bash
set -e

python3 server.py &
SERVER_PID=$!

trap "kill $SERVER_PID 2>/dev/null || true" EXIT

python3 -m Zaid

