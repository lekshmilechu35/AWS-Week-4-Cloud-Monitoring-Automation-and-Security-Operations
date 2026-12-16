
#!/bin/bash

echo "===== SYSTEM HEALTH CHECK ====="
echo "Date: $(date)"
echo ""

echo "1. Hostname:"
hostname
echo ""

echo "2. Uptime:"
uptime
echo ""

echo "3. Disk Usage:"
df -h /
echo ""

echo "4. Memory Usage:"
free -h
echo ""

echo "5. CPU Information:"
nproc
echo ""

echo "===== HEALTH CHECK COMPLETED ====="
