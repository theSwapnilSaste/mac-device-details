#!/bin/bash
OUTFILE="$HOME/Used_Mac_Report_$(date +%Y%m%d_%H%M%S).txt"

echo "===== BASIC INFO =====" >> "$OUTFILE"
system_profiler SPHardwareDataType SPSoftwareDataType | tee -a "$OUTFILE"

echo -e "\n===== STORAGE INFO =====" >> "$OUTFILE"
system_profiler SPStorageDataType | tee -a "$OUTFILE"

echo -e "\n===== POWER & BATTERY =====" >> "$OUTFILE"
system_profiler SPPowerDataType | tee -a "$OUTFILE"

echo -e "\n===== NETWORK =====" >> "$OUTFILE"
system_profiler SPNetworkDataType | tee -a "$OUTFILE"

echo -e "\n===== DISK UTIL =====" >> "$OUTFILE"
diskutil list | tee -a "$OUTFILE"

echo -e "\n===== WARRANTY & SERIAL =====" >> "$OUTFILE"
system_profiler SPHardwareDataType | grep -E "Serial Number|Model Name" | tee -a "$OUTFILE"

echo -e "\nReport saved at: $OUTFILE"
