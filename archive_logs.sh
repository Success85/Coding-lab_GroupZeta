#!/usr/bin/env bash

baseDir="hospital_data"
activeDir="$baseDir/active_logs"
archiveDir="$baseDir/archived_logs"
reportsDir="$baseDir/reports"

archive_log() {
    local log_name="$1"
    local archive_folder="$2"
    local base_name="$3"

    local log_path="$activeDir/$log_name"
    local archive_path="$archiveDir/$archive_folder"

    if [ ! -f "$log_path" ]; then
        echo " Error: Log file '$log_name' not found in $activeDir."
        return 1
    fi

    mkdir -p "$archive_path"
    local timestamp
    timestamp=$(date +"%Y-%m-%d_%H-%M-%S")

    echo " Archiving $log_name..."

    # === Move-based archival (default) ===
    if mv "$log_path" "$archive_path/${base_name}_${timestamp}.log"; then
        
        : > "$log_path"
        echo " Successfully archived to: $archive_path/${base_name}_${timestamp}.log"
        echo "$(date +"%Y-%m-%d %H:%M:%S") | Archived $log_name -> ${base_name}_${timestamp}.log" >> "$reportsDir/archive_history.txt"
        return 0
    else
        echo " Failed to move $log_name to archive. Aborting."
        return 2
    fi
}

while true; do
    cat <<'MENU'

Select log to archive:
1) Heart Rate
2) Temperature
3) Water Usage

MENU
    read -r -p "Enter choice (1-3): " choice
    case "$choice" in
        1) archive_log "heart_rate.log" "heart_rate_archive" "heart_rate" && break ;;
        2) archive_log "temperature.log" "temperature_archive" "temperature" && break ;;
        3) archive_log "water_usage.log" "water_usage_archive" "water_usage" && break ;;
        *) echo " Invalid option. Please select 1, 2, or 3." ;;
    esac
done
