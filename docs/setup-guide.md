# Setup guide

Commands are labeled by where they run: **Mac host** or **inside the Ubuntu VM**.

## 1. Check Multipass VMs (Mac host)

```bash
multipass list
```

Open the server VM:

```bash
multipass shell k3s-server
```

## 2. Install K3s server (inside k3s-server)

```bash
curl -sfL https://get.k3s.io | sh -
```

Check the service and node:

```bash
sudo systemctl status k3s
sudo k3s kubectl get nodes -o wide
```

## 3. Join worker nodes

On the server, read the node token locally. Never paste it into chat or commit it:

```bash
sudo cat /var/lib/rancher/k3s/server/node-token
```

On each worker VM, run the following as root. Replace the server address if it has changed. The script prompts for the token without echoing it:

```bash
sudo bash install-k3s-agent.sh https://192.168.252.2:6443
```

If you are using the repository script from its checked-out directory, copy it to the VM or run it from the mounted/cloned repository path. Alternatively, the equivalent official installer flow is:

```bash
sudo -i
read -rsp "K3s node token: " K3S_TOKEN
echo
export K3S_URL="https://192.168.252.2:6443"
export K3S_TOKEN
curl -sfL https://get.k3s.io | sh -
unset K3S_TOKEN
exit
```

Repeat on worker2. Verify from the server:

```bash
sudo k3s kubectl get nodes -o wide
```

All three nodes should report `Ready`.

## 4. Install Tailscale on worker1

Inside worker1:

```bash
curl -fsSL https://tailscale.com/install.sh | sh
sudo tailscale up
tailscale ip -4
```

Complete the authentication flow. Connect the iPhone's Tailscale app to the same tailnet. Keep auth keys and private addresses out of the public repository.

## 5. Deploy NGINX

From the repository root on the K3s server:

```bash
sudo k3s kubectl apply -f kubernetes/namespace.yaml
sudo k3s kubectl apply -f kubernetes/nginx-deployment.yaml
sudo k3s kubectl apply -f kubernetes/nginx-service.yaml
```

Verify:

```bash
sudo k3s kubectl get pods -n web-app -o wide
sudo k3s kubectl get svc -n web-app
```

Open `http://<worker1-tailscale-ip>:30289` in Safari on the iPhone while Tailscale is connected.
