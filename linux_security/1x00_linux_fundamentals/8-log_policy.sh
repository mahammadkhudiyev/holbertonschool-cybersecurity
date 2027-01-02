#!/bin/bash

mkdir -p "$1"
chown root:$2 "$1"
chmod 2750 "$1"

cat << END_LR > /etc/logrotate.d/app
${1%/}/*.log {
    daily
    rotate 7
    compress
    missingok
    notifempty
    create 0640 root $2
}
END_LR
