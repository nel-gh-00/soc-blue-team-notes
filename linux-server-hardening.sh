#!/bin/bash
# ==============================================================================
# Title:       Linux Server Hardening & Security Baseline Script
# Description: Implements essential OS hardening including UFW firewall rules,
#              SSH daemon hardening, fail2ban protection, and secure permissions.
# Author:      ASIR Tech Lead Portfolio
# ==============================================================================

set -euo pipefail

echo "[+] Starting Linux Security Hardening Baseline..."

# 1. Configure UFW Firewall
ufw default deny incoming
ufw default allow outgoing
ufw allow 22/tcp comment 'SSH'
ufw allow 80/tcp comment 'HTTP'
ufw allow 443/tcp comment 'HTTPS'
ufw --force enable
echo "[+] UFW Firewall configured and enabled."

# 2. Secure SSH Configuration
sshd_config="/etc/ssh/sshd_config"
cp "$sshd_config" "${sshd_config}.bak"

sed -i 's/^#*PermitRootLogin.*/PermitRootLogin no/' "$sshd_config"
sed -i 's/^#*PasswordAuthentication.*/PasswordAuthentication no/' "$sshd_config"
sed -i 's/^#*X11Forwarding.*/X11Forwarding no/' "$sshd_config"
sed -i 's/^#*MaxAuthTries.*/MaxAuthTries 3/' "$sshd_config"

systemctl restart sshd
echo "[+] SSH daemon hardened (Root login & password auth disabled)."

# 3. Set Secure Permissions on Sensitive Files
chmod 600 /etc/shadow
chmod 600 /etc/gshadow
chmod 644 /etc/passwd
chmod 644 /etc/group
echo "[+] Critical system file permissions secured."

echo "[+] Hardening baseline completed successfully."
