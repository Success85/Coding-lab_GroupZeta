#!/bin/bash
# ======================================================
# archive_logs.sh
# Interactive script to archive hospital monitoring logs
# ======================================================

# Base directories
BASE_DIR="../hospital_data"
ACTIVE_DIR="$BASE_DIR/active_logs"
ARCHIVE_DIR="$BASE_DIR/archived_logs"

# Timestamp format
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Display menu
echo "Select log to archive:"
echo "1) Heart Rate"
echo "2) Temperature"
echo "3) Water Usage"
read -p "Enter choice (1-3): " choice

# Function to handle archiving
archive_log() {
    local log_name=$1
    local archive_folder=$2

    local src_file="$ACTIVE_DIR/$log_name.log"
    local dst_file="$ARCHIVE_DIR/${archive_folder}/${log_name}_${TIMESTAMP}.log"

    # Check if source file exists
    if [ ! -f "$src_file" ]; then
        echo "❌ Error: $src_file not found!"
        exit 1
    fi

    # Check if archive folder exists
    if [ ! -d "$ARCHIVE_DIR/$archive_folder" ]; then
        echo "⚠️  Archive folder not found. Creating it..."
        mkdir -p "$ARCHIVE_DIR/$archive_folder" || {
            echo "❌ Failed to create archive directory!"
            exit 1
        }
    fi

    # Move and rename
    mv "$src_file" "$dst_file" || {
        echo "❌ Error moving file!"
        exit 1
    }

    # Create new empty log file for continued monitoring
    touch "$src_file"

    echo "✅ Successfully archived to $dst_file"
}

# Handle user input
case $choice in
    1)
        echo "Archiving heart_rate.log..."
        archive_log "heart_rate" "heart_data_archive"
        ;;
    2)
        echo "Archiving temperature.log..."
        archive_log "temperature" "temperature_data_archive"
        ;;
    3)
        echo "Archiving water_usage.log..."
        archive_log "water_usage" "water_usage_data_archive"
        ;;
    *)
        echo "❌ Invalid choice. Please run again and select 1–3."
        exit 1
        ;;
esac
