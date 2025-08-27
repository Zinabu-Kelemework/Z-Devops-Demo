#!/usr/bin/env bash
set -euo pipefail

# Detect Amazon Linux 2 (yum) or AL2023 (dnf). Install Nginx if missing.
if command -v yum >/dev/null 2>&1; then
  PM=yum
elif command -v dnf >/dev/null 2>&1; then
  PM=dnf
else
  echo "Unsupported package manager. Install nginx manually." >&2
  exit 1
fi

if ! command -v nginx >/dev/null 2>&1; then
  sudo ${PM} -y install nginx
fi

# Ensure nginx directories exist and correct perms.
sudo mkdir -p /usr/share/nginx/html
sudo chown -R nginx:nginx /usr/share/nginx/html || true
sudo chmod -R 755 /usr/share/nginx/html || true
