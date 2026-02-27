#!/bin/bash
echo "UOC Pscr 2025-2026-2 - PRA1 - Mental Health Analysis"
echo -e "\n=== BASIC SYSTEM INFORMATION ==="
echo -e "\n=== Ubuntu version:"
lsb_release -a 2>/dev/null | grep Description || echo "No disponible"
echo -e "\n=== Regional settings:"
locale | grep LANG=
echo -e "\n=== Bash version:"
echo $BASH_VERSION
echo -e "\n=== gawk software:"
awk -W version 2>/dev/null | head -1

echo -e "\n=== USER INFORMATION ==="
echo "Usuario: $(whoami)"
echo "Shell: $SHELL"

echo -e "\n=== DISC AND MEMORY INFORMATION ==="
free -h | head -2
df -h / | awk 'NR==2{print "Main disk: used "$3" de "$2" (free: "$4")"}'

echo -e "\n=== NETWORK INFORMATION ==="
echo "IP: $(hostname -I 2>/dev/null || echo 'Not available')"
echo "Hostname: $(hostname)"

echo -e "\n=== DATASET CHECK ==="
DATASET_PATH="/workdir/data/mental_health_survey_mod.csv"
if [ -f "$DATASET_PATH" ]; then
    echo "The dataset exists in $DATASET_PATH"
else
    echo "WARNING: The dataset was not found in $DATASET_PATH"
    echo "Make sure you have placed it in the folder /workdir/data/ when submitting Practical 1"
fi

