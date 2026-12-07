# Lab notes: Docker image hardening

## Implementation

- Built an insecure variant from `python:3.12`.
- Built a hardened variant from `python:3.12-slim` with a dedicated `app` user.
- Added a local HTTP service and an automated build/report script.

## Measurements

- Insecure size: 412,105,828 bytes.
- Hardened size: 43,265,927 bytes (about 89% smaller).
- Insecure runtime user: `root` (UID 0).
- Hardened runtime user: `app` (UID 999).
- Trivy HIGH findings: 289 before, 54 after.
- Trivy CRITICAL findings: 5 before, 0 after.

## Verification

- Both images built successfully.
- Both containers served the expected HTTP response.
- The hardened container started and ran as UID 999.
- Temporary containers were removed after testing.

# Lab notes: Supply-chain evidence

## Implementation

- Built `supply-chain-lab:1.0.0` from `python:3.12-slim`.
- Generated a Trivy vulnerability report.
- Generated a CycloneDX SBOM with Syft.
- Added an exit-code-based vulnerability deployment gate.

## Measurements

- Trivy HIGH findings: 54.
- Trivy CRITICAL findings: 0.
- CycloneDX SBOM: generated successfully.
- CRITICAL gate: exit code 0.
- HIGH gate: exit code 1.

## Verification

- The image built successfully.
- Trivy and Syft completed through containerized tools.
- The CRITICAL gate passed.
- The HIGH gate failed as designed.

# Lab notes: Host monitoring with Prometheus and Grafana

## Implementation

- Ran Node Exporter for host metrics.
- Ran Prometheus with a 75% CPU alert rule.
- Provisioned Grafana with Prometheus and a host monitoring dashboard.
- Used eight Alpine containers to generate CPU load.

## Measurements

- CPU usage during stress: 99.92%.
- Alert threshold: above 75%.
- Alert duration: 60 seconds.
- Final alert state: firing.

## Verification

- Prometheus and Grafana health endpoints passed.
- Node Exporter exposed CPU metrics.
- Grafana dashboard API returned `Host Monitoring`.
- `HighCPUUsage` moved from pending to firing.

# Lab notes: Jenkins CI/CD

## Implementation

- Started Jenkins with Docker outside of Docker access.
- Added a declarative pipeline with test, build, scan and smoke-test stages.
- Archived the Trivy report as a Jenkins artifact.

## Measurements

- Unit test: 1 passed.
- Trivy HIGH findings: 54.
- Trivy CRITICAL findings: 0.
- Smoke test: returned `Jenkins CI/CD lab`.

## Verification

- Jenkins login page returned successfully.
- Unit test container passed.
- Docker image built successfully.
- Trivy generated a report.
- Smoke-test container served HTTP successfully.
