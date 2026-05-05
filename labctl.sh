#. nano /usr/local/bin/labctl



#!/bin/bash

CONFIG_FILE="/etc/labctl.conf"

# Load config
if [ -f "$CONFIG_FILE" ]; then
  source "$CONFIG_FILE"
else
  echo "❌ Config file not found: $CONFIG_FILE"
  exit 1
fi

# Helper function
run_git() {
  REPO_PATH=$1
  ACTION=$2
  MESSAGE=$3

  if [ ! -d "$REPO_PATH" ]; then
    echo "❌ Repo not found: $REPO_PATH"
    exit 1
  fi

  cd "$REPO_PATH" || exit

  case "$ACTION" in
    push)
      git add .
      git commit -m "${MESSAGE:-auto commit}"
      git push origin main
      ;;
    pull)
      git pull origin main
      ;;
    status)
      git status
      ;;
    *)
      echo "Invalid git action"
      ;;
  esac
}

COMMAND=$1
REPO=$2
MESSAGE=$3

case "$COMMAND" in

  push)
    case "$REPO" in
      ansible) run_git "$ANSIBLE_REPO" push "$MESSAGE" ;;
      terraform) run_git "$TERRAFORM_REPO" push "$MESSAGE" ;;
      backup) run_git "$BACKUP_REPO" push "$MESSAGE" ;;
      devops-tools) run_git "$DEVOPS_TOOLS_REPO" push "$MESSAGE" ;;
      *) echo "Usage: labctl push {ansible|terraform|backup|devops-tools} [message]" ;;
    esac
    ;;

  pull)
    case "$REPO" in
      ansible) run_git "$ANSIBLE_REPO" pull ;;
      terraform) run_git "$TERRAFORM_REPO" pull ;;
      backup) run_git "$BACKUP_REPO" pull ;;
      devops-tools) run_git "$DEVOPS_TOOLS_REPO" pull ;;
      *) echo "Usage: labctl pull {ansible|terraform|backup|devops-tools}" ;;
    esac
    ;;

  status)
    case "$REPO" in
      ansible) run_git "$ANSIBLE_REPO" status ;;
      terraform) run_git "$TERRAFORM_REPO" status ;;
      backup) run_git "$BACKUP_REPO" status ;;
      devops-tools) run_git "$DEVOPS_TOOLS_REPO" status ;;
      *) echo "Usage: labctl status {ansible|terraform|backup|devops-tools}" ;;
    esac
    ;;

  deploy)
    case "$REPO" in
      ansible)
        cd "$ANSIBLE_REPO" || exit
        ansible-playbook playbook.yml
        ;;
      *)
        echo "Deploy supported only for ansible"
        ;;
    esac
    ;;

  *)
    echo "Usage:"
    echo "  labctl push {ansible|terraform|backup|devops-tools} [message]"
    echo "  labctl pull {ansible|terraform|backup|devops-tools}"
    echo "  labctl status {ansible|terraform|backup|devops-tools}"
    echo "  labctl deploy ansible"
    ;;
esac