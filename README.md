# Multi-Tier App for Kubernetes (Minikube / kind)

This project contains a minimal multi-tier application (frontend + backend + MySQL) with Kubernetes manifests, example Dockerfiles, and helper scripts to deploy to **minikube** or **kind**.

## Contents
- k8s/: Kubernetes manifests (namespace, secret, configmap, pv/pvc, deployments, services, ingress)
- backend/: Spring Boot minimal app + Dockerfile
- frontend/: React minimal app + Dockerfile + nginx config
- scripts/: helper scripts to build images, load into kind, and apply manifests

## Quick steps (kind)
1. Start kind cluster:
```bash
kind create cluster --name multi
```
2. Build images & load into kind:
```bash
./scripts/build-and-load-kind.sh
```
3. Apply k8s manifests:
```bash
kubectl apply -f k8s/
```
4. Access frontend (NodePort):
- If using kind on Docker Desktop, open http://localhost:30080

## Quick steps (minikube)
1. Start minikube:
```bash
minikube start
```
2. Build images inside minikube (or use eval):
```bash
./scripts/build-for-minikube.sh
```
3. Apply manifests:
```bash
kubectl apply -f k8s/
```
4. Open frontend:
```bash
minikube service frontend -n multi-tier
```

## Notes
- The manifests use a static PersistentVolume for MySQL suitable for minikube (hostPath /data/mysql). Create the folder or edit the PV path if needed.
- For kind, the scripts build Docker images and load them into the kind cluster.
  
- output:
  - <img width="591" height="213" alt="Screenshot 2025-12-12 151751" src="https://github.com/user-attachments/assets/3624ff8c-7afc-4d38-8831-b58589317345" />

