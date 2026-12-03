# devops-labs

Short, focused **hands-on labs**: one idea each, with steps, results and what I learned.

> Status: in progress. See [PLAN.md](PLAN.md) for milestones.

## Labs

| Lab | Topic | Status |
|---|---|---|
| 01 | Kubernetes hardening (CIS + Kyverno) | Planned |
| 02 | Supply-chain security (Trivy, SBOM, cosign) | Planned |
| 03 | Cost optimisation (OpenCost + right-sizing) | Planned |
| 04 | Disaster-recovery drill (Velero) | Planned |

## Lab format

Copy [`lab-template/`](lab-template/) for a new lab. Each lab folder contains:

- `README.md` for goal, setup, steps, results and lessons learned
- `manifests/` for Kubernetes or infrastructure manifests
- `scripts/` for lab-specific automation
- `results/` for reports, screenshots and command output

## Local cluster

The labs use a disposable local [kind](https://kind.sigs.k8s.io/) cluster. Docker, kind and kubectl must be installed and Docker must be running.

```bash
./scripts/setup-kind.sh
kubectl get nodes
./scripts/delete-kind.sh
```

Set `KIND_CLUSTER_NAME` to use a different cluster name:

```bash
KIND_CLUSTER_NAME=my-lab ./scripts/setup-kind.sh
```
