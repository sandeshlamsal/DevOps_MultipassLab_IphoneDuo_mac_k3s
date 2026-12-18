#!/usr/bin/env bash
set -euo pipefail

# Run inside each worker Ubuntu VM as root:
# sudo bash install-k3s-agent.sh https://<server-ip>:6443
# The script prompts for the node token without echoing it.

if [[ "$EUID" -ne 0 ]]; then
  echo "Run with sudo." >&2
  exit 1
fi

K3S_URL="${1:-https://192.168.252.2:6443}"
if [[ ! "$K3S_URL" =~ ^https://[^/]+:6443$ ]]; then
  echo "Usage: sudo bash install-k3s-agent.sh https://SERVER_IP:6443" >&2
  exit 1
fi

read -rsp "Enter K3s node token: " K3S_TOKEN
echo
if [[ -z "$K3S_TOKEN" ]]; then
  echo "Token cannot be empty." >&2
  exit 1
fi

export K3S_URL K3S_TOKEN
curl -sfL https://get.k3s.io | sh -
unset K3S_TOKEN

echo "K3s agent installation finished."
echo "Verify from the server with: sudo k3s kubectl get nodes -o wide"
