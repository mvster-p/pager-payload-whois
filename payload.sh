#!/bin/bash
# Title: WHOIS Lookup
# Description: Prompt for IP or domain and perform a WHOIS lookup.
# Output is shown on the Pineapple log.

LOG "WHOIS Lookup starting..."

resp=$(IP_PICKER "Enter IP or domain" "8.8.8.8")
case $? in
    $DUCKYSCRIPT_CANCELLED)
        LOG "User cancelled"
        exit 1
        ;;
    $DUCKYSCRIPT_REJECTED)
        LOG "Dialog rejected"
        exit 1
        ;;
    $DUCKYSCRIPT_ERROR)
        LOG "An error occurred"
        exit 1
        ;;
esac

LOG "Running WHOIS for: $resp"

output=$(whois "$resp" 2>&1)

if [ -z "$output" ]; then
    LOG "No WHOIS info found for $resp"
else
    while IFS= read -r line; do
        LOG "$line"
    done <<< "$output"
fi

LOG "WHOIS Lookup completed."
