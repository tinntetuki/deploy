@echo off
echo 🚀 Starting Development Environment...

REM Check if Docker is running
docker info >nul 2>&1
if errorlevel 1 (
    echo ❌ Docker is not running. Please start Docker Desktop and try again.
    pause
    exit /b 1
)

REM Create directories
echo 📁 Creating directories...
if not exist "data" mkdir data
if not exist "logs\mysql" mkdir logs\mysql
if not exist "logs\redis" mkdir logs\redis
if not exist "logs\jenkins" mkdir logs\jenkins
if not exist "logs\nginx" mkdir logs\nginx

REM Pull latest images
echo 📥 Pulling latest Docker images...
docker-compose pull

REM Start services
echo 🔧 Starting services...
docker-compose up -d

REM Wait for services
echo ⏳ Waiting for services to be ready...
timeout /t 10 /nobreak >nul

echo.
echo 🎉 Development Environment Started!
echo.
echo 📊 Service Access URLs:
echo.
echo 🎯 Domain Access (Recommended):
echo   • Main Gateway: http://dev.tinntetuki.asia
echo   • Jenkins: http://jenkins.tinntetuki.asia
echo   • RocketMQ Console: http://rocketmq.tinntetuki.asia
echo   • MinIO Console: http://minio.tinntetuki.asia (user: minioadmin, password: minioadmin123)
echo   • Nexus Repository: http://nexus.tinntetuki.asia
echo   • Portainer: http://portainer.tinntetuki.asia
echo   • MySQL: mysql.tinntetuki.asia:3306 (user: root, password: Cz123456)
echo   • Redis: redis.tinntetuki.asia:6379
echo.
echo 🔗 Localhost Access:
echo   • Main Gateway: http://localhost
echo   • Jenkins: http://localhost:8080
echo   • RocketMQ Console: http://localhost:8180
echo   • MinIO Console: http://localhost:9001
echo   • Nexus Repository: http://localhost:8081
echo   • Portainer: http://localhost:9443
echo   • MySQL: localhost:3306
echo   • Redis: localhost:6379
echo.
echo ⚠️  For domain access, run as Admin: scripts\setup-hosts.bat
echo.
echo 📋 Management Commands:
echo   • View logs: scripts\logs.bat [service]
echo   • Stop services: scripts\stop.bat
echo   • Restart services: scripts\restart.bat
echo   • Service status: docker-compose ps
echo.
pause