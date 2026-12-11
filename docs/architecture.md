# Architecture

## Overview

The lab runs on one Ubuntu EC2 instance using Docker Compose.

## Components

- Prometheus: collects metrics and evaluates certificate expiry rules.
- Blackbox Exporter: checks public HTTPS endpoints and their TLS certificates.
- x509 Certificate Exporter: reads local certificate files and exposes expiry metrics.
- Alertmanager: receives and routes alerts from Prometheus.
- Grafana: displays certificate expiry information.

## Data flow

1. Blackbox Exporter checks the configured HTTPS endpoint.
2. x509 Certificate Exporter reads certificates from `monitored-certs/`.
3. Prometheus collects both sets of metrics every 30 seconds.
4. Prometheus evaluates the 21-day, 7-day and 1-day alert rules.
5. Alertmanager receives the alerts.
6. Grafana displays the remaining certificate validity.

## Network access

Prometheus, Grafana and Alertmanager web interfaces are bound to localhost. They can be accessed through an SSH tunnel.

Exporters communicate with Prometheus over the internal Docker network.

## Scope

This is a lab environment. The public endpoint is used for testing. Internal S3, Vault, Consul and Nomad inventory entries are placeholders and require verification.
