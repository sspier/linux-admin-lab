#!/bin/bash
# cleanup.sh - move old log files to archive

LOG_DIR="/lab/basic-commands/logs"
ARCHIVE_DIR="/lab/basic-commands/archive"

mkdir -p "$LOG_DIR" "$ARCHIVE_DIR"

# Find j.log files older tham  days and move them
find "$LOG_DIR" -type f -name "*.log" -mtime +7 -exec mv {} "$ARCHIVE_DIR" \;

echo "CLeanup complete. Old logs moved to archive."
