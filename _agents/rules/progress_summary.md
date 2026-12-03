# Project Progress & Architecture Summary

## Overview
This project follows a **Platform-as-a-Service (PaaS)** model, intentionally separating foundational infrastructure from application deployments through distinct **Architecture Zones**. This ensures that workloads do not directly manage infrastructure, but instead consume outputs from a stable, governed platform.

## Architecture Zones
- **Common Zone (`src/modules/common/`)**: The foundation. Provides shared logic for naming, tagging, and standard connectivity. All modules across the project must consume these.
- **Platform Zone (`src/modules/platform/`)**: The core infrastructure. Defines network topology, security perimeters, observability stacks, and identity management.
- **Workload Zone (`src/modules/workloads/`)**: Application-specific infrastructure. These modules are "thin" and rely on the Platform zone's outputs for connectivity and security.

## Architecture Visualization
```mermaid
graph TD
    subgraph "Workload Zone"
        W[Workloads]
    end

    subgraph "Platform Zone"
        P[Platform Infrastructure]
    end

    subgraph "Common Zone"
        C[Common Logic]
    end

    W -->|Consumes Outputs| P
    P -->|Consumes Logic| C
    W -.->|Indirectly Consumes| C

    subgraph "Platform Components"
        P --> Net[Network Hub]
        P --> Obs[Observability]
        P --> Sec[Security & Identity]
    end

    subgraph "Common Components"
        C --> Nam[Naming]
        C --> Tag[Tagging]
        C --> Con[Connectivity]
    end
```

## Module Design Standards
- **Thin Modules**: Each module focuses on a single responsibility.
- **Zone Integrity**: Workloads must **never** modify Platform resources directly.
- **Mandatory Attributes**: All resources must include `name`, `location`, and `tags`.
- **Naming Convention**: Follows the `wk-<workload>-<env>-<region>-<svc>` standard.
- **Security**: Private by default, managed identities over secrets, and mandatory encryption/soft-delete where applicable.

## Logic & Dependency Flow
```mermaid
sequenceDiagram
    participant W as Workload Module
    participant P as Platform Module
    participant C as Common Module
    
    Note over W, C: Deployment Flow
    W->>P: Request Network/Security Outputs
    P->>C: Fetch Naming/Tagging/Connectivity Logic
    C-->>P: Return Standardized Values
    P-->>W: Provide Environment-Ready Outputs
```

## Current Progress Status
- [x] **Common Zone**: Basic naming, tagging, and connectivity modules established.
- [x] **Platform Zone**:
    - [x] Network Hub (VNet, Subnets, NSGs, Public IPs, Load Balancers).
    - [x] Observability Stack (Log Analytics, Action Groups, App Insights).
    - [x] Security (KeyVault, RBAC, Managed Identities).
- [x] **Workload Zone**:
    - [x] WebApp module.
    - [x] Storage Account module.
    - [x] Automation account module.

## Next Steps
- [ ] Refine `workload` module dependency on `platform` outputs.
- [ ] Standardize cross-stack reference via `remote_state`.
- [ ] Audit all modules for `prevent_destroy` on critical resources.
