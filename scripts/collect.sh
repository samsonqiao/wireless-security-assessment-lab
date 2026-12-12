#!/bin/bash

echo "=================================="
echo " Wireless Security Assessment Lab Assessment "
echo "=================================="

echo "Assessment started: $(date)"

mkdir -p results

echo "[+] Collecting network interfaces..."
ip addr > results/interfaces.txt

echo "[+] Collecting routing information..."
ip route > results/routes.txt

echo "[+] Collecting listening services..."
ss -tulpn > results/services.txt

echo "[+] Collection complete."