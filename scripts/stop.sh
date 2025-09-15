#!/bin/bash

# Development Environment Stop Script

echo "🛑 Stopping Development Environment..."

# Stop all services
docker-compose down

echo "✅ All services stopped successfully!"
echo ""
echo "💡 Tips:"
echo "  • To remove data volumes: docker-compose down -v"
echo "  • To start again: ./scripts/start.sh"
echo "  • To view logs: ./scripts/logs.sh [service]"