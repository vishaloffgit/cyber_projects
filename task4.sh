#!/bin/bash

echo "===== DISK CLEANER ====="

echo "Searching files bigger than 100MB..."

find "$HOME" -type f -size +100M

echo ""
read -p "Do you want to delete these files? (yes/no): " choice

if [ "$choice" = "yes" ]
then
find "$HOME" -type f -size +100M -print -delete
echo "Files deleted successfully!"
else
echo "Deletion cancelled."
fi
