# AWS EC2 Static Website Deployment

A static website deployment on AWS EC2 using Ubuntu 24.04 LTS and Apache HTTP Server, with a dedicated Virtual Host, automated file deployment, and public HTTP access.

## Project Overview

This project implements a static website hosting environment on AWS EC2. An Ubuntu 24.04 LTS instance provides the server environment, while Apache HTTP Server handles incoming HTTP requests and serves the website's HTML and CSS files.

A dedicated Apache Virtual Host isolates the website configuration and maps requests to a project-specific document root. A deployment script automates the transfer of website files and reloads Apache to apply updates.

The deployment includes AWS network access configuration, server provisioning, web-server configuration, and application-level validation.

## Problem Statement

Hosting a static website on a cloud-based Linux server requires coordination between infrastructure provisioning, network access, web-server configuration, file management, and deployment operations.

Without a structured configuration, website deployments can introduce inconsistencies in document roots, service configuration, file permissions, and update procedures.

## Solution

Implemented an AWS EC2-based website hosting environment using Ubuntu and Apache.

The solution includes:

- **Cloud infrastructure:** An AWS EC2 instance provides the hosting environment.
- **Network configuration:** Security Group rules control SSH administration and public HTTP access.
- **Web server:** Apache HTTP Server handles incoming website requests.
- **Virtual Host isolation:** A dedicated Virtual Host serves the project from its own document root.
- **Deployment automation:** A shell script copies website files into the configured document root and reloads Apache.
- **Configuration validation:** Apache configuration checks and HTTP requests verify the deployment.
- **Public accessibility:** The website is accessible through the EC2 instance's public IPv4 address.

## Architecture

### Deployment Architecture

![AWS EC2 Apache deployment architecture](docs/screenshots/cloud-deployment-demo-architecture.drawio.png)

### Request Processing Flow

```text
Internet Visitor
       |
       | HTTP :80
       v
AWS EC2 Instance
Ubuntu 24.04 LTS
       |
       v
Apache HTTP Server
       |
       v
Apache Virtual Host
       |
       v
/var/www/cloud-deployment-demo/public
       |
       v
HTML + CSS Website
```

### Architecture Components

| Component | Responsibility |
|---|---|
| AWS EC2 | Hosts the website infrastructure |
| Ubuntu 24.04 LTS | Server operating system |
| Security Group | Controls inbound network access |
| Apache HTTP Server | Handles HTTP requests |
| Apache Virtual Host | Defines website-specific server configuration |
| Document Root | Stores the deployed website files |
| Deployment Script | Automates file deployment and Apache reload |

## Technology Stack

| Technology | Purpose |
|---|---|
| AWS EC2 | Cloud infrastructure |
| Ubuntu 24.04 LTS | Server operating system |
| Apache HTTP Server | Web server |
| Apache Virtual Hosts | Website configuration and document root management |
| HTML5 | Website structure |
| CSS3 | Website styling |
| Bash | Deployment automation |
| Git | Version control |
| GitHub | Source code hosting |

## AWS Infrastructure Configuration

### EC2 Instance

| Configuration | Value |
|---|---|
| Operating System | Ubuntu 24.04 LTS |
| AWS Region | Europe (Stockholm) |
| Storage | 8 GiB gp3 |
| Public IPv4 | Enabled |
| Web Server | Apache HTTP Server |

### Security Group Configuration

| Protocol | Port | Source | Purpose |
|---|---:|---|---|
| SSH | 22 | Administrator's IP | Remote server administration |
| HTTP | 80 | 0.0.0.0/0 | Public website access |
| HTTPS | 443 | 0.0.0.0/0 | Reserved for future HTTPS configuration |

SSH access is restricted to the administrator's IP address, while HTTP traffic is publicly accessible.

**HTTPS configuration:** Opening port 443 does not enable HTTPS by itself. A TLS certificate and Apache HTTPS Virtual Host configuration are required before encrypted website access is available.

## Implementation

### 1. Server Preparation

Updated the Ubuntu package index:

```bash
sudo apt update
```

### 2. Apache Installation

Installed Apache HTTP Server:

