#!/bin/bash

# Space Mission Log Analysis - Find Longest Successful Mars Mission
# This script analyzes the space_missions.log file to find the security code
# of the longest successful Mars mission.

echo "Analyzing space mission data..."
echo "================================"

# One-liner awk command to find the longest successful Mars mission
SECURITY_CODE=$(awk '
    # Skip comment lines and system information
    !/^#/ && !/^$/ && !/^SYSTEM:/ && !/^CONFIG:/ && !/^CHECKSUM:/ && !/^CHECKPOINT:/ && !/^Internal review/ {
        # Split line by pipe delimiter
        split($0, fields, "|")
        
        # Trim whitespace from key fields
        gsub(/^[ \t]+|[ \t]+$/, "", fields[3])  # destination
        gsub(/^[ \t]+|[ \t]+$/, "", fields[4])  # status
        gsub(/^[ \t]+|[ \t]+$/, "", fields[6])  # duration
        gsub(/^[ \t]+|[ \t]+$/, "", fields[8])  # security code
        
        # Check for Mars missions with Completed status
        if (fields[3] == "Mars" && fields[4] == "Completed") {
            duration_num = int(fields[6])
            if (duration_num > max_duration) {
                max_duration = duration_num
                longest_security_code = fields[8]
                longest_mission = fields[2]
                longest_date = fields[1]
            }
        }
    }
    END {
        print "Mission ID: " longest_mission
        print "Date: " longest_date  
        print "Duration: " max_duration " days"
        print "Security Code: " longest_security_code
        print ""
        print "ANSWER: " longest_security_code
    }
' space_missions.log)

echo "$SECURITY_CODE"