#!/bin/bash

#Challenge 3: File Checker with Permissions

#Create a script that checks if a file exists and displays its permissions.
# permission-checker.sh
# Purpose: Check if a file exists and display its permissions.
# Usage:   ./permission-checker.sh   (then type a filename when prompted)
# Checks:  Read, write, and execute permissions for the file of the user running the script.
# Exit:    0 = File exists and displays permissions   1 = File does not exist or no filename provided


read -p "Enter the filename to check: " filename
# Stop early on empty input: there is nothing to check, and a clear error is better than a misleading "does not exist"
if [ -z "$filename" ]; then
    echo "Error: No filename provided." >&2
    exit 1
fi

if [ -e "$filename" ]; then
    echo "File '$filename' exists."

    if [ -r "$filename" ]; then
        echo "File '$filename' is readable."
    else
        echo "File '$filename' is not readable."
    fi

    if [ -w "$filename" ]; then
        echo "File '$filename' is writable."
    else
        echo "File '$filename' is not writable."
    fi

    if [ -x "$filename" ]; then
        echo "File '$filename' is executable."
    else
        echo "File '$filename' is not executable."
    fi
else
    echo "File '$filename' does not exist." >&2
    exit 1
fi