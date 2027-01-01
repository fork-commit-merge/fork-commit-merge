#!/bin/bash

# Bash - Medium
# Monitor disk space and send an email alert if free space is low.
# Usage: ./disk_monitor.sh [threshold_percent] [email] [mount_point]
# Example: ./disk_monitor.sh 20 admin@example.com /

THRESHOLD="${1:-${THRESHOLD:-20}}"
EMAIL="${2:-${EMAIL:-admin@example.com}}"
MOUNT_POINT="${3:-/}"

disk_info=$(df -P "$MOUNT_POINT" | tail -n 1)
used_percent=$(echo "$disk_info" | awk '{print $5}' | tr -d '%')
available_percent=$((100 - used_percent))

echo "Disk space for $MOUNT_POINT: ${available_percent}% available (${used_percent}% used)."
echo "$disk_info"

if [ "$available_percent" -lt "$THRESHOLD" ]; then
    subject="Low disk space alert on $(hostname)"
    body="Warning: Available disk space on $MOUNT_POINT is ${available_percent}%, which is below the threshold of ${THRESHOLD}%.

Disk space details:
$(df -h "$MOUNT_POINT")"

    echo "Available space is below ${THRESHOLD}%. Sending email alert to $EMAIL..."
    if command -v mail >/dev/null 2>&1; then
        echo "$body" | mail -s "$subject" "$EMAIL"
        echo "Email alert sent to $EMAIL."
    else
        echo "The 'mail' command is not installed, so the email alert could not be sent."
        echo "$body"
    fi
else
    echo "Available space is above the threshold. No email alert needed."
fi
