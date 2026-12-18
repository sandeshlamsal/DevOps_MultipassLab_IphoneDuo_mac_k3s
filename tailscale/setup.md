# Tailscale remote access

Tailscale provides private network connectivity between the iPhone and selected lab VMs. In the tested setup, worker1 was configured and used to access the NGINX NodePort.

## Install on a VM

Inside the VM:

```bash
curl -fsSL https://tailscale.com/install.sh | sh
sudo tailscale up
```

Complete the authentication flow in the browser. Then check:

```bash
tailscale status
tailscale ip -4
```

## Connect from iPhone

1. Install/open the Tailscale app on the iPhone.
2. Sign in to the same tailnet and connect.
3. Open Termius and connect to the VM using its current Tailscale IP, SSH username, and configured authentication.
4. Open Safari and browse to `http://<worker1-tailscale-ip>:30289` to test NGINX.

Only worker1 was confirmed configured in the original lab session. To connect directly to worker2 or the server, install and authenticate Tailscale on those VMs too.

## Security

Never commit Tailscale auth keys, device credentials, or private tailnet details. Use device approval and tailnet access controls as appropriate.
