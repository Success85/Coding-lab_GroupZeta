#!/usr/bin/env bash


base_dir="hospital_data"
active_dir="$base_dir/active_logs"
reports_dir="$base_dir/reports"
report_file="$reports_dir/analysis_report.txt"

echo "Select log file to analyze:"
echo "1) Heart Rate (heart_rate.log)"
echo "2) Temperature (temperature.log)"
echo "3) Water Usage (water_usage.log)"
read -rp "Enter choice (1-3): " choice 

case "$choice" in
  1) logfile="$active_dir/heart_rate.log"; label="Heart Rate" ;;
  2) logfile="$active_dir/temperature.log"; label="Temperature" ;;
  3) logfile="$active_dir/water_usage.log"; label="Water Usage" ;;
  *) echo "Invalid choice. Exiting."; exit 2 ;;
esac

# Count occurrences of each device

analysis_time="$(date +"%Y-%m-%d %H:%M:%S")"
echo "Analysis: $label ($analysis_time)" >> "$report_file"
echo "Analyzing $logfile ..." >> "$report_file"

# Get device list and counts
awk '{print $2}' "$logfile" | sort | uniq -c | awk '{printf "%s: %s\n", $2, $1}' >> "$report_file"

# first and last timestamps per device
devices=$(awk '{print $2}' "$logfile" | sort | uniq)
for dev in $devices; do
  first=$(awk -v d="$dev" '$2==d {print $1; exit}' "$logfile")
  last=$(awk -v d="$dev" '$2==d {t=$1} END{if(t) print t}' "$logfile")
  echo "Device $dev - total: $(grep -c " $dev " "$logfile") - first: $first - last: $last" >> "$REPORT_FILE"
done

echo "" >> "$report_file"
echo "Report appended to $report_file"

