# Certificate Expiry Monitoring - Test Results

**Test date:** 11 December 2026  
**Environment:** AWS EC2 Ubuntu lab  
**Deployment:** Docker Compose

## 1. Fresh Clone and Setup

A clean clone was created from the public GitHub repository in a separate directory.

Repository:
https://github.com/ompatel-2004/certificate-expiry-monitoring

Results:

- Git clone completed successfully.
- Working tree was clean before setup.
- Certificate directories initially contained only `.gitkeep` files.
- Setup script generated a new 14-day self-signed lab certificate.
- Docker Compose configuration validation passed.
- The initial setup script generated the certificate and passed Compose validation, but startup encountered a container-name conflict with stopped containers from the original project.
- To isolate the test without modifying the main project, fixed container names were removed and host ports were changed in the temporary clone only.
- All five services then started successfully using the isolated Compose project.
- The original repository configuration was not changed by this test.

## 2. Service Health

| Component | Result |
|---|---|
| Prometheus | Passed |
| Blackbox Exporter | Passed |
| x509 Certificate Exporter | Passed |
| Alertmanager | Passed |
| Grafana | Passed |

Prometheus readiness, Alertmanager readiness and Grafana API health checks returned successful responses.

## 3. Prometheus Targets

All four active targets reported healthy:

| Target | Health |
|---|---|
| Prometheus | UP |
| Blackbox Exporter | UP |
| x509 Certificate Exporter | UP |
| HTTPS probe - example.com | UP |

## 4. Certificate Detection

The fresh setup generated a self-signed certificate:

- Common Name: lab-expiring.local
- Certificate file: lab-expiring.crt
- Valid from: 11 December 2026
- Expiry: 25 December 2026
- Validity: 14 days

Prometheus successfully returned the `x509_cert_not_after` metric with the certificate filename, subject and expiry timestamp.

## 5. Alert Evaluation

The following thresholds were previously tested using lab certificates representing approximately 14-day, 7-day and 1-day validity periods:

| Alert | Expected behaviour | Test result |
|---|---|---|
| 21-day warning | Fires within 21 days | Verified |
| 7-day critical | Fires within 7 days | Verified |
| 1-day emergency | Fires within 1 day | Verified |

During the fresh-clone test, the newly generated 14-day certificate triggered `CertificateExpiringIn21Days`. The 7-day and 1-day rules remained inactive, as expected.

## 6. Alertmanager

The fresh-clone test confirmed that Alertmanager received:

- Alert: CertificateExpiringIn21Days
- State: active
- Severity: warning

This verifies delivery to Alertmanager. Actual Mattermost notification delivery was not tested because an approved webhook was not available.

## 7. Grafana Provisioning

Fresh-clone validation confirmed:

- Prometheus datasource was provisioned successfully.
- Datasource was configured as the default datasource.
- Certificate Expiry Monitoring dashboard was provisioned.
- Dashboard appeared in the Monitoring folder.
- Grafana API health check returned database status `ok`.

## 8. Original Environment Restoration

After the fresh-clone test:

- Temporary test containers were removed.
- Temporary test network was removed.
- Docker volumes were not deleted.
- Original five monitoring containers were restarted.
- Original Prometheus readiness check passed.
- Original Grafana health check passed.
- Original certificate expiry metric remained available.

## 9. Outstanding Validation

The following items require external input or access:

- Actual Mattermost webhook notification and delivery test.
- Verification of internal S3, Vault, Consul and Nomad certificate inventory.
- Confirmation of service owners and renewal responsibilities.
- Mentor review and acceptance.
- Production deployment by the responsible engineering team.

## 10. Scope

All tests were performed in an isolated lab environment. No production infrastructure or company certificates were accessed or modified.

## Monitoring alerts

Prometheus successfully loaded all ten alert rules. All four monitoring targets and the HTTPS probe were healthy during normal operation.

Blackbox Exporter was stopped temporarily to test failure detection. Prometheus raised the `MonitoringTargetDown` alert, which cleared after the exporter was restarted.

The local test certificate also triggered `CertificateExpiringIn21Days`, confirming that certificate expiry monitoring was working as expected.

The certificate exporter was also reporting permission errors while reading the `.gitkeep` placeholder. The placeholder was removed, and the permission error counter remained at zero during the follow-up check. A `CertificateSourceReadErrors` alert was added and validated with the other rules.

The Grafana dashboard now includes monitoring status and active alerts panels alongside the certificate expiry gauge. Dashboard provisioning completed, and all three Prometheus queries returned data.
