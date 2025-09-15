#!/bin/bash

# Development Environment Startup Script

set -e

echo "🚀 Starting Development Environment..."

# Check if Docker is running
if ! docker info >/dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker and try again."
    exit 1
fi

# Create directories if they don't exist
echo "📁 Creating directories..."
mkdir -p data logs/{mysql,redis,jenkins,nginx}

# Check if .env file exists
if [ ! -f .env ]; then
    echo "⚠️  .env file not found. Using default values."
fi

# Pull latest images
echo "📥 Pulling latest Docker images..."
docker-compose pull

# Start services
echo "🔧 Starting services..."
docker-compose up -d

# Wait for services to be healthy
echo "⏳ Waiting for services to be ready..."
sleep 10

# Check service health
echo "🏥 Checking service health..."

# MySQL health check
if docker-compose ps mysql | grep -q "healthy\|Up"; then
    echo "✅ MySQL is running"
else
    echo "❌ MySQL failed to start"
fi

# Redis health check
if docker-compose ps redis | grep -q "healthy\|Up"; then
    echo "✅ Redis is running"
else
    echo "❌ Redis failed to start"
fi

# Jenkins health check
if docker-compose ps jenkins | grep -q "Up"; then
    echo "✅ Jenkins is running"
    echo "🔑 Jenkins initial admin password:"
    docker-compose exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword 2>/dev/null || echo "Password will be available after Jenkins starts"
else
    echo "❌ Jenkins failed to start"
fi

# RocketMQ health check
if docker-compose ps rocketmq-namesrv | grep -q "Up"; then
    echo "✅ RocketMQ NameServer is running"
else
    echo "❌ RocketMQ NameServer failed to start"
fi

if docker-compose ps rocketmq-broker | grep -q "Up"; then
    echo "✅ RocketMQ Broker is running"
else
    echo "❌ RocketMQ Broker failed to start"
fi

if docker-compose ps rocketmq-console | grep -q "Up"; then
    echo "✅ RocketMQ Console is running"
else
    echo "❌ RocketMQ Console failed to start"
fi

# MinIO health check
if docker-compose ps minio | grep -q "Up"; then
    echo "✅ MinIO is running"
else
    echo "❌ MinIO failed to start"
fi

# Nexus health check
if docker-compose ps nexus | grep -q "Up"; then
    echo "✅ Nexus is running"
    echo "🔑 Nexus admin password location: docker-compose exec nexus cat /nexus-data/admin.password"
else
    echo "❌ Nexus failed to start"
fi

# Portainer health check
if docker-compose ps portainer | grep -q "Up"; then
    echo "✅ Portainer is running"
else
    echo "❌ Portainer failed to start"
fi

# Nginx health check
if docker-compose ps nginx | grep -q "Up"; then
    echo "✅ Nginx is running"
else
    echo "❌ Nginx failed to start"
fi

echo ""
echo "🎉 Development Environment Started!"
echo ""
echo "📊 Service Access URLs:"
echo ""
echo "🎯 Domain Access (Recommended):"
echo "  • Main Gateway: http://dev.tinntetuki.asia"
echo "  • Jenkins: http://jenkins.tinntetuki.asia"
echo "  • RocketMQ Console: http://rocketmq.tinntetuki.asia"
echo "  • MinIO Console: http://minio.tinntetuki.asia (user: minioadmin, password: minioadmin123)"
echo "  • Nexus Repository: http://nexus.tinntetuki.asia"
echo "  • Portainer: http://portainer.tinntetuki.asia"
echo "  • MySQL: mysql.tinntetuki.asia:3306 (user: root, password: Cz123456)"
echo "  • Redis: redis.tinntetuki.asia:6379"
echo ""
echo "🔗 Localhost Access:"
echo "  • Main Gateway: http://localhost"
echo "  • Jenkins: http://localhost:8080"
echo "  • RocketMQ Console: http://localhost:8180"
echo "  • MinIO Console: http://localhost:9001"
echo "  • Nexus Repository: http://localhost:8081"
echo "  • Portainer: http://localhost:9443"
echo "  • MySQL: localhost:3306"
echo "  • Redis: localhost:6379"
echo ""
echo "⚠️  For domain access, run: sudo ./scripts/setup-hosts.sh"
echo ""
echo "📋 Management Commands:"
echo "  • View logs: ./scripts/logs.sh [service]"
echo "  • Stop services: ./scripts/stop.sh"
echo "  • Restart services: ./scripts/restart.sh"
echo "  • Service status: docker-compose ps"
echo ""