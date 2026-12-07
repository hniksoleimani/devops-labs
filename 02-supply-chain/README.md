# Lab 02: Supply-chain evidence

## Goal

Produce two pieces of supply-chain evidence for one local image:

1. A vulnerability report from Trivy.
2. A CycloneDX SBOM from Syft.

Then demonstrate a deployment gate that fails for the selected severity.

## Prerequisites

- Docker
- Internet access to pull Trivy and Syft

## Run

```bash
chmod +x 02-supply-chain/scripts/*.sh
02-supply-chain/scripts/run-lab.sh
```

This builds `supply-chain-lab:1.0.0`, scans it, and creates:

- `results/trivy.txt`
- `results/sbom.cdx.json`

## Gate

Run a gate for CRITICAL findings:

```bash
02-supply-chain/scripts/check-image.sh supply-chain-lab:1.0.0 CRITICAL
```

Exit code `0` means the gate passed. Exit code `1` means findings reached the configured severity threshold.

## Demonstrate a failure

```bash
02-supply-chain/scripts/check-image.sh python:3.12-slim CRITICAL
```

The result depends on the current vulnerability database. To demonstrate a strict gate against a known vulnerable image, use an intentionally old image that has CRITICAL findings rather than claiming every image is unsafe.

## Cleanup

```bash
02-supply-chain/scripts/cleanup.sh
```

## Evidence

### Trivy summary

![Trivy supply-chain summary](results/screenshots/trivy-summary.png)

### CycloneDX SBOM

![CycloneDX SBOM summary](results/screenshots/sbom-summary.png)

## Lessons learned

Record concrete scan counts and gate behavior in `results/README.md`.
