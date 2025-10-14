#!/bin/bash
 echo "UOC Pscr  2025-2026-1"
 
 echo "=== BASIC INFORMATION ==="
 echo "Ubuntu version:"
 lsb_release -a
 echo "Regional settings:"
 locale
 echo "gawk software:"
 awk -W version 2>/dev/null | head -1
 echo "jq software:"
 jq --version
 echo "curl software:"
 curl --version | head -1

 echo -e "\n=== DISC AND MEMORY INFORMATION ==="
 free -h | head -2
 df -h / | awk 'NR==2{print "Disco principal: "$2" usado, "$4" libre"}'

 echo -e "\n=== NETWORK INFORMATION ==="
 echo "IP: $(hostname -I 2>/dev/null || echo 'No  disponible')"
 echo "Hostname: $(hostname)"

 echo -e "\n=== USER INFORMATION ==="
 echo "Usuario: $(whoami)"
 echo "Shell: $SHELL"
