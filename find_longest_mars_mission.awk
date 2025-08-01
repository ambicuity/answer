#!/usr/bin/awk -f

# Skip comment lines, empty lines, and system lines
/^#/ { next }
/^$/ { next }
/^SYSTEM:/ { next }
/^CONFIG:/ { next }
/^CHECKSUM:/ { next }
/^CHECKPOINT:/ { next }
/^Internal review/ { next }

# Process mission data lines
{
    # Split by | and trim whitespace
    split($0, fields, "|")
    
    # Extract and trim fields
    date = fields[1]
    mission_id = fields[2]
    destination = fields[3]
    status = fields[4]
    crew_size = fields[5]
    duration = fields[6]
    success_rate = fields[7]
    security_code = fields[8]
    
    # Remove leading/trailing whitespace
    gsub(/^[ \t]+|[ \t]+$/, "", destination)
    gsub(/^[ \t]+|[ \t]+$/, "", status)
    gsub(/^[ \t]+|[ \t]+$/, "", duration)
    gsub(/^[ \t]+|[ \t]+$/, "", security_code)
    gsub(/^[ \t]+|[ \t]+$/, "", mission_id)
    
    # Check if this is a completed Mars mission
    if (destination == "Mars" && status == "Completed") {
        duration_num = int(duration)
        
        # Track the longest mission
        if (duration_num > max_duration) {
            max_duration = duration_num
            longest_mission_id = mission_id
            longest_security_code = security_code
            longest_date = date
        }
    }
}

END {
    if (max_duration > 0) {
        print "Longest successful Mars mission:"
        print "Mission ID: " longest_mission_id
        print "Duration: " max_duration " days"
        print "Security Code: " longest_security_code
        print "Date: " longest_date
        print ""
        print "Answer: " longest_security_code
    } else {
        print "No completed Mars missions found"
    }
}