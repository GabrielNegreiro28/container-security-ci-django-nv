# Security Policy

## Educational purpose

This repository is an educational DevSecOps lab. It intentionally targets a vulnerable application and demonstrates how security issues can be detected through a CI/CD pipeline.

## Do not use in production

The pipeline uses Docker socket mounting and privileged host-level checks that are appropriate for a controlled local lab, but should not be copied directly into production environments without a proper threat model.

## Sensitive data checklist before publishing

Before pushing this repository publicly, verify that you have removed:

- GitLab runner registration tokens
- Private IPs that reveal internal infrastructure
- Hostnames and usernames
- Screenshots containing secrets
- Raw artifacts containing sensitive environment details

## Reporting issues

If you find a security issue in this repository, open a GitHub issue with a clear description and reproduction steps.
