#!/bin/bash
set -e

echo "=========================================="
echo "Starting Conduit"
echo "=========================================="

echo "Waiting for 30 sec..."
sleep 30

# Test connectivity: if traffic is routed through WARP, you should see a Cloudflare IP; otherwise, you should see your server’s IP.
echo "Testing connectivity..."
CONDUIT_IP=$(curl -4 -s --max-time 15 https://ifconfig.me || echo "Failed")
echo "Conduit exit IP: $CONDUIT_IP"
echo "=========================================="

# Start Conduit
echo "Starting Conduit service..."
cd /home/conduit

# Switch to conduit user and start
chown -R conduit:conduit /home/conduit/data 2>/dev/null || true
exec runuser -u conduit -- /usr/local/bin/conduit "$@"
