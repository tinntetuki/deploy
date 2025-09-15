@echo off
echo 🛑 Stopping Development Environment...

docker-compose down

echo ✅ All services stopped successfully!
echo.
echo 💡 Tips:
echo   • To remove data volumes: docker-compose down -v
echo   • To start again: scripts\start.bat
echo   • To view logs: scripts\logs.bat [service]
pause