#!/bin/bash

while true
do
echo "===== AUTO VPN STARTER ====="
echo "1. Connect VPN"
echo "2. Disconnect VPN"
echo "3. Show My IP"
echo "4. Exit"

read -p "Enter your choice: " choice

case $choice in
    1)
        read -p "Enter VPN configuration file path (.ovpn): " file

        sudo openvpn --config "$file" --daemon

        echo "VPN connection started!"
        ;;
    2)
        sudo pkill openvpn
        echo "VPN disconnected!"
        ;;
    3)
        echo "Your Public IP Address:"
        curl -s https://api.ipify.org
        echo
        ;;
    4)
        echo "Exiting VPN Starter..."
        break
        ;;
    *)
        echo "Invalid choice! Try again."
        ;;
esac

done
