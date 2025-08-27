#!/usr/bin/env bash
set -euo pipefail
# Simple local health check
for i in {1..10}; do
  if curl -fsS http://localhost/ >/dev/null; then
    echo "OK"
    exit 0
  fi
  sleep 2
done
echo "Health check failed" >&2
exit 1
