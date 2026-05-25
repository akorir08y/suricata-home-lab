# Keep Your Logs Tidy (Log Rotation)

When Suricata runs 24/7, its logs can grow very large and fill your disk. Logrotate acts like a janitor: it compresses old logs, deletes the oldest ones, and keeps your system clean.

## Step 1: Hire the Janitor (Create the Logrotate Rule)

Create a new configuration file:

```
sudo nano /etc/logrotate.d/suricata
```

Copy and paste the following rules:

```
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
```

In simple English:
| Command| Function |
| -------- | ------- |
| daily | clean up every day. |
| rotate 7 | keep the last 7 days of logs. |
| compress | zip old logs to save space. |
| create 0640 suricata suricata | create a new log file that only the Suricata user can write to. |
| postrotate | gently reload Suricata so it starts using the new, clean log file. |

Save the file and exit (Ctrl+X, then Y, then Enter).

## Step 2: Test the Janitor’s Work (Dry Run)

Before we let the janitor loose, do a practice run:

```
sudo logrotate -d /etc/logrotate.d/suricata
```

The -d flag means “debug” – it shows what would happen without actually doing anything. Read the output to ensure there are no serious errors.

If it looks good, force an immediate rotation to see it in action:

```
sudo logrotate -vf /etc/logrotate.d/suricata
```

Now check your log directory:

```
ls -lh /var/log/suricata/
```

You should see your current log files (like suricata.log) and new, compressed old logs (like suricata.log.1.gz). Congratulations, it worked!

## Step 3: Set Proper Permissions (If You See Permission Errors)

If you run into “Permission denied” errors, lock down the permissions:


# Ensure the Suricata user owns the log files
```
sudo chown -R suricata:suricata /var/log/suricata/
sudo chmod -R 640 /var/log/suricata/
sudo systemctl restart suricata
```