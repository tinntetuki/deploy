#!/bin/bash

# Development Environment Restart Script

echo "🔄 Restarting Development Environment..."

# Stop services
echo "🛑 Stopping services..."
docker-compose down

# Wait a moment
sleep 2

# Start services
echo "🚀 Starting services..."
./scripts/start.sh