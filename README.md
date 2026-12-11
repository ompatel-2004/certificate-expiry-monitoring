# Certificate Expiry Monitoring

A certificate monitoring lab built with Prometheus, Blackbox Exporter,
x509 Certificate Exporter, Alertmanager and Grafana.

The aim is to detect certificates approaching expiry and generate alerts
before they expire.

## Components

- Prometheus: collects metrics and evaluates alert rules.
- Blackbox Exporter: checks public HTTPS endpoints.
- x509 Certificate Exporter: monitors local certificate files.
- Alertmanager: receives and routes alerts.
- Grafana: displays certificate expiry information.

## Architecture

See [Architecture](docs/architecture.md).

## Requirements

- Linux or Ubuntu
- Docker Engine
- Docker Compose plugin
- Git
- OpenSSL

## Setup

Clone the repository:

    git clone https://github.com/ompatel-2004/certificate-expiry-monitoring.git
    cd certificate-expiry-monitoring

Run the setup script:

    ./scripts/setup.sh

The script checks dependencies, generates a 14-day self-signed lab
certificate if none exists, validates Docker Compose configuration
and starts the monitoring services.

## Access

The web interfaces are bound to localhost.

| Service | URL |
|---|---|
| Prometheus | http://localhost:9090 |
| Alertmanager | http://localhost:9093 |
| Grafana | http://localhost:3000 |

For a remote EC2 instance, create an SSH tunnel:

    ssh -L 9090:localhost:9090 -L 3000:localhost:3000 -L 9093:localhost:9093 ubuntu@<EC2_PUBLIC_IP>

Keep the SSH session open while accessing the interfaces.

On a fresh Grafana installation, use admin/admin and change the
password when prompted.

## Certificate monitoring

Place public PEM-encoded certificate files (.crt) in:

    monitored-certs/

The x509 exporter monitors this directory.

Public HTTPS endpoints can be added to the blackbox-https-probe job in:

    prometheus/prometheus.yml

## Alert thresholds

| Threshold | Severity |
|---|---|
| Within 21 days | warning |
| Within 7 days | critical |
| Within 1 day | emergency |

The rules are in `prometheus/rules/certificate-alerts.yml`.

## Alert notifications

Alertmanager is configured with a Mattermost receiver placeholder.
Replace it with an approved integration before expecting actual
Mattermost notifications.

Do not commit webhook URLs or other secrets to Git.

## Grafana

The Prometheus datasource and dashboard are provisioned from:

- `grafana/provisioning/datasources/`
- `grafana/provisioning/dashboards/`
- `grafana/dashboards/`

The dashboard is named Certificate Expiry Monitoring.

## Inventory

The certificate inventory template is available at:

    inventory/certificate-inventory.csv

The S3, Vault, Consul and Nomad entries are illustrative placeholders.
They must be verified with the relevant service owners before being
treated as actual infrastructure inventory.

## Renewal procedures

See [Certificate Renewal Runbook](docs/renewal-runbook.md) for
Certbot, Vault PKI and manual certificate renewal procedures.

## Testing

The lab was tested with self-signed certificates representing
approximately 14-day, 7-day and 1-day validity periods.

All three Prometheus alert thresholds were verified, and the alerts
were received by Alertmanager.

## Scope and limitations

This is a lab demonstration. It does not connect to or modify
internal company infrastructure.

Production deployment, actual certificate ownership, renewal methods
and Mattermost delivery require confirmation and access from the
relevant engineering teams.
