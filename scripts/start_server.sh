#!/usr/bin/env bash
set -euo pipefail
sudo systemctl enable nginx
sudo systemctl restart nginx
