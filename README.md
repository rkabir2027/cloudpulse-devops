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