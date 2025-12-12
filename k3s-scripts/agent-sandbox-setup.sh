#!/bin/bash

echo "Setting up agent sandbox..."
export VERSION="v0.1.0"  # update as needed
kubectl apply \
  -f https://github.com/kubernetes-sigs/agent-sandbox/releases/download/${VERSION}/manifest.yaml \
  -f https://github.com/kubernetes-sigs/agent-sandbox/releases/download/${VERSION}/extensions.yaml


echo "Deploying sandbox resources..."
kubectl apply -f sandbox-template-and-pool.yaml && \
kubectl apply -f sandbox-router.yaml

echo "Installing sandbox python client..."
cd python-client && poetry install

echo "Agent sandbox setup complete!"
