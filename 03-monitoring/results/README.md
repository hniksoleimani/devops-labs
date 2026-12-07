# Host monitoring results

Run the lab and record screenshots or values here.

| Check | Baseline | During CPU stress |
|---|---:|---:|
| CPU usage | Normal | 99.92% |
| Memory usage | Pending | Pending |
| Root filesystem usage | Pending | Pending |
| `HighCPUUsage` alert | Inactive | Firing after 60 seconds |

## Evidence

- Grafana dashboard screenshot
- Prometheus alert-state screenshot
- Alert activation time
- Alert recovery time

## Screenshots

- [Grafana baseline](screenshots/grafana-baseline.png)
- [Grafana under CPU stress](screenshots/grafana-cpu-stress.png)
- [Prometheus alert firing](screenshots/prometheus-alert-firing.png)

## Verified run

Measured on December 7, 2026:

| Check | Baseline | During CPU stress |
|---|---:|---:|
| CPU usage | Normal | 99.92% |
| `HighCPUUsage` alert | Inactive | Firing after 60 seconds |

Grafana dashboard provisioned as `Host Monitoring`.

- Prometheus CPU query exceeded 75%.
- The alert moved from `pending` to `firing` after its one-minute duration.
