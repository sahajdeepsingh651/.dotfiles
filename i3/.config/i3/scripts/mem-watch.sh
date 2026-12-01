#!/usr/bin/env bash
# Notify when available RAM drops below THRESHOLD_MB; re-arms once it recovers past THRESHOLD_MB + HYST_MB.
THRESHOLD_MB=1500
HYST_MB=300
INTERVAL=10

armed=1
while sleep "$INTERVAL"; do
    avail=$(awk '/^MemAvailable:/ {print int($2/1024)}' /proc/meminfo)
    if (( armed && avail < THRESHOLD_MB )); then
        notify-send -u critical -t 0 -h string:x-dunst-stack-tag:mem-low \
            "Low memory" "Only ${avail} MB RAM available"
        armed=0
    elif (( ! armed && avail > THRESHOLD_MB + HYST_MB )); then
        armed=1
    fi
done
