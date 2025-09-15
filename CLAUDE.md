# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This repository contains a unified development environment deployment setup designed to solve local development challenges with missing or inconsistent services. The deployment includes essential services for Python and Java development:

- **Databases**: MySQL, Redis
- **Message Queue**: RocketMQ
- **CI/CD**: Jenkins
- **Object Storage**: MinIO
- **Repository Manager**: Nexus
- **Container Management**: Portainer
- **Reverse Proxy**: Nginx
- **Orchestration**: Docker Compose and Kubernetes configurations

## Architecture

The deployment is designed with cross-platform compatibility (Mac, Windows, Linux) and resource efficiency in mind:

- **Docker-based**: Primary deployment method using Docker Compose for local development
- **Kubernetes-ready**: K8s manifests for production-like environments
- **Centralized Logging**: Unified log collection and viewing capabilities
- **Resource Optimization**: Minimal resource footprint for local development

## Common Commands

### Docker Compose Operations
```bash
# Start all services
docker-compose up -d

# Start specific service
docker-compose up -d mysql redis

# View logs for all services
docker-compose logs -f

# View logs for specific service
docker-compose logs -f mysql

# Stop all services
docker-compose down

# Stop and remove volumes (careful - data loss)
docker-compose down -v

# Rebuild services after config changes
docker-compose up -d --build
```

### Kubernetes Operations
```bash
# Apply all manifests
kubectl apply -f k8s/

# Check pod status
kubectl get pods -n development

# View service logs
kubectl logs -f deployment/mysql -n development

# Port forward to access services locally
kubectl port-forward svc/mysql 3306:3306 -n development

# Scale services
kubectl scale deployment/jenkins --replicas=1 -n development
```

### Service Access

### Domain-based Access (Recommended)
After setting up hosts file using `sudo ./scripts/setup-hosts.sh`:
- **Development Gateway**: http://dev.tinntetuki.asia
- **Jenkins**: http://jenkins.tinntetuki.asia
- **RocketMQ Console**: http://rocketmq.tinntetuki.asia
- **MinIO Console**: http://minio.tinntetuki.asia (user: minioadmin, password: minioadmin123)
- **Nexus Repository**: http://nexus.tinntetuki.asia
- **Portainer**: http://portainer.tinntetuki.asia
- **MySQL**: mysql.tinntetuki.asia:3306 (user: root, password: Cz123456)
- **Redis**: redis.tinntetuki.asia:6379

### Direct Port Access (localhost)
- **MySQL**: localhost:3306 (user: root, password: Cz123456)
- **Redis**: localhost:6379
- **RocketMQ Console**: http://localhost:8180
- **Jenkins**: http://localhost:8080
- **MinIO Console**: http://localhost:9001
- **Nexus Repository**: http://localhost:8081
- **Portainer**: http://localhost:9443
- **Nginx Gateway**: http://localhost:80

### Legacy Path-based Access
- **Jenkins**: http://dev.tinntetuki.asia/jenkins/
- **RocketMQ Console**: http://dev.tinntetuki.asia/rocketmq/
- **MinIO Console**: http://dev.tinntetuki.asia/minio/
- **Nexus Repository**: http://dev.tinntetuki.asia/nexus/
- **Portainer**: http://dev.tinntetuki.asia/portainer/

## Development Workflow

1. **Hosts Setup**: Run `sudo ./scripts/setup-hosts.sh` (Linux/Mac) or `scripts\setup-hosts.bat` as Administrator (Windows) to configure domain access
2. **Initial Setup**: Run `docker-compose up -d` to start all required services
3. **Service Health Check**: Use `docker-compose ps` to verify all services are running
4. **Access Services**: Use domain names (e.g., http://jenkins.tinntetuki.asia) or localhost ports
5. **Log Monitoring**: Use `docker-compose logs -f [service-name]` for debugging or access http://portainer.tinntetuki.asia
6. **Configuration Changes**: Modify service configs in respective directories and rebuild
7. **Resource Monitoring**: Use `docker stats` to monitor resource usage

## Configuration Structure

- `/docker-compose.yml`: Main orchestration file for local development
- `/k8s/`: Kubernetes manifests for each service
- `/configs/`: Service-specific configuration files
- `/scripts/`: Helper scripts for common operations
- `/logs/`: Centralized log directory (mounted volumes)

## Cross-Platform Considerations

- Uses environment variables for platform-specific paths
- Volume mounts configured for Windows, Mac, and Linux compatibility
- Network configurations tested across platforms
- Resource limits set conservatively for various system capabilities

## Troubleshooting

### Service Won't Start
1. Check if ports are already in use: `netstat -tulpn | grep [port]`
2. Verify Docker daemon is running
3. Check service logs: `docker-compose logs [service-name]`

### Resource Issues
1. Monitor usage: `docker stats`
2. Adjust resource limits in docker-compose.yml
3. Consider running subset of services for lighter workload

### Connectivity Issues
1. Verify network creation: `docker network ls`
2. Check service discovery: `docker-compose exec [service] nslookup [other-service]`
3. Validate port mappings and firewall settings