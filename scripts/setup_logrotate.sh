#!/bin/bash
# setup_logrotate.sh - Install logrotate configuration for Suricata
set -e

CONFIG_FILE="/etc/logrotate.d/suricata"

echo "Creating logrotate configuration at $CONFIG_FILE"

sudo tee $CONFIG_FILE > /dev/null << 'EOF'
/var/log/suricata/*.log /var/log/suricata/eve.json {
 daily
 rotate 7
 missingok
 compress
 delaycompress
 create 0640 suricata suricata
 notifempty
 postrotate
   /usr/bin/systemctl reload suricata > /dev/null 2>&1 || true
 endscript
}
EOF

echo "Testing logrotate configuration..."
sudo logrotate -d $CONFIG_FILE

echo "Applying logrotate immediately (optional)..."
sudo logrotate -vf $CONFIG_FILE

echo "Fixing permissions on /var/log/suricata..."
sudo chown -R suricata:suricata /var/log/suricata/
sudo chmod -R 640 /var/log/suricata/
sudo systemctl restart suricata

echo "Logrotate setup complete."