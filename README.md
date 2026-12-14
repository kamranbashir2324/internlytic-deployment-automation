# Internlytic Deployment Automation System

**Cloud & DevOps Engineering Project**

## Project Overview

The Internlytic Deployment Automation System is a Cloud and DevOps project designed to automate the building, validation, containerization, and deployment of a Flask application using Docker, GitHub Actions, and AWS.

The application is deployed on an AWS EC2 instance through a CI/CD pipeline with automated health checks and rollback functionality.

## Architecture

```text
Developer
   |
   v
GitHub Repository
   |
   v
GitHub Actions (CI/CD)
   |
   v
Application Validation
   |
   v
Docker Image Build
   |
   v
GitHub Container Registry
   |
   v
AWS OIDC Authentication
   |
   v
AWS Systems Manager (SSM)
   |
   v
AWS EC2 Instance
   |
   v
Docker Compose
   |
   v
Flask Application
   |
   v
Nginx Reverse Proxy
```

## Technologies Used

- **Cloud:** AWS EC2, IAM, OIDC, Systems Manager
- **Containerization:** Docker, Docker Compose
- **CI/CD:** GitHub Actions
- **Container Registry:** GitHub Container Registry (GHCR)
- **Programming:** Python, Flask
- **Application Server:** Gunicorn
- **Web Server:** Nginx
- **Operating System:** Ubuntu Linux
- **Scripting:** Bash
- **Version Control:** Git and GitHub

## Key Features

- Automated CI/CD pipeline.
- Python application validation.
- Automated Docker image building.
- Docker image publishing to GHCR.
- Automated deployment to AWS EC2.
- Secure AWS authentication using GitHub OIDC.
- Deployment using AWS Systems Manager.
- Environment variable configuration.
- Application health checks.
- Automatic rollback on deployment failure.
- Docker container health monitoring.
- Nginx reverse proxy configuration.

## Project Structure

```text
internlytic-deployment-automation/
│
├── app/
│   ├── app.py
│   └── requirements.txt
│
├── .github/
│   └── workflows/
│       └── deploy.yml
│
├── Dockerfile
├── .dockerignore
├── .gitignore
├── .env.example
├── compose.yaml
└── README.md
```

## CI/CD Pipeline Workflow

1. Developer pushes code to the GitHub main branch.
2. GitHub Actions checks out the source code.
3. Python dependencies are installed.
4. Application syntax and health endpoint are validated.
5. Docker image is built.
6. Docker image is pushed to GHCR.
7. GitHub Actions authenticates with AWS using OIDC.
8. AWS Systems Manager sends deployment commands to EC2.
9. Docker Compose pulls and starts the new application image.
10. Health checks verify the deployment.
11. If deployment fails, the previous working image is restored automatically.

## Environment Configuration

The application uses environment variables for configuration.

Create a `.env` file using `.env.example` as a template.

Example:

```env
PORT=5000
APP_ENV=production
IMAGE_TAG=latest
```

**Security:** Never commit actual secrets, credentials, or production environment files to GitHub.

## Deployment Verification

Check running Docker containers:

```bash
sudo docker compose ps
```

Check application health:

```bash
curl -fsS http://127.0.0.1:5000/health
```

Expected response:

```json
{
  "status": "healthy"
}
```

## Automatic Rollback

The deployment pipeline saves the previous Docker image tag before deploying a new version.

If the new deployment fails, the pipeline restores the previous working image and verifies application health.

The automatic rollback mechanism was successfully tested using an intentionally invalid Docker image tag.

## Project Outcome

Successfully implemented and tested an automated Docker-based CI/CD deployment system using AWS cloud infrastructure, GitHub Actions, secure OIDC authentication, and automatic rollback.

## Author

**Kamran Bashir**

- GitHub: https://github.com/kamranbashir2324
- GitLab: https://gitlab.com/kamranBashir24

