#!/bin/bash
set -e

echo "=========================================="
echo "Starting WARP Container"
echo "=========================================="

# Start WARP service
echo "Starting WARP service..."
warp-svc &
WARP_PID=$!

# Wait for WARP daemon to be accessible
echo "Waiting for WARP daemon to be ready..."
MAX_DAEMON_RETRIES=30
DAEMON_RETRY_COUNT=0
while [ $DAEMON_RETRY_COUNT -lt $MAX_DAEMON_RETRIES ]; do
    if warp-cli --accept-tos status &> /dev/null; then
        echo "WARP daemon is ready!"
        break
    fi
    echo "Waiting for daemon... (attempt $((DAEMON_RETRY_COUNT+1))/$MAX_DAEMON_RETRIES)"
    sleep 2
    DAEMON_RETRY_COUNT=$((DAEMON_RETRY_COUNT+1))
done

if [ $DAEMON_RETRY_COUNT -eq $MAX_DAEMON_RETRIES ]; then
    echo "ERROR: WARP daemon not responding after $MAX_DAEMON_RETRIES attempts"
    exit 1
fi

# Register and connect WARP
echo "Registering WARP..."
warp-cli --accept-tos registration new || echo "Registration skipped (may already be registered)"

echo "Connecting to WARP..."
warp-cli --accept-tos connect || echo "Warning: Connect command failed, will retry..."

# Wait for connection with retries
MAX_RETRIES=30
RETRY_COUNT=0
while [ $RETRY_COUNT -lt $MAX_RETRIES ]; do
    STATUS=$(warp-cli --accept-tos status 2>&1 || echo "Error")
    if echo "$STATUS" | grep -q "Connected"; then
        echo "WARP connected successfully!"
        break
    fi
    echo "Waiting for WARP connection... (attempt $((RETRY_COUNT+1))/$MAX_RETRIES)"
    sleep 2
    RETRY_COUNT=$((RETRY_COUNT+1))
done

if [ $RETRY_COUNT -eq $MAX_RETRIES ]; then
    echo "ERROR: Failed to connect to WARP after $MAX_RETRIES attempts"
    exit 1
fi

# Show WARP status
echo "=========================================="
echo "WARP Status:"
warp-cli --accept-tos status
echo "=========================================="

# Test WARP connection
echo "Testing WARP connection..."
WARP_IP=$(curl -4 -s --max-time 10 https://ifconfig.me || echo "Failed")
echo "WARP exit IP: $WARP_IP"
echo "=========================================="

echo "WARP is ready!"
echo "All traffic will be routed through WARP (Cloudflare)"
echo "=========================================="

# Keep container running and monitor WARP process
wait $WARP_PID
