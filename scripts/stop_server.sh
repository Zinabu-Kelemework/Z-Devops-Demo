#!/usr/bin/env bash
set -euo pipefail
if systemctl is-active --quiet nginx; then
  sudo systemctl stop nginx || true
fi
