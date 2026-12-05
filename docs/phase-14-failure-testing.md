# Phase 14 - Failure Testing and Troubleshooting

## Status
Technical implementation completed: December 5, 2026.

## Engineering achievements
- Established a healthy Kubernetes workload baseline with two available replicas.
- Simulated individual pod failure and verified automatic ReplicaSet recovery.
- Diagnosed repeated container startup failures using termination states, exit code 1 and Kubernetes BackOff events.
- Verified five container restarts during the startup failure exercise.
- Reproduced ErrImagePull and ImagePullBackOff using a nonexistent GHCR image tag.
- Identified the registry NotFound response as the image retrieval failure cause.
- Removed both temporary diagnostic pods.
- Temporarily disabled Argo CD automated synchronization for native Kubernetes rollback testing.
- Introduced a faulty deployment revision using an invalid container image.
- Verified that the rolling update strategy preserved both original healthy replicas during the observed failed rollout.
- Successfully rolled back to the known-good deployment revision.
- Verified that the faulty ReplicaSet scaled down to zero.
- Restored Argo CD automated synchronization, pruning and self-healing.
- Verified final GitOps status: Synced and Healthy.

## Post-recovery application validation
- Root endpoint: HTTP 200.
- Health endpoint: HTTP 200.
- Readiness endpoint: HTTP 200.
- Version endpoint: HTTP 200.
- Application version: 2.0.0.
- Application environment: development.
- Application status: running.

## Troubleshooting tools
- kubectl get
- kubectl describe
- kubectl logs
- kubectl rollout history
- kubectl rollout undo
- kubectl patch
- Kubernetes container states, exit codes and events.

## Limitations
- Previous diagnostic container logs were unavailable.
- Explicit CrashLoopBackOff status was not captured, but repeated termination and BackOff events were verified.
- Continuous HTTP availability during failure and rollback was not measured.
- Both application replicas were hosted on the same worker node.
- Kubernetes rollback issued a last-applied-configuration annotation warning.
- Testing was conducted in the local Kind development environment.
- No additional Azure infrastructure was provisioned.

## Next phase
Phase 15 - Production Validation and Portfolio Closure.