```bash
sudo apt install apache2 -y
```

Verified the service:

```bash
sudo systemctl status apache2
```

### 3. Apache Virtual Host Configuration

Configured a dedicated Virtual Host for the website.

| Setting | Configuration |
|---|---|
| Server Name | `cloud-deployment-demo.local` |
| Document Root | `/var/www/cloud-deployment-demo/public` |
| Web Server | Apache HTTP Server |
| Default Site | Disabled |

The Virtual Host provides a separate configuration for the project rather than relying on Apache's default website configuration.

The Apache configuration was validated using:

```bash
sudo apache2ctl configtest
```

Apache was reloaded after configuration:

```bash
sudo systemctl reload apache2
```

### 4. Website File Deployment

The deployment script automates the website file deployment process.

Run the script from the project directory:

```bash
./deploy.sh
```

The script:

- Creates `/var/www/cloud-deployment-demo/public` if it does not exist.
- Copies the website files from the project directory into the document root.
- Reloads Apache to apply the deployment.

The script requires appropriate `sudo` permissions and an installed, configured Apache service.

### 5. Local Website Validation

Tested Apache locally using:

```bash
curl http://localhost
```

The configured Virtual Host was also tested using:

```bash
curl -H "Host: cloud-deployment-demo.local" http://localhost
```

### 6. Public Website Verification

The deployed website was accessed through the EC2 instance's public IPv4 address using a web browser.

This verified public HTTP access through the AWS network configuration and Apache web server.

## Deployment Evidence

The following screenshots document the infrastructure configuration, web-server deployment, and website accessibility.

### AWS Infrastructure

**EC2 Instance Running**

![AWS EC2 instance running](docs/screenshots/ec2-running.png)

**Elastic IP Configuration**

![AWS Elastic IP configuration](docs/screenshots/elastic-ip.png)

### Apache Website Deployment

**Apache Website Deployment**

![Apache website deployment](docs/screenshots/website-apache2-live.png)

**Website Accessible Over HTTP**

![Website accessed over HTTP](docs/screenshots/website-live-apache-http.png)

### Ubuntu Deployment

**Ubuntu Website Deployment**

![Ubuntu website deployment](docs/screenshots/Website-ubuntu-deploy.png)

**Application Deployment**

![Website application deployment](docs/screenshots/app-ubuntu-deploy.png)

## Project Structure

```text
cloud-deployment-demo/
│
├── index.html
├── style.css
├── deploy.sh
├── README.md
│
└── docs/
    └── screenshots/
        ├── app-ubuntu-deploy.png
        ├── ec2-running.png
        ├── elastic-ip.png
        ├── website-apache2-live.png
        ├── website-live-apache-http.png
        ├── Website-ubuntu-deploy.png
        └── cloud-deployment-demo-architecture.drawio.png
```

## Validation Results

| Validation Area | Result |
|---|---|
| EC2 provisioning | Instance launched and running |
| Operating system | Ubuntu 24.04 LTS |
| Apache installation | Installed and running |
| Virtual Host | Dedicated configuration created |
| Document Root | Project-specific directory configured |
| Apache configuration | Validated with `apache2ctl configtest` |
| Website deployment | HTML and CSS files deployed |
| Local HTTP testing | Verified using `curl` |
| Public HTTP access | Website accessed through public IPv4 |
| Source control | Project version-controlled with Git and published on GitHub |

## Operational Considerations

- Restrict SSH access to trusted administrator IP addresses.
- Keep Ubuntu packages and Apache updated.
- Validate Apache configuration before reloading the service.
- Maintain appropriate ownership and permissions on website files.
- Use a TLS certificate and HTTPS Virtual Host for encrypted public access.
- Keep deployment scripts and server configuration under version control where appropriate.

## Future Enhancements

- Configure a custom domain.
- Enable HTTPS using a TLS certificate.
- Add automated deployment through GitHub Actions.
- Introduce deployment rollback procedures.
- Containerize the website using Docker.
- Integrate centralized monitoring and logging.

## Author

**Umar Arshad**

[GitHub Profile](https://github.com/umararshad0) · [Project Repository](https://github.com/umararshad0)
