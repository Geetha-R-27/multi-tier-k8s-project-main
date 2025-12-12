#!/usr/bin/env bash
# Build images inside minikube docker-env
set -e
eval $(minikube -p minikube docker-env)

docker build -t multi-backend:latest ./backend
docker build -t multi-frontend:latest ./frontend

echo "Built images in minikube's docker. Apply manifests with kubectl apply -f k8s/"
