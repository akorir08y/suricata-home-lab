#!/bin/bash
# test_alert.sh - Generate a test alert to verify Suricata is working

echo "Triggering test alert via curl http://testmynids.org/uid/index.html"
curl -s http://testmynids.org/uid/index.html > /dev/null

echo "Waiting 2 seconds for log to be written..."
sleep 2

echo "Last 3 alerts from fast.log:"
sudo tail -n 3 /var/log/suricata/fast.log

echo "You can also monitor eve.json with: sudo tail -f /var/log/suricata/eve.json | jq 'select(.event_type==\"alert\")'"