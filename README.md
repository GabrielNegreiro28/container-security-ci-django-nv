# Container Security CI/CD Lab — django.nV

> End-to-end DevSecOps pipeline for container security analysis of the deliberately vulnerable **django.nV** application, integrating Docker image linting, vulnerability scanning, CIS benchmark checks, Linux hardening checks, DAST, and consolidated reporting.

<p align="center">
  <img src="docs/screenshots/pipeline-overview.png" alt="GitLab CI/CD pipeline overview" width="720">
</p>

<p align="center">
  <a href="#"><img alt="Status" src="https://img.shields.io/badge/status-completed-brightgreen"></a>
  <a href="#"><img alt="Security" src="https://img.shields.io/badge/focus-container%20security-blue"></a>
  <a href="#"><img alt="DevSecOps" src="https://img.shields.io/badge/area-DevSecOps-purple"></a>
  <a href="#"><img alt="Docker" src="https://img.shields.io/badge/runtime-Docker-2496ED"></a>
  <a href="#"><img alt="CI/CD" src="https://img.shields.io/badge/CI%2FCD-GitLab%20Runner-orange"></a>
</p>

## Overview

This project implements a complete **DevSecOps security pipeline** for a containerized vulnerable web application.  
The goal is to demonstrate how multiple security tools can be orchestrated inside a CI/CD workflow to analyze different layers of a containerized system:

- Dockerfile quality and best practices
- Container image CVEs
- Docker host and daemon configuration
- Linux hardening controls inside containers
- Dynamic application security testing against a running web app
- Consolidated security reporting as pipeline artifacts

The target application is **django.nV**, a deliberately vulnerable Python/Django application used as a realistic test case for container and web application security analysis.

## Why this project matters

Modern software delivery pipelines need security checks before deployment. This project shows how to integrate security automation directly into CI/CD, transforming a vulnerable containerized application into a practical case study for:

- **Shift-left security**
- **Container image risk assessment**
- **CIS Docker Benchmark auditing**
- **Compliance-as-code**
- **DAST automation**
- **Artifact-based reporting**

## Architecture

```mermaid
flowchart LR
    A[Source Code + Dockerfile] --> B[Build Stage]
    B --> C[Hadolint]
    B --> D[Docker Image: django.nv:test]

    D --> E[Test Stage]
    E --> F[Trivy]
    E --> G[Docker Bench Security]
    E --> H[Chef InSpec]

    D --> I[DAST Stage]
    I --> J[OWASP ZAP Baseline Scan]

    C --> K[Report Stage]
    F --> K
    G --> K
    H --> K
    J --> K

    K --> L[Security Artifacts]
```

## Pipeline stages

| Stage | Tool | Purpose | Output |
|---|---|---|---|
| `build` | Hadolint | Dockerfile linting and best practices | `hadolint-results.json` |
| `build` | Docker | Builds the vulnerable app image | `django.nv:test` |
| `test` | Trivy | CVE scanning for OS and Python dependencies | `trivy-report.json` |
| `test` | Docker Bench Security | CIS Docker Benchmark checks | `docker-bench-results.txt` |
| `test` | Chef InSpec | Linux hardening compliance checks | `inspec-results.json` |
| `dast` | OWASP ZAP | Dynamic security scan against the running app | `zap-report.html`, `zap-report.json` |
| `report` | Shell aggregation | Consolidates all outputs | Final downloadable artifacts |

## Security results summary

| Area | Main findings |
|---|---|
| Dockerfile linting | 1 Hadolint warning: `DL3042` related to `pip` cache usage |
| Image vulnerabilities | 49 total vulnerabilities identified by Trivy |
| Critical CVEs | 9 critical vulnerabilities across OS and Python dependencies |
| Docker CIS audit | 117 checks executed; 32 PASS, 26 WARN, 59 INFO |
| InSpec compliance | 19 controls evaluated; 16 passed, 3 failed |
| DAST scan | 208 URLs scanned; 46 PASS, 21 WARN-NEW, 0 FAIL |
| Final report | 6 security artifacts collected successfully |

## Key findings

The scan results show that the application stack is intentionally insecure and outdated:

- The image uses an old Alpine Linux base.
- The application depends on Python 2.7 and Django 1.8.3.
- Multiple critical vulnerabilities were detected in OpenSSL-related packages and Python dependencies.
- OWASP ZAP detected web security weaknesses such as missing security headers, missing anti-CSRF protections, source code disclosure, private IP disclosure, and application error disclosure.
- Docker Bench identified development-oriented Docker configurations that would need hardening before production use.

## Technical highlights

This project demonstrates hands-on experience with:

- Docker and container networking
- GitLab CE self-hosting
- GitLab Runner with Docker executor
- Docker-out-of-Docker strategy using the host Docker socket
- Security tooling orchestration in CI/CD
- Artifact management in pipelines
- JSON and HTML security report generation
- Dynamic scanning of containerized web applications
- Troubleshooting container-to-container networking issues

## Repository structure

```text
.
├── .gitlab-ci.yml
├── README.md
├── SECURITY.md
├── CONTRIBUTING.md
├── docs/
│   ├── REPORT_SUMMARY.md
│   └── screenshots/
│       └── README.md
├── artifacts/
│   └── .gitkeep
└── scripts/
    └── cleanup-docker-resources.sh
```

## How to reproduce

> This lab assumes Docker, GitLab CE, and a GitLab Runner configured with Docker executor.

1. Clone the vulnerable application repository or place the application source in this project.
2. Configure a GitLab Runner with access to the Docker daemon.
3. Ensure the runner can reach the GitLab CE instance from inside build containers.
4. Commit and push the `.gitlab-ci.yml` file.
5. Run the pipeline.
6. Download the generated security artifacts from the final `report` job.

## Important security note

This project intentionally analyzes a vulnerable application and uses Docker configurations suitable for a local lab environment.  
Do **not** use this configuration as-is in production.

Before publishing the repository, make sure to:

- Remove real tokens, internal IPs, screenshots with sensitive data, and local machine identifiers.
- Avoid committing raw reports that include secrets or private infrastructure details.
- Keep only sanitized screenshots and sanitized artifact samples.

## Skills demonstrated

- DevSecOps
- Secure CI/CD
- Docker security
- Container vulnerability scanning
- CIS Docker Benchmark
- Compliance-as-code
- Dynamic application security testing
- GitLab CI/CD
- Security reporting
- Linux and container hardening

## Author

**Gabriel Negreiro Oliveira**  
Instituto Tecnológico de Aeronáutica — ITA

## License

This repository is intended for educational and portfolio purposes.
