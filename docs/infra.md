```mermaid
graph TB
    %% Global Entry
    User[Global User Base] --> R53[AWS Route 53 / Global Accelerator]

    %% Region A (Primary)
    subgraph Region_A [Region A: US-East]
        direction TB
        subgraph VPC_A [VPC Boundary - US]
            KongA[Kong Gateway - Public Subnet]
            AppA[Microservices Tier - Private Subnet]
            DataA[Data & Vault Tier - Private Subnet]
            
            KongA --> AppA --> DataA
        end
    end

    %% Region B (Failover / Active)
    subgraph Region_B [Region B: EU-West]
        direction TB
        subgraph VPC_B [VPC Boundary - EU]
            KongB[Kong Gateway - Public Subnet]
            AppB[Microservices Tier - Private Subnet]
            DataB[Data & Vault Tier - Private Subnet]
            
            KongB --> AppB --> DataB
        end
    end

    %% Routing Rules
    R53 -- "Latency-Based Routing" --> KongA
    R53 -- "Latency-Based Routing" --> KongB

    %% The Lifeline: Cross-Region Replication
    DataA -. "Async DB Replication (Postgres/Mongo)" .-> DataB

    %% Styling
    style Region_A stroke:#1976d2, stroke-width:2px
    style Region_B stroke:#388e3c, stroke-width:2px
```
