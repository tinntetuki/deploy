#!/bin/bash

# Setup hosts file for development environment

HOSTS_FILE="/etc/hosts"
BACKUP_FILE="/etc/hosts.backup.$(date +%Y%m%d_%H%M%S)"

# Check if running as root
if [ "$EUID" -ne 0 ]; then
    echo "❌ This script must be run as root (use sudo)"
    echo "Usage: sudo $0"
    exit 1
fi

echo "🔧 Setting up hosts file for development environment..."

# Create backup
echo "📋 Creating backup of current hosts file..."
cp "$HOSTS_FILE" "$BACKUP_FILE"
echo "✅ Backup created: $BACKUP_FILE"

# Check if entries already exist
if grep -q "tinntetuki.asia" "$HOSTS_FILE"; then
    echo "⚠️  tinntetuki.asia entries already exist in hosts file"
    echo "Would you like to remove existing entries and add new ones? (y/N)"
    read -r response
    if [[ "$response" =~ ^[Yy]$ ]]; then
        # Remove existing entries
        sed -i '/tinntetuki\.asia/d' "$HOSTS_FILE"
        echo "🗑️  Removed existing entries"
    else
        echo "❌ Operation cancelled"
        exit 1
    fi
fi

# Add development environment entries
echo "📝 Adding development environment entries..."
cat >> "$HOSTS_FILE" << EOF

# Development Environment - tinntetuki.asia (added $(date))
127.0.0.1 dev.tinntetuki.asia
127.0.0.1 jenkins.tinntetuki.asia
127.0.0.1 rocketmq.tinntetuki.asia
127.0.0.1 minio.tinntetuki.asia
127.0.0.1 nexus.tinntetuki.asia
127.0.0.1 portainer.tinntetuki.asia
127.0.0.1 mysql.tinntetuki.asia
127.0.0.1 redis.tinntetuki.asia
EOF

echo "✅ Hosts file updated successfully!"
echo ""
echo "🌐 You can now access services using:"
echo "  • Development Gateway: http://dev.tinntetuki.asia"
echo "  • Jenkins: http://jenkins.tinntetuki.asia"
echo "  • RocketMQ Console: http://rocketmq.tinntetuki.asia"
echo "  • MinIO Console: http://minio.tinntetuki.asia"
echo "  • Nexus Repository: http://nexus.tinntetuki.asia"
echo "  • Portainer: http://portainer.tinntetuki.asia"
echo ""
echo "💡 To undo changes, restore from backup:"
echo "  sudo cp $BACKUP_FILE $HOSTS_FILE"