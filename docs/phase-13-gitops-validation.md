# Phase 13 - GitOps Platform Engineering

## Status
Technical implementation completed: December 5, 2026.

## Technologies
- Argo CD v3.6.4
- Kubernetes and Kind
- Helm
- GitHub
- Kubernetes Metrics Server

## Engineering achievements
- Installed Argo CD and verified all seven component pods.
- Resolved CRD annotation size and server-side field ownership conflicts.
- Created a declarative Argo CD Application manifest.
- Configured GitHub main branch as the desired-state source.
- Deployed the Helm application into an isolated platform-gitops namespace.
- Enabled automated synchronization, pruning and self-healing.
- Preserved the existing Helm-managed application and monitoring infrastructure.
- Installed Metrics Server and verified CPU and memory metrics.
- Demonstrated automatic configuration drift reconciliation.
- Verified final Argo CD status: Synced and Healthy.
- Verified application version 2.0.0 and development environment at runtime.

## Self-healing evidence
- Original ConfigMap LOG_LEVEL: debug.
- Introduced intentional drift: drift-test.
- Argo CD automatically restored the desired value: debug.
- No manual synchronization was required.

## Reproduction
- Install Argo CD v3.6.4 in the argocd namespace using server-side apply.
- Ensure the local ARM64-compatible cloud-native-platform-api:2.0.0 image is loaded into Kind.
- Apply gitops/argocd/platform-api.yaml.
- Verify synchronization and application health.

## Limitations
- Metrics Server uses kubelet-insecure-tls exclusively for the local Kind laboratory.
- Production environments require trusted kubelet certificates.
- GitOps deployment depends on the locally cached container image.
- Self-healing validates ConfigMap reconciliation, not runtime environment variable reloading.
- Runtime application verification was performed against one application replica.
- No additional Azure infrastructure was provisioned.

## Next phase
Phase 14 - Failure Testing and Troubleshooting.
