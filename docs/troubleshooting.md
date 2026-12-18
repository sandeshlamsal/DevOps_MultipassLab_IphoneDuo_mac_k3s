# Troubleshooting

## `k3s: command not found`

K3s commands must run inside a VM where K3s is installed. Run `multipass shell k3s-server` on the Mac, then use `sudo k3s kubectl ...`.

## Worker is not Ready

1. On the Mac, check `multipass list`.
2. On the worker, check `sudo systemctl status k3s-agent`.
3. Confirm the worker can reach the server on TCP port 6443.
4. Confirm the server URL and node token are correct.
5. Inspect logs with `sudo journalctl -u k3s-agent -n 100 --no-pager`.

Never share or commit the node token.

## Tailscale command not found

Install Tailscale inside the VM that needs direct tailnet access:

```bash
curl -fsSL https://tailscale.com/install.sh | sh
sudo tailscale up
```

Complete authentication, then check `tailscale status` and `tailscale ip -4`.

## NGINX page does not load from iPhone

1. Confirm Tailscale is connected on both the iPhone and target VM.
2. Confirm the VM's current Tailscale IP with `tailscale ip -4`.
3. Check the pods: `sudo k3s kubectl get pods -n web-app -o wide`.
4. Check the service and NodePort: `sudo k3s kubectl get svc -n web-app`.
5. Browse to `http://<current-worker-tailscale-ip>:30289`.
6. Check host firewall rules if the service and tailnet connectivity are healthy.

## Pods are on different workers

This is expected. Kubernetes schedules pods across available nodes based on resources and scheduling rules. The exact placement is not guaranteed.
