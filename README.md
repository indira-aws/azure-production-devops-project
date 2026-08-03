# Azure Production DevOps Project

A production-grade, self-healing web application deployed on **Azure Kubernetes Service (AKS)**,
built to demonstrate end-to-end cloud operations: containerization, CI/CD, networking,
security, monitoring, and disaster recovery on Microsoft Azure.

The application itself is intentionally minimal (a Flask API) — the point of this project
is the infrastructure and operations around it, not the app logic.

## Architecture

```
Users
  │
  ▼
Azure Front Door (global routing / failover)
  │
  ▼
┌─────────────────────────────────────────────┐
│ Virtual Network (private subnets, NSGs)     │
│                                              │
│  AKS cluster ──── Key Vault (secrets)        │
│     │                                        │
│  Azure Bastion   Container Registry (ACR)    │
│                                              │
└─────────────────────────────────────────────┘
     │                        │
     ▼                        ▼
Azure Monitor           Recovery Services Vault
+ Log Analytics         (backup / DR)
```

## Project phases

| Phase | What it covers |
|---|---|
| 1 | Flask application (`/`, `/health`, `/version`) |
| 2 | Containerization with Docker |
| 3 | Azure networking — resource group, VNet, subnets, NSGs |
| 4 | Azure Container Registry |
| 5 | AKS cluster provisioning |
| 6 | Kubernetes deployment, service, autoscaling |
| 7 | Jenkins CI/CD pipeline |
| 8 | Monitoring — Azure Monitor, Log Analytics, Application Insights, alerts |
| 9 | Backup & disaster recovery — Recovery Services Vault, DR drill |

## Folder structure

```
azure-production-devops-project
│
├── app/
│   ├── app.py
│   └── requirements.txt
│
├── Dockerfile
│
├── k8s/
│   ├── deployment.yaml
│   └── service.yaml
│
├── Jenkinsfile
│
├── helm/
│
└── README.md
```

## Run locally

```bash
cd app
pip install -r requirements.txt
python app.py
# visit http://localhost:5000, /health, /version
```

## Run in Docker

```bash
docker build -t aks-app .
docker run -p 5000:5000 aks-app
```

## Deploy to AKS (once infra is provisioned)

```bash
az acr build --registry <acr-name> --image aks-app:latest .
az aks get-credentials --resource-group RG-Prod-AKS --name AKS-Production
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
kubectl get svc aks-app-service   # note the external IP
```

## Status

- [ ] Phase 1 — Application
- [ ] Phase 2 — Docker
- [ ] Phase 3 — Azure networking
- [ ] Phase 4 — Container registry
- [ ] Phase 5 — AKS cluster
- [ ] Phase 6 — Kubernetes deployment
- [ ] Phase 7 — CI/CD
- [ ] Phase 8 — Monitoring
- [ ] Phase 9 — Backup & DR

## Notes

Secrets (Azure service principal, ACR credentials, kubeconfig) are never committed to this repo.
They are stored in Jenkins Credentials and/or Azure Key Vault.
