#!/bin/bash

while true
do
    clear

    echo "=================================="
    echo "         SYSTEM MONITOR"
    echo "=================================="

    echo ""
    echo "CPU USAGE:"
    top -bn1 | grep "Cpu(s)"

    echo ""
    echo "RAM USAGE:"
    free -h

    echo ""
    echo "DISK USAGE:"
    df -h /

    echo ""
    echo "TOP 5 PROCESSES USING MOST MEMORY:"
    ps aux --sort=-%mem | head -n 6

    echo ""
    echo "=================================="
    echo "Refreshing every 5 seconds..."
    echo "Press CTRL + C to stop"
    echo "=================================="

    sleep 5
done
