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
