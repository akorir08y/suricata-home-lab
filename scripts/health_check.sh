#!/bin/bash
# health_check.sh - Quick Suricata health status

echo "=== Suricata Health Check ==="

# Service status
if systemctl is-active --quiet suricata; then
    echo "✅ Suricata service: active"
else
    echo "❌ Suricata service: NOT running"
fi

# Configuration test
echo -n "Configuration check: "
if sudo suricata -T -c /etc/suricata/suricata.yaml > /dev/null 2>&1; then
    echo "✅ valid"
else
    echo "❌ invalid (run 'sudo suricata -T -c /etc/suricata/suricata.yaml' for details)"
fi

# Rules loaded
echo -n "Rules loaded: "
RULE_COUNT=$(sudo suricatasc -c ruleset-stats 2>/dev/null | grep -o '"rules_loaded":[0-9]*' | cut -d: -f2)
if [ -n "$RULE_COUNT" ]; then
    echo "$RULE_COUNT"
else
    echo "Unable to fetch (suricatasc not responding?)"
fi

# Recent alerts (last 5)
echo -e "\nRecent alerts (last 5 lines of fast.log):"
sudo tail -n 5 /var/log/suricata/fast.log 2>/dev/null || echo "No alerts or log file not found."

# Disk usage for /var/log/suricata
echo -e "\nLog directory disk usage:"
df -h /var/log/suricata 2>/dev/null | tail -1

echo "=== End of Health Check ==="