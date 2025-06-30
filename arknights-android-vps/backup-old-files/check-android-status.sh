#!/bin/bash

echo "=== Android Container Status Check ==="
echo

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker is not running. Starting Docker..."
    sudo service docker start
    sleep 3
fi

# Check if our Android container exists
if docker ps -a --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}" | grep -q "android-container"; then
    echo "✅ Android container found:"
    docker ps -a --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}" | grep android-container
else
    echo "❌ Android container not found"
fi

echo
echo "=== All running containers ==="
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"

echo
echo "=== VNC Connection Info ==="
echo "VNC Server: localhost:5901"
echo "Web VNC: http://localhost:6080"
echo "Password: android"

echo
echo "=== System Resources ==="
echo "CPU Usage:"
top -bn1 | grep "Cpu(s)" | awk '{print $2}' | sed 's/%us,//'

echo "Memory Usage:"
free -h

echo "Disk Usage:"
df -h /

echo
echo "=== Network Ports ==="
netstat -tlnp | grep -E ':(5901|6080|5555)' || echo "No Android ports open"
