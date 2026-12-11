#!/bin/bash

echo "===== WEBSITE CHECKER ====="

read -p "Enter website name: " website

result=$(curl -o /dev/null -s -w "%{http_code} %{time_total}" --max-time 10 "https://$website")

code=$(echo "$result" | awk '{print $1}')
time=$(echo "$result" | awk '{print $2}')

if [ "$code" -ge 200 ] && [ "$code" -lt 400 ] 2>/dev/null
then
echo "Website Status: ONLINE"
echo "Response Time: $time seconds"
else
echo "Website Status: OFFLINE"
echo "Website is not responding."
fi
