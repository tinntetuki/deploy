#!/bin/bash

# Kubernetes Deployment Script for Development Environment

set -e

echo "🚀 Deploying Development Environment to Kubernetes..."

# Check if kubectl is available
if ! command -v kubectl &> /dev/null; then
    echo "❌ kubectl is not installed or not in PATH"
    exit 1
fi

# Check if cluster is accessible
if ! kubectl cluster-info &> /dev/null; then
    echo "❌ Cannot connect to Kubernetes cluster"
    exit 1
fi

echo "✅ Kubernetes cluster is accessible"

# Create namespace
echo "📁 Creating namespace..."
kubectl apply -f k8s/namespace.yaml

# Deploy services in order
echo "🗄️  Deploying MySQL..."
kubectl apply -f k8s/mysql.yaml

echo "🔄 Deploying Redis..."
kubectl apply -f k8s/redis.yaml

echo "📨 Deploying RocketMQ..."
kubectl apply -f k8s/rocketmq.yaml

echo "🏗️  Deploying Jenkins..."
kubectl apply -f k8s/jenkins.yaml

echo "🌐 Deploying Nginx..."
kubectl apply -f k8s/nginx.yaml

# Wait for deployments to be ready
echo "⏳ Waiting for deployments to be ready..."
kubectl wait --for=condition=available --timeout=600s deployment/mysql -n development
kubectl wait --for=condition=available --timeout=600s deployment/redis -n development
kubectl wait --for=condition=available --timeout=600s deployment/rocketmq-namesrv -n development
kubectl wait --for=condition=available --timeout=600s deployment/rocketmq-broker -n development
kubectl wait --for=condition=available --timeout=600s deployment/rocketmq-console -n development
kubectl wait --for=condition=available --timeout=600s deployment/jenkins -n development
kubectl wait --for=condition=available --timeout=600s deployment/nginx -n development

echo ""
echo "🎉 Development Environment Deployed Successfully!"
echo ""
echo "📊 Deployment Status:"
kubectl get pods -n development

echo ""
echo "🔗 Service Access:"
echo "  • Check services: kubectl get svc -n development"
echo "  • Port forward Nginx: kubectl port-forward svc/nginx 8080:80 -n development"
echo "  • Port forward MySQL: kubectl port-forward svc/mysql 3306:3306 -n development"
echo "  • Port forward Redis: kubectl port-forward svc/redis 6379:6379 -n development"
echo ""
echo "📋 Management Commands:"
echo "  • View logs: kubectl logs -f deployment/[service] -n development"
echo "  • Scale service: kubectl scale deployment/[service] --replicas=N -n development"
echo "  • Delete environment: kubectl delete namespace development"
echo ""