# Lab architecture

## Host and virtual machines

The lab runs on an Intel MacBook Pro (12 CPU cores, 32 GB RAM) using Multipass. Three Ubuntu 24.04 LTS virtual machines form a K3s cluster.

| VM | Kubernetes role | Observed Multipass IP |
|---|---|---|
| k3s-server | Control plane | 192.168.252.2 |
| k3s-worker1 | Agent | 192.168.252.3 |
| k3s-worker2 | Agent | 192.168.252.4 |

VM addresses can change. Confirm current addresses with `multipass list`.

## Kubernetes layer

- Distribution: K3s
- Observed version: `v1.37.4+k3s1`
- Runtime: containerd
- One server/control-plane node and two agent/worker nodes

Workers showing `ROLES <none>` in `kubectl get nodes` is normal for K3s agent nodes.

## Application layer

- Namespace: `web-app`
- Deployment: `nginx`
- Image: `nginx:stable`
- Replicas: 2
- Service: NodePort, TCP 80, NodePort 30289

The pods were observed on separate worker nodes. Pod placement is controlled by the scheduler and is not guaranteed.

## Remote access

Tailscale is installed and authenticated on worker1 in the tested setup. The iPhone joins the same tailnet. Termius connects to the VM over SSH; Safari can reach the NGINX NodePort using worker1's current Tailscale IP.

Worker2 and the server were not confirmed as Tailscale-connected in the original test. Install Tailscale on additional nodes only if direct access to those nodes is needed.

Do not publish private tailnet addresses or authentication material in this public repository.
