#!/bin/bash

# Development Environment Status Script

echo "📊 Development Environment Status"
echo "================================"
echo ""

# Check Docker daemon
if ! docker info >/dev/null 2>&1; then
    echo "❌ Docker is not running"
    exit 1
else
    echo "✅ Docker daemon is running"
fi

echo ""
echo "🐳 Container Status:"
docker-compose ps

echo ""
echo "💾 Volume Usage:"
docker volume ls | grep "deploy"

echo ""
echo "🌐 Network Status:"
docker network ls | grep "dev-network"

echo ""
echo "📈 Resource Usage:"
docker stats --no-stream --format "table {{.Container}}\t{{.CPUPerc}}\t{{.MemUsage}}\t{{.NetIO}}"

echo ""
echo "🔗 Service URLs:"
echo "  • Main Gateway: http://localhost"
echo "  • Jenkins: http://localhost/jenkins/"
echo "  • RocketMQ Console: http://localhost/rocketmq/"
echo "  • MinIO Console: http://localhost/minio/"
echo "  • Nexus Repository: http://localhost/nexus/"
echo "  • Portainer: http://localhost/portainer/"
echo "  • MySQL: localhost:3306"
echo "  • Redis: localhost:6379"