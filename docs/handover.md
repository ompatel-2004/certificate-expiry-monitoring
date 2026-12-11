# Certificate Expiry Monitoring - Mentor Handover

## 1. Project Overview

This project demonstrates certificate expiry monitoring using Prometheus, Blackbox Exporter, x509 Certificate Exporter, Alertmanager and Grafana.

The objective is to identify certificates approaching expiry and generate alerts before expiration.

The implementation was developed and tested in an isolated AWS EC2 lab environment.

## 2. Completed Work

- Docker Compose environment configured with five monitoring services.
- Prometheus configured to scrape monitoring metrics.
- Blackbox Exporter configured for public HTTPS endpoint checks.
- x509 Certificate Exporter configured to monitor local certificate files.
- Certificate expiry alert rules configured for 21, 7 and 1 days.
- Alertmanager configured with a Mattermost receiver placeholder.
- Grafana Prometheus datasource provisioned automatically.
- Certificate expiry dashboard provisioned automatically.
- Certificate inventory template created.
- Renewal runbook documented for Certbot, Vault PKI and manual renewal.
- Setup script created for repeatable lab deployment.
- Fresh GitHub clone and setup successfully tested.
- Original monitoring environment restored after testing.

## 3. Repository

GitHub:
https://github.com/ompatel-2004/certificate-expiry-monitoring

Important documentation:

- `docs/architecture.md` - Architecture and component overview.
- `docs/renewal-runbook.md` - Certificate renewal procedures.
- `docs/test-results.md` - Validation results.
- `inventory/certificate-inventory.csv` - Inventory template.

## 4. Pending Mentor and Engineering Input

### Mattermost Integration

The Alertmanager receiver currently contains a placeholder webhook URL.

Required:
- Provide an approved Mattermost incoming webhook.
- Configure the webhook securely.
- Test warning, critical and emergency notifications.
- Confirm resolved notification behaviour.

Do not commit webhook URLs or secrets to Git.

### Internal Certificate Inventory

The S3, Vault, Consul and Nomad entries are illustrative placeholders.

Required:
- Confirm actual services and certificate endpoints.
- Identify certificate owners and responsible teams.
- Confirm certificate storage locations.
- Verify renewal methods and responsible owners.
- Confirm monitoring access and requirements.

### Mentor Review

Required:
- Review the architecture and implementation.
- Review the inventory template.
- Review alert thresholds and notification routing.
- Confirm whether the lab meets the assigned acceptance criteria.
- Identify any changes required before production implementation.

## 5. Production Handover

This repository is a lab implementation, not a production deployment.

The responsible engineering team must:
- Validate production infrastructure and certificate inventory.
- Approve monitoring access and deployment configuration.
- Configure approved notification integrations.
- Review security, permissions and secret management.
- Implement and validate production monitoring.
- Establish certificate renewal ownership and operational procedures.

No production infrastructure was accessed or modified during this project.

## 6. Supporting Evidence

See `docs/test-results.md` for fresh-clone setup, service health, certificate detection, alert evaluation, Alertmanager receipt and Grafana provisioning results.

## 7. Handover Status

The lab implementation and fresh-deployment validation are complete.

Production integration, internal inventory verification, Mattermost delivery testing and mentor acceptance remain pending.
