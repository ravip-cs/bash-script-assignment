#!/bin/bash

# q2_file_manager.sh
# Simple file and directory manager with menu

while true
do
    echo "========== FILE MANAGER =========="
    echo "1. Create File"
    echo "2. Delete File"
    echo "3. Create Directory"
    echo "4. Delete Directory"
    echo "5. List Files"
    echo "6. Exit"
    echo "=================================="
    read -p "Enter choice: " choice

    case $choice in
        1)
            read -p "Enter file name: " filename
            touch "$filename"
            echo "File created."
            ;;
        2)
            read -p "Enter file name: " filename
            if [ -f "$filename" ]; then
                rm "$filename"
                echo "File deleted."
            else
                echo "File not found."
            fi
            ;;
        3)
            read -p "Enter directory name: " dirname
            mkdir -p "$dirname"
            echo "Directory created."
            ;;
        4)
            read -p "Enter directory name: " dirname
            if [ -d "$dirname" ]; then
                rm -r "$dirname"
                echo "Directory deleted."
            else
                echo "Directory not found."
            fi
            ;;
        5)
            ls -l
            ;;
        6)
            echo "Exiting..."
            break
            ;;
        *)
            echo "Invalid option."
            ;;
    esac
done
