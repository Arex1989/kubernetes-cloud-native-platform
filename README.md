# Kubernetes & Cloud-Native Platform Engineering

A production-style cloud-native engineering project designed to demonstrate hands-on experience with containerization, Kubernetes operations, application delivery, security, observability, Infrastructure as Code, Azure Kubernetes Service, CI/CD, and GitOps.

## Project Objective

The objective of this project is to build and operate a production-style Kubernetes platform rather than simply deploy individual workloads.

The platform will progressively integrate:

- Docker container engineering
- Kubernetes workload orchestration
- Kubernetes networking and service discovery
- Configuration and secret management
- Persistent storage
- Workload resilience and autoscaling
- Helm application packaging
- Kubernetes security controls
- Prometheus and Grafana observability
- GitHub Actions CI/CD
- Container image security scanning
- GitHub Container Registry (GHCR)
- Azure Kubernetes Service (AKS)
- Terraform Infrastructure as Code
- Argo CD GitOps delivery
- Failure testing and troubleshooting

## Implemented Architecture

```mermaid
flowchart TD
    DEV[Developer] --> GIT[GitHub Repository]
    GIT --> CI[GitHub Actions CI]
    CI --> BUILD[Docker Build and Testing]
    BUILD --> SCAN[Trivy Security Scan]
    SCAN --> GHCR[GitHub Container Registry]
    TF[Terraform] --> AKS[Azure AKS - Decommissioned]
    GHCR --> AKS
    AKS --> APP[Helm Workloads and Autoscaling]
    GIT --> ARGO[Argo CD]
    ARGO --> KIND[Local Kind Cluster]
    IMG[Local ARM64 Image] --> KIND
    KIND --> HELM[Helm Managed Workloads]
    KIND --> GITOPS[GitOps Managed Workloads]
    KIND --> PROM[Prometheus]
    PROM --> GRAFANA[Grafana]
    PROM --> ALERT[Alertmanager]
    KIND --> MS[Metrics Server]
    MS --> HPA[Horizontal Pod Autoscaling]
```

Azure AKS was provisioned, validated and decommissioned. GitOps and failure recovery were validated locally in Kind.

## Engineering Roadmap

| Phase | Engineering Milestone | Main Skills | Status |
|---|---|---|---|
| 1 | Workstation & Repository Foundation | Docker, kubectl, Helm, Git | ✅ Completed |
| 2 | Container Engineering | Dockerfiles, images, registries, multi-stage builds | ✅ Completed |
| 3 | Kubernetes Fundamentals | Pods, Deployments, ReplicaSets, Namespaces | ✅ Completed |
| 4 | Kubernetes Networking | Services, DNS, Ingress, traffic flow | ✅ Completed |
| 5 | Configuration & Secrets | ConfigMaps, Secrets, environment configuration | ✅ Completed |
| 6 | Storage & Stateful Workloads | PV, PVC, StorageClasses | ✅ Completed |
| 7 | Production Workload Engineering | Probes, resources, HPA, disruption/resilience | ✅ Completed |
| 8 | Helm & Application Packaging | Helm charts, values, environments | ✅ Completed |
| 9 | Kubernetes Security | RBAC, ServiceAccounts, security contexts, scanning | ✅ Completed |
| 10 | Observability | Prometheus, Grafana, metrics, logs | ✅ Completed |
| 11 | CI/CD & Container Security | GitHub Actions, image builds, scanning, registry | ✅ Completed |
| 12 | AKS Infrastructure with Terraform | AKS, managed identity, networking, Terraform | ✅ Completed |
| 13 | GitOps Platform Engineering | Argo CD, declarative delivery | ✅ Completed |
| 14 | Failure Testing & Troubleshooting | Pod recovery, container failures, image retrieval, rollback | ✅ Completed |
| 15 | Production Validation & Portfolio Closure | Architecture, documentation, teardown, GitHub | ✅ Completed |

## Repository Structure

