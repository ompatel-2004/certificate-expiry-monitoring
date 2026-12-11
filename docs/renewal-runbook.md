# Certificate Renewal Runbook

## 1. Certbot

For certificates managed by Certbot:

Check renewal status:

    sudo certbot certificates

Test renewal:

    sudo certbot renew --dry-run

Renew certificates:

    sudo certbot renew

After renewal, reload the relevant web server, for example:

    sudo systemctl reload nginx

Verify the new certificate expiry and confirm the HTTPS endpoint works.

## 2. Vault PKI

For certificates issued through Vault PKI:

1. Identify the correct PKI mount and role.
2. Check the certificate's expiry and renewal requirements.
3. Request a replacement certificate using the approved Vault role.
4. Install the certificate and corresponding private key securely.
5. Reload or restart the dependent service if required.
6. Verify the new expiry and service health.

Example command (replace the mount, role and hostname):

    vault write pki/issue/<role> common_name=<hostname>

Follow the organisation's Vault policy and approved issuance process.

## 3. Manual / CA-issued certificates

1. Identify the certificate owner and issuing CA.
2. Generate a new private key and CSR when required.
3. Submit the CSR to the approved CA.
4. Obtain the signed certificate and required chain.
5. Back up the existing certificate securely.
6. Install the replacement certificate and key with appropriate permissions.
7. Reload the dependent service.
8. Verify the certificate dates and endpoint health.

## 4. Monitoring verification

After renewal:

1. Check the certificate expiry using OpenSSL:

       openssl x509 -in <certificate-file> -noout -dates

2. Confirm the exporter detects the updated certificate.
3. Check the certificate metrics in Prometheus.
4. Confirm that the old expiry alert resolves.
5. Check the endpoint and service health.

## Important

Never commit private keys, CA credentials, Vault tokens or webhook URLs to Git.

Follow the service owner's approved renewal procedure. This lab does not renew production certificates.
