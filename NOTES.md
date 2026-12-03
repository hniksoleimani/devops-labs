# Feature notes: lab template

## Implementation

- Added `lab-template/` with README, manifests, scripts and results folders.
- Added `scripts/setup-kind.sh` and `scripts/delete-kind.sh`.
- Scripts validate Docker, kind and kubectl and support `KIND_CLUSTER_NAME`.

## Verification

- `bash -n` passed for both scripts.
- `git diff --check` passed.
- Created `devops-labs` cluster successfully.
- Node status: `Ready`.
- Re-running setup detected and reused the existing cluster.
- Delete script removed the cluster successfully.
- Final check confirmed no Kind clusters remained.

## Environment

- Kind node image: `kindest/node:v1.35.1`
- Kubernetes: `v1.35.1`
