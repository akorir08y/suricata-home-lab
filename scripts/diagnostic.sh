#!/bin/bash
# diagnostic.sh - Collect troubleshooting information

echo "=== Suricata Troubleshooting Report ==="
echo "Service status:"
sudo systemctl is-active suricata
echo "Config test:"
sudo suricata -T -c /etc/suricata/suricata.yaml 2>&1 | head -5
echo "Interface:"
ip -br addr show
echo "Rules loaded:"
sudo suricatasc -c ruleset-stats | head -3 || echo "suricatasc not available"
echo "Recent alerts:"
sudo tail -n 5 /var/log/suricata/fast.log
echo "Disk usage:"
df -h /var/log/suricata
echo "========================================"