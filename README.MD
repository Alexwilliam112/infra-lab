# Cheat Sheet

## Kubernetes

> Create Cluster

```bash
kind create cluster --config kind-config.yaml
```

> Delete Cluster
```bash
kind delete cluster --name devsecops-cluster
```

## Terraform Provisioning

> Initialize Terraform

```bash
terraform init
```

> Review the Plan

```bash
terraform plan
```

> Execute the Build

```bash
terraform apply
```

## Helm Installation

> App Catalog

```bash
helm repo add hashicorp https://helm.releases.hashicorp.com

helm repo add bitnami https://charts.bitnami.com/bitnami

helm repo update
```

> Deploy HashiCorp Vault (dev mode)

```bash
helm install vault hashicorp/vault -n vault --set "server.dev.enabled=true"
```

> Deploy PostgreSQL (RDB)

\*disable persistence in local device for trial

```bash
helm install postgres bitnami/postgresql -n database \
  --set auth.postgresPassword=EnterpriseDBPass123 \
  --set primary.persistence.enabled=false
```

> Deploy MongoDB (NoSQL DB)

\*disable persistence in local device for trial

```bash
helm install mongo bitnami/mongodb -n database \
  --set auth.rootPassword=EnterpriseMongoPass123 \
  --set persistence.enabled=false
```

> Check All

```bash
helm list -A
```

## Kubectl

> List all pods

```bash
kubectl get pods -A
```

> Check current kubectl connection

```bash
kubectl config current-context
```

> Check all physical nodes

```bash
kubectl get nodes
```

> Kubectl command endpoint

```bash
kubectl cluster-info
```
