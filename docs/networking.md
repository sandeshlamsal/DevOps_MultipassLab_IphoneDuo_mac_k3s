# Networking

## Address types

- **Multipass VM IPs:** private addresses used by the Mac host and between the VMs. The observed addresses were 192.168.252.2 (server), .3 (worker1), and .4 (worker2).
- **Pod IPs:** assigned to individual Kubernetes pods. They are cluster-internal addresses and may change when pods are recreated.
- **Service ClusterIP:** stable virtual address for a Kubernetes Service. The NGINX service was observed with ClusterIP 10.43.245.173.
- **NodePort:** exposes a service on a port on each node. The NGINX service uses TCP NodePort 30289.
- **Tailscale IP:** private tailnet address assigned to a device. Obtain the current value on the VM with `tailscale ip -4`.

Do not assume any observed address remains permanent.

## NGINX request path

```text
iPhone Safari
    |
    | Tailscale private network
    v
worker1 Tailscale IP :30289
    |
    | Kubernetes NodePort service
    v
nginx Service (port 80)
    |
    +----> nginx pod on worker1
    |
    +----> nginx pod on worker2
```

The service selects pods using the `app: nginx` label. A request entering worker1 can be forwarded to a selected backend pod on another node; the service is not limited to a pod local to the receiving node.

## Useful checks

```bash
sudo k3s kubectl get nodes -o wide
sudo k3s kubectl get pods -n web-app -o wide
sudo k3s kubectl get svc -n web-app
tailscale status
tailscale ip -4
```
