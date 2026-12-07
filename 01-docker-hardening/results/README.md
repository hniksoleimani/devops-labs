# Docker hardening results

Measured locally with Docker and Trivy on December 4, 2026.

| Check | Insecure | Hardened |
|---|---:|---:|
| Image size | 412,105,828 bytes | 43,265,927 bytes |
| Configured user | root | app |
| Runtime user | uid=0(root) gid=0(root) | uid=999(app) gid=999(app) |
| HIGH vulnerabilities | 289 | 54 |
| CRITICAL vulnerabilities | 5 | 0 |

## Runtime check

- Both containers returned `Docker hardening lab` over HTTP.
- The insecure container ran as UID 0.
- The hardened container ran as UID 999.

## Result

The slim image reduced HIGH findings from 289 to 54 and removed all 5 CRITICAL findings in this scan. Image size fell from about 412 MB to 43 MB (about 89%).

## Screenshot evidence

- [Trivy before/after](screenshots/trivy-before-after.png)
- [Runtime user verification](screenshots/runtime-user.png)

Current Trivy totals: insecure 397 HIGH / 6 CRITICAL; hardened 54 HIGH / 0 CRITICAL.
