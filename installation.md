# Download Security Rules
Suricata needs “rules” to know what to look for – like a security guard having a list of suspicious behaviors.

##  Download the Emerging Threats ruleset
```
cd /tmp/ && curl -LO https://rules.emergingthreats.net/open/suricata-6.0.8/emerging.rules.tar.gz
```

##  Extract and move rules to the proper directory
```
sudo tar -xvzf emerging.rules.tar.gz
sudo mkdir -p /etc/suricata/rules
sudo mv rules/*.rules /etc/suricata/rules/
```

##  Set correct permissions
```
sudo chmod 777 /etc/suricata/rules/*.rules
```

# Configure Suricata for Your Server

First, find your network interface name:

```
ip -br addr show
```

You’ll see something like:

```
enp0s3    UP    192.168.1.100/24
```

Now edit the Suricata configuration file:

```
sudo nano /etc/suricata/suricata.yaml
```

Look for these lines and update them:

```
HOME_NET: "192.168.1.100"        # Replace with your server’s IP
EXTERNAL_NET: "any"
default-rule-path: /etc/suricata/rules
rule-files:
  - "*.rules"                    # Include all rule files
af-packet:
  - interface: enp0s3            # Replace with your interface name
```

Save and exit (Ctrl+X, then Y, then Enter).

# Update to the Latest Security Rules
```
sudo suricata-update
```
This downloads the newest threat definitions – like updating your antivirus.

# Start Your Security System
```
sudo systemctl enable suricata
sudo systemctl start suricata
sudo systemctl status suricata
```

You should see a green “active (running)” message. Congratulations! Your security system is now active.