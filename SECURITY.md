# Security policy

## Supported versions

Only the latest release receives security fixes.

## Reporting a vulnerability

Please do not open a public issue. Use GitHub's private reporting:
[Report a vulnerability](https://github.com/JSGUYOT/vmware_exporter/security/advisories/new).

## Verifying a release

Each release archive has a signed build provenance attestation:

    gh attestation verify <archive>.tar.gz -R JSGUYOT/vmware_exporter
