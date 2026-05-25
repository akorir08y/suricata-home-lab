# 🛡️ Suricata Intrusion Detection System (IDS) on Ubuntu 22.04

[![Suricata](https://img.shields.io/badge/Suricata-6.0.8-blue)](https://suricata.io/)
[![Ubuntu](https://img.shields.io/badge/Ubuntu-22.04-orange)](https://ubuntu.com/)
[![Open Source](https://img.shields.io/badge/Open%20Source-GPLv2-green)](LICENSE)
[![Security](https://img.shields.io/badge/Security-IDS%2FIPS-red)](https://suricata.io/)

> Enterprise-grade network security for your server – free, open-source, and easy to set up.

This repository contains a complete guide to install, configure, and maintain Suricata on Ubuntu 22.04. Suricata acts as a smart security watchdog that monitors all network traffic, detects suspicious behavior, and blocks malicious activity automatically.

---

## 📖 What is Suricata? (In Simple Terms)

Think of Suricata as a smart security dog for your server’s network traffic. It:

- Watches all incoming and outgoing network activity  
- Detects suspicious behavior and potential attacks  
- Alerts you when something looks wrong  
- Blocks malicious traffic automatically (when configured inline)

Best of all, it’s free, open-source, and surprisingly easy to set up.

---

## 🧰 Before You Begin

- A server running Ubuntu 22.04 (this guide is specific to that version)  
- Basic comfort with typing commands – I’ll give you exact commands to copy  
- About 30 minutes of time

---

##  Step-by-Step Installation Guide

### Step 1: Install Suricata

Open your terminal and run:

```
# Add the stable Suricata PPA
sudo add-apt-repository ppa:oisf/suricata-stable -y

# Update package list
sudo apt-get update

# Install Suricata
sudo apt-get install suricata -y
```

### Step 2: How to Use These Files

Clone your repository to a local machine or directly on a server.

Make scripts executable:
```
chmod +x scripts/*.sh
```

Run the automated installer (if you want a hands‑off setup):
```
sudo ./scripts/install_suricata.sh
```

Set up log rotation:
``` 
sudo ./scripts/setup_logrotate.sh
```

Test your installation:
```
./scripts/test_alert.sh
```
    
Check health anytime:
```
./scripts/health_check.sh
```

For troubleshooting, run the diagnostic script:
```
./scripts/diagnostic.sh
```

All scripts are idempotent (safe to run multiple times) and include error handling.