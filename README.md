# AWS Go Web Server via Terraform

## Overview
This project is an end-to-end Infrastructure as Code (IaC) deployment. It uses **Terraform** to automatically provision AWS cloud infrastructure and deploys a custom **Go** web server using an automated Linux boot script.

## Tech Stack
* **Cloud Provider:** AWS (Amazon Web Services)
* **Infrastructure as Code:** Terraform
* **Backend:** Go (Golang)
* **Automation:** Bash (cloud-init / EC2 user_data)

## Architecture
1. **AWS EC2 Instance:** Provisions a free-tier Linux virtual machine.
2. **Security Group:** Configures a cloud firewall to open Port 8080 for web traffic (and Port 22 for SSH debugging).
3. **Automated Provisioning:** Uses an EC2 `user_data` bash script to automatically update the OS, install Go, set environment variables, compile the application, and run the server in the background upon boot.

## Key Learnings & Debugging
During this build, I tackled several real-world Cloud Engineering challenges:
* **State Management:** Handled Terraform configuration drift and utilized the `-replace` flag to force infrastructure recreation for boot script updates.
* **Log Analysis:** SSH'd into the EC2 instance via the AWS Console and analyzed `/var/log/cloud-init-output.log` to debug a silent failure in the boot process.
* **Environment Variables:** Resolved a Golang build failure by manually injecting `HOME` and `GOCACHE` environment variables into the non-interactive root shell.
* **Networking:** Diagnosed timeout errors by distinguishing between AWS Security Group restrictions and local network port blocking.
