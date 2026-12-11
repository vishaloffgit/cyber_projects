#!/bin/bash

while true
do
    echo "================================"
    echo "       FILE ENCRYPTOR"
    echo "================================"
    echo "1. Encrypt File"
    echo "2. Decrypt File"
    echo "3. Exit"

    read -p "Enter your choice: " choice

    case $choice in

        1)
            read -p "Enter file name: " filename

            if [ -f "$filename" ]; then
                openssl enc -aes-256-cbc -salt -pbkdf2 -in "$filename" -out "$filename.enc"

                echo "File encrypted successfully!"
                echo "Output: $filename.enc"
            else
                echo "File not found!"
            fi
            ;;

        2)
            read -p "Enter encrypted file name: " filename

            if [ -f "$filename" ]; then
                output="${filename%.enc}"

                openssl enc -d -aes-256-cbc -pbkdf2 -in "$filename" -out "decrypted_$output"

                if [ $? -eq 0 ]; then
                    echo "File decrypted successfully!"
                    echo "Output: decrypted_$output"
                else
                    echo "Decryption failed!"
                    rm -f "decrypted_$output"
                fi
            else
                echo "Encrypted file not found!"
            fi
            ;;

        3)
            echo "Exiting..."
            exit
            ;;

        *)
            echo "Invalid choice!"
            ;;
    esac

    echo ""
done
