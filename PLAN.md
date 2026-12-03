# devops-labs: plan

## Goal

Build a set of small, finished labs that each prove one skill with a clear before/after result. They fill the Lab section of the portfolio.

## Context

Labs are deliberately small (1–3 days). They can run on a local cluster (kind/k3d) or on the `homelab-gitops` cluster.

## Decisions

- One folder per lab (`01-k8s-hardening/`, …), one branch per lab (`lab/<name>`).
- Every lab ends with a results section: numbers, scan reports or timings.
- Local kind/k3d cluster by default, so labs cost nothing.

## Workflow

Every feature follows the same steps. Nothing starts until Hani says "go".

1. **Agree:** confirm the "Done when" for the feature.
2. **Branch:** `git switch <branch>` (already created from `main`).
3. **Build:** only that feature; keep notes in `NOTES.md`.
4. **Check:** it runs from a clean state with the documented commands.
5. **Review:** Hani checks it; repeat 3–4 until approved.
6. **Merge:** merge into `main`, mark the feature Done below.

## Features

| # | Feature | Branch | Done when | Status |
|---|---|---|---|---|
| 0 | Repo skeleton & lab template | `feature/lab-template` | Folder structure, lab README template, a script to spin up a local kind/k3d cluster | Planned |
| 1 | Lab 01: K8s hardening | `lab/k8s-hardening` | kube-bench CIS report → Kyverno policies → re-scan showing fixes | Planned |
| 2 | Lab 02: Supply chain | `lab/supply-chain` | Trivy scan, SBOM, cosign-signed image, unsigned images blocked on deploy | Planned |
| 3 | Lab 03: Cost | `lab/cost` | OpenCost dashboard plus right-sizing, before/after cost table | Planned |
| 4 | Lab 04: DR drill | `lab/dr-drill` | Namespace deleted and restored with Velero, restore time measured | Planned |

## Portfolio deliverables

- Portfolio Lab 1–4 cards, each linking to its lab folder
- "View lab repository" button pointing to this repo

## Open questions

- [ ] Local cluster (kind/k3d) or the homelab cluster for labs?
- [ ] Any other lab topics to add (chaos, eBPF/Cilium, Backstage)?
