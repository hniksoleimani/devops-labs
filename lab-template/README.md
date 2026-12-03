# Lab XX: Title

## Goal

State the one skill this lab demonstrates.

## Why it matters

Explain the operational or security problem and the result for a team.

## Prerequisites

- Docker
- kubectl
- kind

## Setup

```bash
../scripts/setup-kind.sh
```

## Steps

1. Establish a baseline.
2. Apply the implementation.
3. Re-run the validation.
4. Record the before/after result.

## Verification

```bash
kubectl get nodes
```

## Results

| Check | Before | After |
|---|---:|---:|
| Example | 0 | 0 |

Include command output or reports under `results/`.

## Lessons learned

- What worked
- What failed or needed adjustment
- What you would change in production

## Cleanup

```bash
../scripts/delete-kind.sh
```
