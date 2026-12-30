#!/bin/bash
mkdir -p "$1"
chown root:"$2" "$1"
chmod 2750 "$1"

cat > /etc/logrotate.d/app <<'ROTATE'
/var/log/app/*.log {
    daily
    rotate 7
    missingok
    notifempty
    create 0640 root www-data
}
ROTATE

chown root:root /etc/logrotate.d/app
chmod 644 /etc/logrotate.d/app
