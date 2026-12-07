# Lab 01: Docker image hardening

## Goal

Reduce a container image's attack surface and demonstrate the change with measurable before/after checks.

## Why it matters

Large images, unnecessary packages and root execution increase compromise impact and exposure. This lab shows a practical baseline and a small hardening improvement.

## Prerequisites

- Docker
- Optional: Trivy

## Build both variants

```bash
chmod +x scripts/run-lab.sh
./scripts/run-lab.sh
```

The script builds:

- `docker-hardening:insecure`: broad Python base image, default root user
- `docker-hardening:hardened`: slim Python base, dedicated application user

## Run and verify

```bash
docker run --rm -d --name docker-insecure -p 8081:8080 docker-hardening:insecure
curl http://127.0.0.1:8081/
docker exec docker-insecure id
docker rm -f docker-insecure

docker run --rm -d --name docker-hardened -p 8082:8080 docker-hardening:hardened
curl http://127.0.0.1:8082/
docker exec docker-hardened id
docker rm -f docker-hardened
```

## Scan

If Trivy is installed:

```bash
trivy image --severity HIGH,CRITICAL docker-hardening:insecure
trivy image --severity HIGH,CRITICAL docker-hardening:hardened
```

## Results

Measured results are recorded in `results/README.md`.

## Evidence

### Trivy before/after

![Trivy before/after comparison](results/screenshots/trivy-before-after.png)

### Runtime user verification

![Insecure and hardened runtime users](results/screenshots/runtime-user.png)

## Lessons learned

- A smaller base image can reduce package and image-size exposure.
- Running as a non-root application user limits write and privilege options.
- Scanners report packages from the full image, so the base choice matters.

## Cleanup

```bash
docker image rm docker-hardening:insecure docker-hardening:hardened
```
