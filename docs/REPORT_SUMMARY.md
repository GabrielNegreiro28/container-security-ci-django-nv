# Report Summary

This document summarizes the container security CI/CD lab implemented for the vulnerable `django.nV` application.

## Objective

Build a GitLab CI/CD pipeline capable of running automated security checks across the container lifecycle:

1. Dockerfile linting
2. Container image vulnerability scanning
3. Docker host security auditing
4. Container hardening compliance checks
5. Dynamic web application security testing
6. Consolidated reporting

## Environment

- GitLab CE self-hosted locally
- GitLab Runner with Docker executor
- Docker Engine on the host machine
- Docker-out-of-Docker strategy through `/var/run/docker.sock`
- Vulnerable target application: `django.nV`

## Tools

| Tool | Category | Role |
|---|---|---|
| Hadolint | Static analysis | Dockerfile best-practice linting |
| Trivy | SCA / CVE scanning | OS and language dependency vulnerability detection |
| Docker Bench Security | Host/container benchmark | CIS Docker Benchmark auditing |
| Chef InSpec | Compliance-as-code | Linux hardening validation |
| OWASP ZAP | DAST | Runtime web application security scanning |

## Main results

| Tool | Result |
|---|---|
| Hadolint | 1 warning: `DL3042` |
| Trivy | 49 vulnerabilities, including 9 critical |
| Docker Bench Security | 117 checks: 32 PASS, 26 WARN, 59 INFO |
| InSpec | 19 controls: 16 passed, 3 failed |
| OWASP ZAP | 208 URLs scanned, 21 warnings, 0 failures |
| Report job | 6 artifacts collected successfully |

## Lessons learned

- Security automation works best when each tool covers a different layer of the system.
- Container networking is a key challenge for DAST automation.
- Docker named volumes solved the artifact-generation problem in the ZAP stage.
- Vulnerability scanning and DAST produce complementary results.
- Local lab configurations often require privileges that should be avoided or tightly controlled in production.
