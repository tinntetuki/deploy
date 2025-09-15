#!/bin/bash

# Development Environment Logs Script

SERVICE=$1

if [ -z "$SERVICE" ]; then
    echo "📋 Available services:"
    echo "  • mysql"
    echo "  • redis"
    echo "  • jenkins"
    echo "  • nginx"
    echo "  • rocketmq-namesrv"
    echo "  • rocketmq-broker"
    echo "  • rocketmq-console"
    echo "  • minio"
    echo "  • nexus"
    echo "  • portainer"
    echo ""
    echo "Usage: $0 [service-name]"
    echo "Example: $0 mysql"
    echo ""
    echo "📊 Showing logs for all services:"
    docker-compose logs -f
else
    echo "📊 Showing logs for: $SERVICE"
    docker-compose logs -f "$SERVICE"
fi