#!/usr/bin/env bash
set -euo pipefail

# Run inside the Ubuntu VM designated as k3s-server.
if [[ "$EUID" -ne 0 ]]; then
  echo "Run with sudo: sudo bash install-k3s-server.sh" >&2
  exit 1
fi

apt-get update
apt-get install -y curl
curl -sfL https://get.k3s.io | sh -

echo "K3s server installation finished."
echo "Verify with: systemctl status k3s"
echo "Then run: k3s kubectl get nodes"
