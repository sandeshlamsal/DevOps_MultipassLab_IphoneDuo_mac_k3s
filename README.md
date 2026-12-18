# Multipass + K3s iPhone-accessible Kubernetes Lab

A small three-node Kubernetes lab running on an Intel Mac using Multipass, Ubuntu, and K3s. Tailscale provides private access from an iPhone; Termius is used for SSH and Safari for the NGINX test page.

## Lab overview

- **Host:** Intel MacBook Pro (12 CPU cores, 32 GB RAM)
- **VM manager:** Multipass
- **Guest OS:** Ubuntu 24.04 LTS
- **Kubernetes:** K3s
- **Container runtime:** containerd
- **Remote access:** Tailscale + Termius
- **Sample workload:** NGINX, two replicas, NodePort service

## Observed node inventory

| Node | Role | Multipass IP observed |
|---|---|---|
| k3s-server | K3s control plane | 192.168.252.2 |
| k3s-worker1 | K3s agent | 192.168.252.3 |
| k3s-worker2 | K3s agent | 192.168.252.4 |

These addresses are observations from the setup session, not guaranteed permanent addresses. Check with `multipass list`.

## Current workload

| Resource | Value |
|---|---|
| Namespace | `web-app` |
| Deployment | `nginx` |
| Image | `nginx:stable` |
| Replicas | 2 |
| Service | `nginx` |
| Service type | `NodePort` |
| NodePort | `30289` |

The two NGINX pods were observed running on different workers. Kubernetes may choose different nodes after rescheduling.

## Deploy the sample app

From the K3s server VM, from the repository root:

```bash
sudo k3s kubectl apply -f kubernetes/namespace.yaml
sudo k3s kubectl apply -f kubernetes/nginx-deployment.yaml
sudo k3s kubectl apply -f kubernetes/nginx-service.yaml
```

Verify:

```bash
sudo k3s kubectl get nodes -o wide
sudo k3s kubectl get pods -n web-app -o wide
sudo k3s kubectl get svc -n web-app
```

To open NGINX from an iPhone connected to the same Tailscale network, use:

```text
http://<worker-tailscale-ip>:30289
```

The tested setup used worker1. Find its current address inside that VM with `tailscale ip -4`. Do not assume the address remains unchanged.

## Repository layout

```text
.
├── README.md
├── .gitignore
├── docs/
├── multipass/
├── kubernetes/
├── tailscale/
└── scripts/
```

See [docs/setup-guide.md](docs/setup-guide.md) for the build sequence, [docs/commands.md](docs/commands.md) for common commands, and [docs/troubleshooting.md](docs/troubleshooting.md) for checks.

## Security notes

- Never commit the K3s node token, kubeconfig, SSH private keys, Tailscale auth keys, passwords, or other credentials.
- Do not expose the Kubernetes API or SSH publicly just to make the lab reachable.
- Tailscale IPs and Multipass VM IPs are environment-specific; obtain current values locally.
- Review all files before publishing them in a public repository.
