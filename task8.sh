#!/bin/bash

echo "=================================="
echo "       WIFI PASSWORD VIEWER"
echo "=================================="

echo ""
echo "SAVED WIFI NETWORKS:"
echo "----------------------------------"

nmcli -t -f NAME,TYPE connection show | grep ':802-11-wireless$' | cut -d: -f1

echo ""
read -p "Enter WiFi name: " wifi

echo ""
echo "WIFI PASSWORD:"
echo "----------------------------------"

password=$(sudo nmcli -s -g 802-11-wireless-security.psk connection show "$wifi")

if [ -n "$password" ]; then
    echo "WiFi Name: $wifi"
    echo "Password: $password"
else
    echo "Password not found or network is open."
fi

echo "----------------------------------"
