```mermaid
graph TD
    %% User & Entry
    User[End User] --> Kong[Kong API Gateway]

    %% Microservices Layer
    subgraph Services [Backend Microservices]
        UM[User-Management Service]
        IS[Invoice-Service]
        GL[GL-Service]
    end

    %% Observability Stack (The Patch)
    subgraph Observability [Observability Layer]
        OTEL[OpenTelemetry Collector]
        Prom[Prometheus: Metrics]
        Loki[Loki: Logs / Traces]
        Grafana[Grafana Dashboard]
    end

    %% Core Data & Event Flow
    subgraph Data_Layer [Persistence & Events]
        Kafka[Kafka Event Bus]
        DBs[Postgres, Mongo, Redis]
    end

    %% Standard App Flow
    Kong --> UM
    Kong --> IS
    Kong --> GL
    UM & IS & GL --> DBs
    IS -- "Publish Event" --> Kafka
    Kafka -- "Subscribe" --> GL

    %% Telemetry Flow (Invisible to user, crucial to engineers)
    Kong -. "Inject Trace ID" .-> OTEL
    UM -. "Push Telemetry" .-> OTEL
    IS -. "Push Telemetry" .-> OTEL
    GL -. "Push Telemetry" .-> OTEL

    OTEL --> Prom
    OTEL --> Loki
    Prom --> Grafana
    Loki --> Grafana

    %% Styling
    style Observability stroke:#8e24aa, stroke-width:2px
    style OTEL stroke-dasharray: 5 5
```
