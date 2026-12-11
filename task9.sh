#!/bin/bash

echo "=================================="
echo "       SIMPLE FILE DOWNLOADER"
echo "=================================="

read -p "Enter file URL: " url

if [ -z "$url" ]; then
    echo "Error: URL cannot be empty!"
    exit 1
fi

echo ""
echo "Downloading file..."

wget -c "$url"

if [ $? -eq 0 ]; then
    echo ""
    echo "File downloaded successfully!"
else
    echo ""
    echo "Download failed!"
fi

echo "=================================="