```text
.
├── .github/
│   └── workflows/
├── app/
├── docker/
├── docs/
│   └── architecture/
├── gitops/
├── helm/
├── kubernetes/
│   ├── base/
│   └── environments/
│       ├── dev/
│       └── prod/
├── observability/
├── scripts/
├── security/
├── terraform/
│   └── aks/
├── .gitignore
└── README.md

## Current Status

### Phase 1 — Workstation & Repository Foundation ✅ Completed

Established the local engineering workstation, repository structure, tooling, Git workflow, and project foundation.

### Phase 2 — Container Engineering ✅ Completed

Built and hardened the application container using multi-stage Docker builds, image optimization, runtime validation, and container engineering practices.

### Phase 3 — Kubernetes Fundamentals ✅ Completed

Implemented Kubernetes Pods, ReplicaSets, Deployments, namespaces, scaling, self-healing, rolling updates, rollback, labels and selectors, and declarative desired-state reconciliation.

Detailed implementation:

[`docs/kubernetes-fundamentals.md`](docs/kubernetes-fundamentals.md)

### Phase 4 — Kubernetes Networking ✅ Completed

Implemented Kubernetes Services, EndpointSlices, Pod-to-Pod communication, CoreDNS service discovery, namespace-aware DNS, dynamic backend management, NGINX Ingress, host-based routing, and end-to-end HTTP access.

Detailed implementation:

[`docs/kubernetes-networking.md`](docs/kubernetes-networking.md)

### Phase 5 — Configuration & Secrets ✅ Completed

Externalized application configuration using Kubernetes ConfigMaps, environment variables, and volume-mounted configuration files.

Implemented Kubernetes Secret consumption using `secretKeyRef`, validated Secret rotation, demonstrated configuration update behaviour, and verified that sensitive runtime values are not stored in repository manifests.

Created separate development and production configuration, validated environment promotion without rebuilding the container image, and restored the workload to the development state.

Detailed implementation:

[`docs/kubernetes-configuration-secrets.md`](docs/kubernetes-configuration-secrets.md)


### Phase 6 – Storage & Stateful Workloads ✅ Completed

Implemented Kubernetes persistent storage and stateful workload engineering using PersistentVolumes, PersistentVolumeClaims, StorageClasses, Deployments, StatefulSets, headless Services, and dynamically provisioned storage.

Validated persistent data survival across Pod recreation, PVC/PV lifecycle behavior, `Delete` and `Retain` reclaim policies, retained-volume recovery, stable StatefulSet Pod and DNS identities, per-Pod persistent volumes, and storage preservation across StatefulSet scale-down and scale-up operations.

Recovered and reconstructed the local Kubernetes environment after workstation migration, demonstrating that source-controlled manifests and declarative infrastructure definitions can be used to rebuild ephemeral development environments.

Detailed implementation:

[`docs/kubernetes-storage.md`](docs/kubernetes-storage.md)

### Phase 7 — Production Workload Engineering — Completed

Phase 7 completed the production workload engineering layer with startup, liveness, and readiness probes; CPU and memory requests and limits; Horizontal Pod Autoscaling; PodDisruptionBudget protection; rolling-update availability controls; and production Kustomize composition with environment-specific configuration.

### Phase 8 — Helm & Application Packaging — Completed

Phase 8 packaged the production-ready platform API as a reusable Helm chart. The chart includes templated Deployment, Service, Ingress, HorizontalPodAutoscaler, PodDisruptionBudget, environment configuration, and file-mounted application configuration. Development and production values provide environment-specific configuration from the same chart, with Helm linting and rendering validated for both environments.

### Phase 9 — Kubernetes Security — Completed

Phase 9 hardened the platform API using a dedicated ServiceAccount with automatic API token mounting disabled and no unnecessary workload RBAC permissions. The workload now enforces non-root execution with UID/GID 999, RuntimeDefault seccomp, disabled privilege escalation, dropped Linux capabilities, and a read-only root filesystem. A size-limited 64Mi emptyDir provides controlled writable /tmp storage required by Gunicorn while preserving the immutable root filesystem.

The hardened Helm workload was validated in a local multi-node Kind cluster. Both replicas successfully reached Running and Ready state with zero restarts, the application health endpoint responded successfully through the Kubernetes Service, and live authorization checks confirmed that the platform-api ServiceAccount cannot read Pods, Secrets, ConfigMaps, Deployments, or Services.

### Phase 10 — Observability & Monitoring — Completed

- Prometheus, Grafana and Alertmanager deployed using Helm.
- Kubernetes infrastructure and application metrics exposure implemented.

### Phase 11 — CI/CD & Container Security — Completed

- GitHub Actions CI pipeline and Trivy vulnerability scanning implemented.
- Container security assessment and remediation documented.

### Phase 12 — Azure AKS Infrastructure with Terraform — Completed

- Provisioned Azure AKS with two worker nodes, managed identity, RBAC and Azure CNI Overlay networking.
- Implemented restricted Kubernetes API access and remote Terraform state.
- Published a hardened container image to GitHub Container Registry.
- Successfully deployed and validated the application using Helm on Azure AKS.
- Passed all 10 runtime security checks in the inspected container.
- Reduced HIGH vulnerability findings from 59 to 47 (20.3% reduction), eliminating all 12 previously fixable findings.
- Recorded zero detected secrets during container secret scanning.
- Processed 98,455 successful HTTP requests in approximately 180 seconds (547 requests per second).
- Demonstrated automatic horizontal scaling from 2 to 4 to 5 and back to 2 replicas.
- Destroyed all six Terraform-managed resources and verified Azure infrastructure cleanup.
- Parameterized environment-specific Terraform configuration and passed validation.

Detailed evidence and limitations: [Phase 12 AKS Validation](docs/phase-12-aks-validation.md).

### Phase 13 — GitOps Platform Engineering — Completed

- Installed Argo CD v3.6.4 and verified all seven component pods.
- Implemented declarative continuous delivery using GitHub and Helm.
- Deployed the application into an isolated GitOps-managed Kubernetes namespace.
- Enabled automated synchronization, resource pruning and self-healing.
- Installed Kubernetes Metrics Server and restored HPA resource metrics availability.
- Successfully demonstrated configuration drift detection and automatic reconciliation without manual synchronization.
- Verified final Argo CD application status: Synced and Healthy.
- Verified application version 2.0.0 and development environment at runtime.
- Completed all GitOps testing locally without additional Azure infrastructure expenditure.

Declarative configuration: [Argo CD Application](gitops/argocd/platform-api.yaml).

Detailed evidence and limitations: [Phase 13 GitOps Validation](docs/phase-13-gitops-validation.md).

### Phase 14 — Failure Testing & Troubleshooting — Completed

- Simulated individual Kubernetes pod failure and verified automatic ReplicaSet recovery.
- Diagnosed repeated container startup failures using termination states, exit codes and Kubernetes BackOff events.
- Reproduced and diagnosed ErrImagePull and ImagePullBackOff failures using a nonexistent GHCR image tag.
- Demonstrated failed deployment recovery using native Kubernetes rollout rollback.
- Verified preservation of both healthy application replicas during the observed failed rollout.
- Successfully restored the known-good application image and scaled the faulty ReplicaSet to zero.
- Restored Argo CD automated synchronization, pruning and self-healing.
- Verified final GitOps status: Synced and Healthy.
- Validated all four tested application endpoints with HTTP 200 responses after recovery.
- Completed controlled failure testing locally without additional Azure infrastructure expenditure.

Detailed evidence and limitations: [Phase 14 Failure Testing](docs/phase-14-failure-testing.md).

### Phase 15 — Production Validation & Portfolio Closure — Completed

- Verified two Ready Kubernetes nodes and all 30 pods Running and Ready across six namespaces.
- Verified all 14 deployments and four application replicas available.
- Validated all five application endpoints with HTTP 200 responses.
- Passed all ten inspected container runtime security checks.
- Verified Argo CD synchronization and application health.
- Validated Prometheus, Grafana and Alertmanager functionality, with 20 of 25 scrape targets healthy.
- Completed final repository security assessment with zero reported HIGH or CRITICAL dependency vulnerabilities and zero reported secrets within the scan scope.
- Documented 27 HIGH configuration findings in earlier learning manifests and 47 previously recorded HIGH container image findings.
- Verified Azure AKS infrastructure decommissioning and approximately EUR 1.30 in reported December month-to-date expenditure.

Detailed results: [Final Project Validation](docs/phase-15-final-validation.md).

## Final Engineering Achievements

- Infrastructure as Code using Terraform and Azure AKS.
- Kubernetes workload engineering, networking, storage and security.
- Helm application packaging and environment-specific configuration.
- GitHub Actions CI and container vulnerability scanning.
- Prometheus, Grafana and Alertmanager observability.
- Declarative GitOps continuous delivery using Argo CD.
- Automatic configuration reconciliation and Kubernetes workload recovery.
- Processed 98,455 successful HTTP requests in approximately 180 seconds, averaging 547 requests per second.
- Demonstrated horizontal pod autoscaling from 2 to 5 replicas and back to 2.
- Demonstrated failed deployment recovery and Kubernetes rollback.
- Controlled cloud infrastructure lifecycle and expenditure.

## Production Readiness Considerations

This project demonstrates production-oriented cloud-native engineering practices in development and laboratory environments. Outstanding security findings, monitoring limitations and infrastructure constraints are documented in the final validation report. Portfolio completion does not constitute unrestricted production readiness.

## Project Completion

- Technical completion date: December 5, 2026.
- Original engineering phases completed: 15 of 15.
- Technical project progress: 100%.
- Final publication and CI verification required for official closure.
