# 🧠 labctl — DevOps Git Control CLI

A lightweight Bash CLI tool to manage multiple Git repositories (Ansible, Terraform, backups, and DevOps tools) from a single command interface.

It simplifies common Git workflows like push, pull, status, and deployment automation.

---

## ⚡ Features

- 📦 Manage multiple repositories from one command
- 🚀 Push / Pull / Status shortcuts
- 🤖 Automated Ansible deployment support
- 🔧 Centralized repo configuration via `/etc/labctl.conf`
- 🧠 Simple CLI syntax (no need to cd into repos)
- ⚙️ Supports multiple DevOps projects:
  - Ansible
  - Terraform
  - Backup repo
  - DevOps tools repo

---

## 📁 Configuration

Create config file:

sudo nano /etc/labctl.conf

Example:

ANSIBLE_REPO="/root/ansible"
TERRAFORM_REPO="/root/terraform"
BACKUP_REPO="/root/backup"
DEVOPS_TOOLS_REPO="/root/devops-tools"

---

## 🚀 Installation

Copy script to system path:

sudo nano /usr/local/bin/labctl

Make it executable:

sudo chmod +x /usr/local/bin/labctl

---

## 🧭 Usage

### 📤 Push changes

labctl push ansible "update playbook"
labctl push terraform "infra changes"
labctl push backup "daily backup update"
labctl push devops-tools "CLI improvements"

---

### 📥 Pull latest changes

labctl pull ansible
labctl pull terraform
labctl pull backup
labctl pull devops-tools

---

### 📊 Check repo status

labctl status ansible
labctl status terraform

---

### 🚀 Deploy (Ansible only)

labctl deploy ansible

Runs:

ansible-playbook playbook.yml

---

## 🧠 How It Works

- Reads repo paths from `/etc/labctl.conf`
- Executes Git commands inside selected repo
- Wraps common workflows into simple CLI commands
- Reduces repetitive navigation + Git commands

---

## 📌 Example Workflow

labctl status ansible
labctl push ansible "fix nginx config"
labctl pull terraform
labctl deploy ansible

---

## ⚠️ Requirements

- Git installed
- Bash shell
- Valid Git repositories initialized
- SSH or HTTPS Git access configured

---

## 😎 Author

Mansy DevOps Tools  
Infrastructure automation & Git workflow simplification

---

## 🛡️ Disclaimer

This tool automates Git operations.  
Always review changes before pushing to production repositories.