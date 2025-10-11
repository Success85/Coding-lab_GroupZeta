# Start monitoring devices (run in separate terminals)
python3 heart_monitor.py start
python3 temp_sensor.py start
python3 water_meter.py start

# Verify data collection
tail -f ../hospital_data/active_logs/heart_rate.log
