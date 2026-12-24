#!/usr/bin/env bash
set -euo pipefail

ENGAGEMENT_NAME="${1:?Usage: ./init-engagement.sh <engagement-name>}"
BASE_DIR="$HOME/engagements/$ENGAGEMENT_NAME"

# 1. Create isolated workspace
mkdir -p "$BASE_DIR"/{scans,web,exploits,loot,evidence,notes}

# 2. Rotate SSH host keys & machine-id so the clone has a unique network identity
sudo rm -f /etc/ssh/ssh_host_*
sudo dpkg-reconfigure -f noninteractive openssh-server
sudo truncate -s 0 /etc/machine-id
sudo systemd-machine-id-setup

# 3. Enable automatic terminal command logging for audit trails & reporting
cat << 'EOF' >> "$HOME/.bashrc"
export PROMPT_COMMAND='history -a'
EOF

echo "[+] Workspace initialized at $BASE_DIR"
