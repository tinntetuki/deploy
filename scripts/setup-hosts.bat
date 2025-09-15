@echo off
setlocal enabledelayedexpansion

REM Setup hosts file for development environment (Windows)

set HOSTS_FILE=C:\Windows\System32\drivers\etc\hosts
set BACKUP_FILE=C:\Windows\System32\drivers\etc\hosts.backup.%date:~-4,4%%date:~-10,2%%date:~-7,2%_%time:~0,2%%time:~3,2%%time:~6,2%

REM Check if running as administrator
net session >nul 2>&1
if errorlevel 1 (
    echo ❌ This script must be run as administrator
    echo Right-click and select "Run as administrator"
    pause
    exit /b 1
)

echo 🔧 Setting up hosts file for development environment...

REM Create backup
echo 📋 Creating backup of current hosts file...
copy "%HOSTS_FILE%" "%BACKUP_FILE%" >nul
echo ✅ Backup created: %BACKUP_FILE%

REM Check if entries already exist
findstr "tinntetuki.asia" "%HOSTS_FILE%" >nul 2>&1
if not errorlevel 1 (
    echo ⚠️  tinntetuki.asia entries already exist in hosts file
    set /p response=Would you like to remove existing entries and add new ones? (y/N):
    if /i "!response!"=="y" (
        REM Remove existing entries (create temp file without tinntetuki.asia entries)
        findstr /v "tinntetuki.asia" "%HOSTS_FILE%" > "%HOSTS_FILE%.tmp"
        move "%HOSTS_FILE%.tmp" "%HOSTS_FILE%" >nul
        echo 🗑️  Removed existing entries
    ) else (
        echo ❌ Operation cancelled
        pause
        exit /b 1
    )
)

REM Add development environment entries
echo 📝 Adding development environment entries...
(
echo.
echo # Development Environment - tinntetuki.asia (added %date% %time%^)
echo 127.0.0.1 dev.tinntetuki.asia
echo 127.0.0.1 jenkins.tinntetuki.asia
echo 127.0.0.1 rocketmq.tinntetuki.asia
echo 127.0.0.1 minio.tinntetuki.asia
echo 127.0.0.1 nexus.tinntetuki.asia
echo 127.0.0.1 portainer.tinntetuki.asia
echo 127.0.0.1 mysql.tinntetuki.asia
echo 127.0.0.1 redis.tinntetuki.asia
) >> "%HOSTS_FILE%"

REM Flush DNS cache
echo 🔄 Flushing DNS cache...
ipconfig /flushdns >nul

echo ✅ Hosts file updated successfully!
echo.
echo 🌐 You can now access services using:
echo   • Development Gateway: http://dev.tinntetuki.asia
echo   • Jenkins: http://jenkins.tinntetuki.asia
echo   • RocketMQ Console: http://rocketmq.tinntetuki.asia
echo   • MinIO Console: http://minio.tinntetuki.asia
echo   • Nexus Repository: http://nexus.tinntetuki.asia
echo   • Portainer: http://portainer.tinntetuki.asia
echo.
echo 💡 To undo changes, restore from backup:
echo   copy "%BACKUP_FILE%" "%HOSTS_FILE%"
pause