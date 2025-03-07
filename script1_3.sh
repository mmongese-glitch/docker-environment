#!/bin/bash
echo "UOC Pscr  2024-2025-2"

echo "Ubuntu version:"
lsb_release -a

echo "Regional settings:"
locale

echo "gawk software: "
awk -W version 2> /dev/null | head -1

echo "jq software: "
jq --version

echo "xml software: "
xmlstarlet --version

echo "csvkit software: "
apt list --installed csvkit

echo "curl software: " 
curl --version | head -1
