#!/bin/bash
# ssh-log-analyzer v1.0 - Extraction et classement du Top 3 des IP suspectes (SSH)

find -type f -name "auth.log" -exec cat {} \; | grep "Failed" | grep -oE "[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+" | sort | uniq -c | sort -r | head -n 3 > top_attaquants.txt
