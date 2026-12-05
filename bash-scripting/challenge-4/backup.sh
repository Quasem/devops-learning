#!/bin/bash


# backup.sh
# Purpose: Copy all .txt files from a source directory into a new
#          timestamped backup folder, then report how many were backed up.
# Usage:   ./backup.sh   (then type the source directory when prompted)
# Output:  Creates backup_YYYY-MM-DD_HH-MM in the current directory.
# Note:    Only .txt files directly inside the source are copied (not subfolders).
# Exit:    0 = at least one .txt file was backed up
#              (a failed copy of an individual file is reported on stderr
#               but does not change the exit code)
#          1 = no directory entered, path does not exist, path is not a
#              directory, backup folder could not be created, or no .txt
#              files were found (the empty backup folder is removed)

read -p "Enter the directory to backup: " source_dir
# Stop early on empty input: there is nothing to check, and a clear error is better than a misleading "does not exist"
if [ -z "$source_dir" ]; then
    echo "Error: No directory provided." >&2
    exit 1
fi

# Validate the source first: check it exists, then that it is a directory, so each
# failure gets an accurate message (e.g. /etc/passwd exists but is not a folder)
if [ ! -e "$source_dir" ]; then
    echo "Error: Directory '$source_dir' does not exist." >&2
    exit 1
fi

if [ ! -d "$source_dir" ]; then
    echo "Error: '$source_dir' is not a directory." >&2
    exit 1
fi

# Timestamp makes each backup name unique; hyphens, not colons, keep it safe on any system
backup_dir="backup_$(date +%Y-%m-%d_%H-%M)"

# Only report success if mkdir really worked. Plain mkdir (no -p) fails if the folder
# already exists, so a backup is never silently mixed into an older one
if mkdir "$backup_dir"; then
    echo "Backup created successfully: $backup_dir"
else
    echo "Error: Failed to create $backup_dir directory." >&2
    exit 1
fi

# Count only files that were copied successfully, so the final number is truthful
count=0

# Loop over the .txt files directly inside the source (subfolders are not included)
for file in "$source_dir"/*.txt; do
# With no matches, the shell passes the literal text "*.txt" - skip anything that isn't a real file
    [ -f "$file" ] || continue
    if cp "$file" "$backup_dir"/; then
        echo "Copied: $file"
        ((count++))
    else
        echo "Error: Failed to copy $file." >&2
fi
done

# Nothing was backed up: say so, remove the empty backup folder, and exit 1 so
# anything calling this script knows it did not succeed
if [ "$count" -eq 0 ]; then
    echo "No files to backup." >&2
    rmdir "$backup_dir"
    exit 1
fi

echo "Backup complete! Files backed up: $count"