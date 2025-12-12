#!/usr/bin/env bash
# Build frontend and backend images and load into kind cluster 'multi'
set -e
CLUSTER_NAME=${1:-multi}

echo "Building backend image..."
docker build -t multi-backend:latest ./backend

echo "Building frontend image..."
docker build -t multi-frontend:latest ./frontend

echo "Loading images into kind cluster ${CLUSTER_NAME}..."
kind load docker-image multi-backend:latest --name ${CLUSTER_NAME}
kind load docker-image multi-frontend:latest --name ${CLUSTER_NAME}

echo "Done. You can now kubectl apply -f k8s/"
