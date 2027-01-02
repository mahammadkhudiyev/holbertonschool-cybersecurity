#!/bin/bash

DIR="${1:-/var/log/app}"
GROUP="${2:-www-data}"

mkdir -p "$DIR"
chown root:"$GROUP" "$DIR"
chmod 2750 "$DIR"

cat << END_LR > /etc/logrotate.d/app
${DIR%/}/*.log {
    daily
    rotate 7
    compress
    missingok
    notifempty
    create 0640 root $GROUP
}
END_LR
