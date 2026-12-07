# devops-labs: plan

## Goal

Build a set of small, finished labs that each prove one skill with a clear before/after result. They fill the Lab section of the portfolio.

## Context

Labs are deliberately small (1–3 days) and use a local environment with no cloud cost by default.

## Decisions

- One folder per lab (`01-docker-hardening/`, `02-supply-chain/`, …), one branch per lab (`lab/<name>`).
- Every lab ends with a measured results section.
- Docker labs run without Kubernetes unless Kubernetes itself is the topic.

## Features

| # | Feature | Branch | Done when | Status |
|---|---|---|---|---|
| 0 | Repo skeleton & lab template | `feature/lab-template` | Folder structure, lab README template, a script to spin up a local kind/k3d cluster | Done |
| 1 | Lab 01: Docker image hardening | `lab/docker-hardening` | Insecure and hardened images built and compared using Trivy, image size and runtime user checks | Done |
| 2 | Lab 02: Supply-chain security | `lab/supply-chain` | Trivy scan, SBOM, signed image and unsigned-image rejection | Done |
| 3 | Lab 03: Host monitoring | `lab/monitoring` | Prometheus and Grafana dashboard plus a verified CPU alert | Done |
| 4 | Lab 04: Jenkins CI/CD | `lab/jenkins` | Declarative pipeline runs tests, builds image, scans with Trivy and smoke-tests the container | Done |

## Portfolio deliverables

- Portfolio Lab 1–4 cards, each linking to its lab folder
- "View lab repository" button pointing to this repo
