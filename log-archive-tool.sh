#!/bin/bash


archive_dir="$HOME/log_archive"
mkdir -p "$archive_dir"



timestamp=$(date +%Y%m%d_%H%M%S)


if [ -z "$1" ]; then
  echo "Please provide the log file path as an argument."
  exit 1
fi

if [ ! -d "$1" ]; then
  echo "$1 is not a directory"
  exit 1
fi


tar -czf "$archive_dir/log_archive_$timestamp.tar.gz" $1

echo "Log file archived successfully to $archive_dir/log_archive_$timestamp.tar.gz"
echo "$(date '+%Y-%m-%d %H:%M:%S') - Archived $1 to $archive_dir/log_archive_$timestamp.tar.gz" >> $archive_dir/archive_log.log