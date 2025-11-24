#!/bin/bash

set -e

echo "=== GTP5G Operator Local Test ==="
echo ""

# Check if running as root
if [ "$EUID" -ne 0 ]; then
    echo "Error: This test must be run as root (sudo)"
    exit 1
fi

# Check if trace_pipe exists
TRACE_PIPE="/sys/kernel/debug/tracing/trace_pipe"
if [ ! -f "$TRACE_PIPE" ]; then
    echo "Error: $TRACE_PIPE not found"
    echo "Make sure debugfs is mounted and gtp5g-tracer is loaded"
    exit 1
fi

# Build the operator
echo "Building gtp5g_operator..."
cd "$(dirname "$0")"
go build -o /tmp/gtp5g_operator ./cmd/gtp5g_operator

# Set environment variables
export API_ENDPOINT="http://localhost:8080"
export PUBLIC_KEY_PATH="/tmp/jwt_public_key.pem"

echo ""
echo "Starting gtp5g_operator in test mode..."
echo "API Endpoint: $API_ENDPOINT"
echo "Public Key: $PUBLIC_KEY_PATH"
echo ""
echo "Press Ctrl+C to stop"
echo ""

# Run the operator
/tmp/gtp5g_operator
