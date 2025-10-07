#!/bin/bash

# === Intelligent Log Analysis Script ===
# Author: Your Name / Group X
# Description: Analyzes selected hospital log file and generates report

# Base directories
LOG_DIR="../hospital_data/active_logs"
REPORT_DIR="../hospital_data/reports"
REPORT_FILE="$REPORT_DIR/analysis_report.txt"

# Ensure reports directory exists
mkdir -p "$REPORT_DIR"

# Display menu
echo "Select log file to analyze:"
echo "1) Heart Rate (heart_rate.log)"
echo "2) Temperature (temperature.log)"
echo "3) Water Usage (water_usage.log)"
read -p "Enter choice (1-3): " choice

# Determine which log to analyze
case $choice in
  1)
    LOG_FILE="$LOG_DIR/heart_rate.log"
    LOG_NAME="Heart Rate"
    ;;
  2)
    LOG_FILE="$LOG_DIR/temperature.log"
    LOG_NAME="Temperature"
    ;;
  3)
    LOG_FILE="$LOG_DIR/water_usage.log"
    LOG_NAME="Water Usage"
    ;;
  *)
    echo "❌ Invalid selection. Please enter 1, 2, or 3."
    exit 1
    ;;
esac

# Check if file exists
if [ ! -f "$LOG_FILE" ]; then
  echo "❌ Log file not found: $LOG_FILE"
  exit 1
fi

echo "Analyzing $LOG_NAME data..."

# Count entries per device
echo "📊 Device Activity Summary" > temp_report.txt
awk -F, '{count[$2]++} END {for (device in count) print device, ":", count[device]}' "$LOG_FILE" | sort >> temp_report.txt

# (Bonus) Extract first and last timestamps
FIRST_TS=$(head -n 1 "$LOG_FILE" | awk -F, '{print $1}')
LAST_TS=$(tail -n 1 "$LOG_FILE" | awk -F, '{print $1}')

echo "" >> temp_report.txt
echo "🕒 First Entry: $FIRST_TS" >> temp_report.txt
echo "🕒 Last Entry: $LAST_TS" >> temp_report.txt
echo "--------------------------------------" >> temp_report.txt
date >> temp_report.txt
echo "" >> temp_report.txt

# Append to main report
cat temp_report.txt >> "$REPORT_FILE"
rm temp_report.txt

echo "✅ Analysis complete. Results saved to $REPORT_FILE"

