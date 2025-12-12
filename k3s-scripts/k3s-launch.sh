#!/bin/bash
# ref: https://samkuo.me/post/2020/04/multipass-k3s-kubernetes-dev-env/

echo "Launching K3s cluster..."

curl -sfL https://get.k3s.io | K3S_KUBECONFIG_MODE=644 sh -

echo "K3s cluster is ready!"
