# CloudPulse

## Infrastructure & Reliability Platform

CloudPulse is a personal, hands-on DevOps,
Platform Engineering and SRE portfolio project.

The project demonstrates the progressive implementation
of automated infrastructure, application deployment,
security, monitoring and reliability engineering.

## Current Features

- Python Flask web application
- Infrastructure-style dashboard
- Application health check endpoint
- Process uptime monitoring
- Environment-based configuration
- Automated application tests using Pytest

## Technology Stack

### Implemented
- Python
- Flask
- HTML and CSS
- Pytest
- Git
- Linux (Ubuntu)

### Planned
- AWS
- Terraform
- Docker
- Ansible
- GitHub Actions
- Kubernetes
- Helm
- Argo CD
- Prometheus
- Grafana
- Loki
- Trivy

## Run Locally

Create and activate a Python virtual environment:

    python3 -m venv .venv
    source .venv/bin/activate

Install dependencies:

    python -m pip install -r requirements.txt

Start the application:

    python app/app.py

Open http://localhost:5000

## Health Check

http://localhost:5000/health

## Run Automated Tests

    python -m pytest -v

## Project Status

Currently under active development.

This is a personal learning and portfolio project
implementing production-style DevOps practices.

# CloudPulse

## Infrastructure & Reliability Platform

CloudPulse is a hands-on DevOps, Platform Engineering and Site Reliability Engineering portfolio project demonstrating application deployment, infrastructure automation, container security, observability and reliability practices.

## Current Implementation

- Python and Flask web application
- Application health and uptime dashboard
- REST health check endpoint
- Automated application testing
- Multi-stage Docker image
- Gunicorn WSGI server
- Non-root container execution
- Docker Compose deployment
- CPU and memory resource limits
- Automated container health checks
- Container and worker recovery
- Incident investigation and documentation

## Run Locally

Prerequisites: Docker and Docker Compose.

```bash
docker compose up -d --build
```

Application: http://localhost:5000

Health endpoint: http://localhost:5000/health

## Verify Deployment

```bash
docker compose ps
curl -i http://localhost:5000/health
```

## Reliability Validation

| Test | Result |
|---|---|
| Container health check | Passed |
| Automatic container restart | Passed |
| Non-root execution | Passed |
| Permission error remediation | Passed |
| Consecutive HTTP requests | 20/20 successful |
| Failed HTTP requests during smoke test | 0 |

## Security Practices

- Minimal Python base image
- Multi-stage container build
- Non-root application user
- Restricted container privileges
- Localhost port binding
- Resource consumption limits

## Planned Enhancements

- AWS infrastructure
- Terraform
- Ansible
- GitHub Actions CI/CD
- Trivy security scanning
- Kubernetes
- Helm
- Argo CD
- Prometheus
- Grafana
- Loki
- SRE monitoring and incident management

## Project Status

Active development — local container deployment and basic reliability validation completed.

This project is a production-style learning environment, not a production-certified platform.