#!/bin/bash
# install_suricata.sh - Automated Suricata IDS installation on Ubuntu 22.04
set -e

echo "=== Suricata Installation Script ==="

# Step 1: Create Suricata user if not exists
if ! grep -q suricata /etc/passwd; then
    echo "Creating suricata system user..."
    sudo useradd --system --no-create-home --shell /bin/false suricata
    sudo groupadd suricata 2>/dev/null || true
else
    echo "Suricata user already exists."
fi

# Step 2: Install Suricata
echo "Adding Suricata PPA and installing..."
sudo add-apt-repository ppa:oisf/suricata-stable -y
sudo apt-get update
sudo apt-get install suricata -y

# Step 3: Download initial rules
echo "Downloading Emerging Threats rules..."
cd /tmp/
curl -LO https://rules.emergingthreats.net/open/suricata-6.0.8/emerging.rules.tar.gz
sudo tar -xvzf emerging.rules.tar.gz
sudo mkdir -p /etc/suricata/rules
sudo mv rules/*.rules /etc/suricata/rules/
sudo chmod 644 /etc/suricata/rules/*.rules

# Step 4: Prompt for network interface and HOME_NET
read -p "Enter your network interface (e.g., eth0, ens33): " INTERFACE
read -p "Enter your server's IP address (HOME_NET): " HOME_IP

# Backup original config
sudo cp /etc/suricata/suricata.yaml /etc/suricata/suricata.yaml.bak

# Modify configuration
sudo sed -i "s/^HOME_NET:.*/HOME_NET: \"$HOME_IP\"/" /etc/suricata/suricata.yaml
sudo sed -i "s/^EXTERNAL_NET:.*/EXTERNAL_NET: \"any\"/" /etc/suricata/suricata.yaml
sudo sed -i "s|default-rule-path:.*|default-rule-path: /etc/suricata/rules|" /etc/suricata/suricata.yaml
sudo sed -i "/^rule-files:/,/^[^ ]/ s/- .*/- \"*.rules\"/" /etc/suricata/suricata.yaml
sudo sed -i "/af-packet:/,/^[^ ]/ s/interface: .*/interface: $INTERFACE/" /etc/suricata/suricata.yaml

# Step 5: Update rules
sudo suricata-update

# Step 6: Enable and start service
sudo systemctl enable suricata
sudo systemctl start suricata

echo "Installation complete. Check status with: sudo systemctl status suricata"