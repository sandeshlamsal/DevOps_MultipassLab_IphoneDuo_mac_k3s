# Command reference

## On the Mac host

```bash
multipass list
multipass info k3s-server
multipass shell k3s-server
multipass shell k3s-worker1
multipass shell k3s-worker2
multipass exec k3s-server -- sudo k3s kubectl get nodes
multipass stop --all
multipass start --all
```

## Inside the K3s server VM

```bash
sudo k3s kubectl get nodes -o wide
sudo k3s kubectl get pods -A -o wide
sudo k3s kubectl get pods -n web-app -o wide
sudo k3s kubectl get deployments -n web-app
sudo k3s kubectl get svc -n web-app
sudo k3s kubectl describe pods -n web-app
sudo k3s kubectl logs deployment/nginx -n web-app
```

Apply or reapply the app manifests:

```bash
sudo k3s kubectl apply -f kubernetes/
```

## Inside a Tailscale-enabled VM

```bash
sudo systemctl status tailscaled
tailscale status
tailscale ip -4
```

## Watch Kubernetes resources

```bash
sudo k3s kubectl get pods -n web-app --watch
sudo k3s kubectl get nodes --watch
```
