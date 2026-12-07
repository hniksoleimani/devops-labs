# Supply-chain results

Measured locally with Docker, Trivy, and Syft on December 7, 2026.

| Check | Result |
|---|---:|
| Image | `supply-chain-lab:1.0.0` |
| HIGH findings | 54 |
| CRITICAL findings | 0 |
| SBOM | CycloneDX JSON |
| CRITICAL gate | Exit code 0 |
| HIGH gate | Exit code 1 |

## Gate behavior

- The CRITICAL-only gate passed: exit code `0`.
- The HIGH-and-above gate failed: exit code `1`.
- This demonstrates that one image can pass or fail a deployment gate based on the configured severity threshold.

## Screenshot evidence

- [Trivy summary](screenshots/trivy-summary.png)
- [CycloneDX SBOM summary](screenshots/sbom-summary.png)
