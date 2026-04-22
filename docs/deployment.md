```mermaid
graph TD
    %% Source Control
    Dev[Engineering Teams] --> Git[Monorepo / Git Repository]

    %% Decoupled Triggers based on path
    Git -- "Commits to /infra" --> TriggerInfra[Trigger: Platform Pipeline]
    Git -- "Commits to /backend" --> TriggerBackend[Trigger: Backend Pipeline]
    Git -- "Commits to /frontend" --> TriggerFrontend[Trigger: Frontend Pipeline]

    %% Pipeline 1: Platform & IaC (Runs rarely)
    subgraph Pipeline_Platform [1. Platform & IaC Pipeline]
        direction TB
        IaC_Scan[Security: Checkov Scan]
        TF[Terraform: Provision VPC, S3, Namespaces]
        HLM[Helm: Install Middleware & DBs]
        ANS[Ansible: Vault Initialization & Roles]
        
        IaC_Scan --> TF --> HLM --> ANS
    end

    %% Pipeline 2: Backend Microservices (Runs frequently)
    subgraph Pipeline_Backend [2. Backend Microservices Pipeline]
        direction TB
        Backend_Scan[Security: Trivy Container Scan]
        Docker_Build[Docker Build & Push to Registry]
        KCTL[Kubectl: Rolling Update to K8s]
        
        Backend_Scan --> Docker_Build --> KCTL
    end

    %% Pipeline 3: Frontend Web App (Runs very frequently)
    subgraph Pipeline_Frontend [3. Frontend Web App Pipeline]
        direction TB
        Lint_Test[Code Quality: Lint & Unit Tests]
        Next_Build[Build: Next.js Static HTML/JS Export]
        S3_Sync[AWS CLI: Sync Files to S3 Bucket]
        CDN_Inv[AWS CLI: Invalidate CDN Cache]
        
        Lint_Test --> Next_Build --> S3_Sync --> CDN_Inv
    end

    %% Pipeline routing
    TriggerInfra --> Pipeline_Platform
    TriggerBackend --> Pipeline_Backend
    TriggerFrontend --> Pipeline_Frontend

    %% Target Infrastructure
    Target_AWS[AWS Cloud: S3 Bucket & CDN]
    Target_K8s[Kubernetes: EKS Cluster]

    %% Deploy Targets
    Pipeline_Platform -. "Creates Bucket & Network" .-> Target_AWS
    Pipeline_Platform --> Target_K8s
    
    Pipeline_Backend --> Target_K8s
    Pipeline_Frontend --> Target_AWS

    %% Styling
    style Pipeline_Platform stroke:#e65100, stroke-width:2px
    style Pipeline_Backend stroke:#1976d2, stroke-width:2px
    style Pipeline_Frontend stroke:#8e24aa, stroke-width:2px
```
