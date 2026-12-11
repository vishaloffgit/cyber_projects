#!/bin/bash

while true
do
    echo "===== USER MANAGER ====="
    echo "1. Create New User"
    echo "2. Delete User"
    echo "3. List All Users"
    echo "4. Exit"

    read -p "Enter your choice: " choice

    case $choice in
        1)
            read -p "Enter username: " username
            sudo useradd "$username"
            echo "User created successfully!"
            ;;
        2)
            read -p "Enter username to delete: " username
            sudo userdel "$username"
            echo "User deleted successfully!"
            ;;
        3)
            echo "===== ALL USERS ====="
            cut -d: -f1 /etc/passwd
            ;;
        4)
            echo "Exiting User Manager..."
            break
            ;;
        *)
            echo "Invalid choice! Try again."
            ;;
    esac
done
