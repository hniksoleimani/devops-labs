# Lab 03: Host monitoring with Prometheus and Grafana

## Goal

Monitor Linux host CPU, memory, disk and network metrics, then trigger and verify a high-CPU alert.

## Stack

- Node Exporter: host metrics
- Prometheus: scraping and alert evaluation
- Grafana: dashboard and visualization

## Start

```bash
docker compose -f 03-monitoring/compose.yaml up -d
```

Open:

- Grafana: http://localhost:3000 (admin/admin)
- Prometheus: http://localhost:9090
- Node Exporter: http://localhost:9100/metrics

## Trigger an alert

```bash
03-monitoring/scripts/stress.sh 8 90
```

This starts eight CPU-heavy containers for 90 seconds. Watch:

- Grafana `Host Monitoring` dashboard
- Prometheus Alerts page for `HighCPUUsage`

The alert should become active after CPU usage remains above 75% for one minute.

## Evidence

### Grafana baseline

![Grafana baseline dashboard](results/screenshots/grafana-baseline.png)

### Grafana under CPU stress

![Grafana dashboard during CPU stress](results/screenshots/grafana-cpu-stress.png)

### Prometheus alert firing

![Prometheus HighCPUUsage alert firing](results/screenshots/prometheus-alert-firing.png)

## Results

Record dashboard observations and alert timing in `results/README.md`.

## Cleanup

```bash
03-monitoring/scripts/cleanup.sh
```
