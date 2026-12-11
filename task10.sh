#!/bin/bash

echo "=================================="
echo "        SIMPLE REMINDER"
echo "=================================="

read -p "What should I remind you? " message

read -p "After how many seconds? " seconds

echo ""
echo "Reminder set successfully!"
echo "Waiting for $seconds seconds..."

sleep "$seconds"

echo ""
echo "=================================="
echo "          REMINDER ALERT"
echo "=================================="
echo "Reminder: $message"
echo "=================================="
