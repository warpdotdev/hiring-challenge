# Finds the security code of the longest successful (Completed) Mars mission.
#
# Run:  awk -f solve.awk space_missions.log
#
# Columns:
#   $1 Date | $2 Mission ID | $3 Destination | $4 Status
#   $5 Crew Size | $6 Duration (days) | $7 Success Rate | $8 Security Code

BEGIN { FS = " *[|] *" }

# Skip comment lines.
/^#/ { next }

# For each completed Mars mission, remember it if it's the longest so far.
# ($6 + 0 makes awk compare numbers instead of text.)
$3 == "Mars" && $4 == "Completed" && $6 + 0 > longest {
    longest = $6 + 0
    date    = $1
    mission = $2
    code    = $8
}

# After reading the file: print the winner.
END {
    sub(/ +$/, "", code)    # the last column can have trailing spaces

    print "Mission ID:    " mission
    print "Date:          " date
    print "Duration:      " longest " days"
    print "Security code: " code
}
