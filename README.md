# devops-labs

Short, focused **hands-on labs**: one idea each, with steps, results and what I learned.

> Status: in progress. See [PLAN.md](PLAN.md) for milestones.

## Labs

| Lab | Topic | Status |
|---|---|---|
| 01 | Docker image hardening (Dockerfile + Trivy) | Done |
| 02 | Supply-chain security (Trivy, SBOM, deployment gate) | Done |
| 03 | Cost optimisation (OpenCost + right-sizing) | Planned |
| 04 | Disaster-recovery drill (Velero) | Planned |

## Lab format

Copy [`lab-template/`](lab-template/) for a new lab. Each lab folder contains:

- `README.md` for goal, setup, steps, results and lessons learned
- `manifests/` or application files for the lab
- `scripts/` for lab-specific automation
- `results/` for reports, screenshots and command output

## Docker labs

Docker labs run directly with Docker and do not require Kubernetes. Docker must be installed and running.
