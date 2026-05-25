# Troubleshooting Log Rotation

“Logs aren’t rotating!” – Logrotate is run by a daily schedule. Make sure the cron service is active:
```
sudo systemctl status cron
```

Also check that your configuration file has no typos.

“Permission Denied errors!” – Run the chown and chmod commands above, then restart Suricata.

## Test 1: Check the Security Feed

```
sudo tail -f /var/log/suricata/fast.log
```

Leave this running and open a new terminal window for the next test.

## Test 2: Trigger a Fake “Attack”

```
curl http://testmynids.org/uid/index.html
```

You should see an alert in the first terminal.

## Test 3: Install a Better Log Viewer
```
sudo apt install jq -y
sudo tail -f /var/log/suricata/eve.json | jq 'select(.event_type=="alert")'
```

This gives you a cleaner, more detailed view of security events.

## What Suricata Protects You Against

| Threat Type  |	What It Is	| How Suricata Helps |
| ------- | ------- | ------- |
| SQL Injection |	Hackers trying to access your database |	Blocks suspicious database commands |
| Brute Force Attacks  |	Automated password guessing	| Detects multiple failed login attempts |
| Malware Scanners |	Bots looking for vulnerable files |	Identifies known scanner signatures |
| DDoS Attacks |	Overwhelming your server with traffic |	Detects unusual traffic patterns |
| Web Exploits |	Attacks targeting your website | Monitors for suspicious web requests |

# Maintenance Made Simple
Daily Automation (Cron Job)

Set up automatic rule updates every day at 2 AM:

```
sudo crontab -e
```
Add this line:

```
0 2 * * * /usr/bin/suricata-update && systemctl reload suricata
```
Quick Health Checks

### Is Suricata running?
```
sudo systemctl status suricata
```

### View recent alerts
```
sudo tail -n 20 /var/log/suricata/fast.log
```

### Check performance statistics
```
sudo tail -f /var/log/suricata/stats.log
```

# Troubleshooting Common Issues

For a comprehensive troubleshooting guide, see troubleshooting.md in this repository.

“Suricata won’t start!”

Check your configuration
```
sudo suricata -T -c /etc/suricata/suricata.yaml
```

Make sure you used the correct network interface name (ip -br addr show)

“I’m not seeing any alerts!”

Wait for real traffic or generate some by visiting your website

Check if rules are loaded:
```
sudo suricatasc -c ruleset-stats
```

“It’s using too much memory!”

Reduce resources in /etc/suricata/suricata.yaml:

```
max-pending-packets: 1024
```