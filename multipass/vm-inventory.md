# Multipass VM inventory

Observed during the lab build:

| Name | State at verification | Role | Observed IPv4 |
|---|---|---|---|
| k3s-server | Running | K3s control plane | 192.168.252.2 |
| k3s-worker1 | Running | K3s agent | 192.168.252.3 |
| k3s-worker2 | Running | K3s agent | 192.168.252.4 |

Check current values on the Mac:

```bash
multipass list
multipass info k3s-server
multipass info k3s-worker1
multipass info k3s-worker2
```

The IPs above are historical observations and can change after VM/network changes.

Resource sizing discussed as a starting point was approximately 2 vCPU, 4 GB RAM, and 20 GB disk per VM. This was a suggestion, not a verified record of the actual VM allocations. Check each VM with `multipass info <name>`.
