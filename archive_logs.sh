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
    local timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
    local location="$archive_path/${base_name}_${timestamp}.log"


    echo " Archiving $log_name..."
    if mv "$log_path" "$location"; then

        : > "$log_path"
        echo " Successfully archived to: $archive_folder/${base_name}_${timestamp}.log"
        echo "$(date +"%Y-%m-%d %H:%M:%S") | Archived $log_name -> ${base_name}_${timestamp}.log" >> "$location"
        return 0
    else
        echo "Archive directory issues!!!"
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
        1) archive_log "heart_rate.log" "heart_data_archive" "heart_rate" && break ;;
        2) archive_log "temperature.log" "temperature_data_archive" "temperature" && break ;;
        3) archive_log "water_usage.log" "water_usage_data_archive" "water_usage" && break ;;
        *) echo " Invalid option. Please select 1, 2, or 3." ;;
    esac
done
