#!/bin/bash

echo "🧪 TESTING ARKNIGHTS ANDROID SETUP"
echo "=================================="
echo

# Test 1: Docker availability
echo "🐳 Testing Docker..."
if command -v docker &> /dev/null; then
    echo "✅ Docker is installed"
    if docker info &> /dev/null; then
        echo "✅ Docker is running"
    else
        echo "❌ Docker is not running"
        exit 1
    fi
else
    echo "❌ Docker is not installed"
    exit 1
fi

# Test 2: Container status
echo
echo "📱 Testing Android container..."
if docker ps | grep -q "android-container"; then
    echo "✅ Android container is running"
    
    # Test container health
    CONTAINER_STATUS=$(docker ps --format "table {{.Status}}" | grep -v STATUS | head -1)
    echo "   Status: $CONTAINER_STATUS"
else
    echo "❌ Android container is not running"
    echo "   Run: ./start-arknights.sh"
fi

# Test 3: Android boot status
echo
echo "🤖 Testing Android system..."
if docker ps | grep -q "android-container"; then
    BOOT_STATUS=$(timeout 5 docker exec android-container adb -s emulator-5554 shell getprop sys.boot_completed 2>/dev/null || echo "0")
    if [ "$BOOT_STATUS" = "1" ]; then
        echo "✅ Android is fully booted"
        
        # Get Android version
        ANDROID_VERSION=$(timeout 5 docker exec android-container adb -s emulator-5554 shell getprop ro.build.version.release 2>/dev/null)
        echo "   Android Version: $ANDROID_VERSION"
        
        # Get screen resolution
        RESOLUTION=$(timeout 5 docker exec android-container adb -s emulator-5554 shell wm size 2>/dev/null | cut -d: -f2 | tr -d ' ')
        echo "   Screen Resolution: $RESOLUTION"
    else
        echo "⏳ Android is still booting..."
    fi
else
    echo "❌ Cannot test - container not running"
fi

# Test 4: VNC web interface
echo
echo "🖥️  Testing VNC web interface..."
if curl -s -I http://localhost:6080 | grep -q "200 OK"; then
    echo "✅ VNC web interface is accessible"
    echo "   URL: http://localhost:6080"
else
    echo "❌ VNC web interface is not accessible"
fi

# Test 5: ADB connection
echo
echo "🔌 Testing ADB connection..."
if docker ps | grep -q "android-container"; then
    ADB_DEVICES=$(timeout 5 docker exec android-container adb devices 2>/dev/null | grep -c "device$")
    if [ "$ADB_DEVICES" -gt 0 ]; then
        echo "✅ ADB connection working ($ADB_DEVICES devices)"
    else
        echo "❌ ADB connection failed"
    fi
else
    echo "❌ Cannot test - container not running"
fi

# Test 6: System resources
echo
echo "📊 System Resources:"
MEMORY_TOTAL=$(free -h | grep Mem | awk '{print $2}')
MEMORY_USED=$(free -h | grep Mem | awk '{print $3}')
MEMORY_PERCENT=$(free | grep Mem | awk '{printf "%.1f", $3/$2 * 100.0}')
echo "   Memory: $MEMORY_USED / $MEMORY_TOTAL (${MEMORY_PERCENT}%)"

CPU_CORES=$(nproc)
echo "   CPU Cores: $CPU_CORES"

DISK_USAGE=$(df -h / | awk 'NR==2{printf "%s / %s (%s used)", $3, $2, $5}')
echo "   Disk Usage: $DISK_USAGE"

# Test 7: Network ports
echo
echo "🌐 Network Ports:"
OPEN_PORTS=$(netstat -tlnp 2>/dev/null | grep -E ':(6080|5555|5901)' | wc -l)
if [ "$OPEN_PORTS" -gt 0 ]; then
    echo "✅ Gaming ports are open ($OPEN_PORTS/3)"
    netstat -tlnp 2>/dev/null | grep -E ':(6080|5555|5901)' | awk '{print "   " $1 " " $4}'
else
    echo "❌ No gaming ports detected"
fi

# Overall status
echo
echo "🎯 OVERALL STATUS:"
echo "=================="

if docker ps | grep -q "android-container" && curl -s -I http://localhost:6080 | grep -q "200 OK"; then
    echo "🎉 READY FOR GAMING!"
    echo "   Access: http://localhost:6080"
    echo "   Password: android"
    echo
    echo "Next steps:"
    echo "1. Open VNC in browser"
    echo "2. Download Arknights APK"
    echo "3. Run: ./scripts/setup-arknights.sh"
    echo "4. Install and play!"
else
    echo "❌ SETUP INCOMPLETE"
    echo "   Run: ./start-arknights.sh"
fi
