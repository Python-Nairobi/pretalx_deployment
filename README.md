# pyconke_pretalx
## Pretalx Production Deployment (Custom Docker Hybrid)

This repository contains the configuration files to deploy [Pretalx](https://pretalx.com/), a conference management system, in a highly secure, production-ready environment.

Unlike the community `pretalx-docker` repository, this setup uses a custom `Dockerfile` that pulls the **official, Pretalx-supported release directly from PyPI**, while still utilizing Docker Compose to seamlessly orchestrate the database, Redis cache, and Celery background workers.

## Features
* **Official Source:** Installs Pretalx via `pip`, adhering strictly to official release channels.
* **Secure Secrets:** Uses a `.env` file to inject database and SMTP credentials securely.
* **High Performance:** Configured for an Nginx reverse proxy on the host machine to serve static assets and media files directly from disk, bypassing the Python application for maximum speed.
* **Automated SSL:** Ready for Let's Encrypt (Certbot) integration.

---

## Prerequisites

Before deploying, ensure your VPS (Ubuntu/Debian recommended) meets the following requirements:
* **Root or Sudo access.**
* **Domain Name:** An `A Record` pointing to your server's public IP (e.g., `cfp.yourdomain.com`).
* **SMTP Credentials:** An email provider (SendGrid, Mailgun, AWS SES, etc.) to send speaker notifications and password resets.

---

## 1. System Preparation

Log into your VPS and install the necessary system dependencies (Docker, Nginx, and Certbot).

```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Install Nginx and Certbot
sudo apt install nginx certbot python3-certbot-nginx -y

# Install Docker
curl -fsSL [https://get.docker.com](https://get.docker.com) -o get-docker.sh
sudo sh get-docker.sh

# Add your user to the Docker group
sudo usermod -aG docker $USER
newgrp docker
