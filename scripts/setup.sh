#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_DIR"

echo "Certificate Expiry Monitoring - Setup"
echo "--------------------------------------"

for command in docker openssl; do
    if ! command -v "$command" >/dev/null 2>&1; then
        echo "Error: $command is not installed."
        exit 1
    fi
done

if docker info >/dev/null 2>&1; then
    DOCKER=(docker)
elif command -v sudo >/dev/null 2>&1 && sudo docker info >/dev/null 2>&1; then
    DOCKER=(sudo docker)
else
    echo "Error: Cannot access Docker."
    exit 1
fi

if ! "${DOCKER[@]}" compose version >/dev/null 2>&1; then
    echo "Error: Docker Compose plugin is required."
    exit 1
fi

mkdir -p certs monitored-certs secrets
touch secrets/mattermost_webhook_url
chmod 700 secrets
chmod 600 secrets/mattermost_webhook_url

if ! find monitored-certs -maxdepth 1 -type f -name '*.crt' -print -quit | grep -q .; then
    echo "Generating a 14-day self-signed lab certificate..."
    umask 077
    openssl req -x509 -newkey rsa:2048 \
        -keyout certs/lab-expiring.key \
        -out monitored-certs/lab-expiring.crt \
        -days 14 \
        -nodes \
        -subj "/CN=lab-expiring.local"

    chmod 600 certs/lab-expiring.key
    chmod 644 monitored-certs/lab-expiring.crt
fi

REQUIRED_FILES=(
    docker-compose.yml
    prometheus/prometheus.yml
    prometheus/rules/certificate-alerts.yml
    blackbox/blackbox.yml
    alertmanager/alertmanager.yml
    grafana/provisioning/datasources/prometheus.yml
    grafana/provisioning/dashboards/dashboard.yml
    grafana/dashboards/certificate-expiry.json
)

for file in "${REQUIRED_FILES[@]}"; do
    if [[ ! -f "$file" ]]; then
        echo "Error: Missing required file: $file"
        exit 1
    fi
done

echo "Checking Docker Compose configuration..."
"${DOCKER[@]}" compose config -q

echo "Starting monitoring services..."
"${DOCKER[@]}" compose up -d

echo
echo "Current service status:"
"${DOCKER[@]}" compose ps

echo
echo "Setup command completed."
echo "Prometheus:   http://localhost:9090"
echo "Alertmanager: http://localhost:9093"
echo "Grafana:      http://localhost:3000"
echo
echo "Fresh Grafana login: admin / admin (change on first login)."
echo "Mattermost delivery requires an approved webhook URL."
