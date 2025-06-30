#!/bin/bash

echo "🧪 TESTING OPTIMIZED ANDROID SETUP"
echo "=================================="
echo

# Test 1: Check if Docker is running
echo "🔍 Test 1: Docker Service"
if docker info > /dev/null 2>&1; then
    echo "✅ Docker is running"
else
    echo "❌ Docker is not running"
    echo "Starting Docker..."
    sudo service docker start
    sleep 3
fi

# Test 2: Check if container exists and is running
echo ""
echo "🔍 Test 2: Android Container Status"
if docker ps | grep -q android-container; then
    echo "✅ Android container is running"
    
    # Test 3: Check ADB connectivity
    echo ""
    echo "🔍 Test 3: ADB Connectivity"
    if docker exec android-container adb connect localhost:5555 >/dev/null 2>&1; then
        echo "✅ ADB is connected"
        
        # Test 4: Check Android boot status
        echo ""
        echo "🔍 Test 4: Android Boot Status"
        boot_status=$(docker exec android-container adb -s emulator-5554 shell getprop sys.boot_completed 2>/dev/null | tr -d '\r\n')
        if [ "$boot_status" = "1" ]; then
            echo "✅ Android is fully booted"
            
            # Test 5: Check display settings
            echo ""
            echo "🔍 Test 5: Display Optimizations"
            wm_size=$(docker exec android-container adb -s emulator-5554 shell wm size 2>/dev/null)
            wm_density=$(docker exec android-container adb -s emulator-5554 shell wm density 2>/dev/null)
            echo "📱 Current resolution: $wm_size"
            echo "📱 Current density: $wm_density"
            
            # Test 6: Check immersive mode
            policy_control=$(docker exec android-container adb -s emulator-5554 shell settings get global policy_control 2>/dev/null)
            if [[ "$policy_control" == *"immersive.full"* ]]; then
                echo "✅ Immersive mode is active (no gray background)"
            else
                echo "⚠️  Immersive mode not detected"
            fi
            
        else
            echo "⏳ Android is still booting..."
        fi
    else
        echo "❌ ADB connection failed"
    fi
    
elif docker ps -a | grep -q android-container; then
    echo "⚠️  Android container exists but is not running"
    echo "Run: ./android-manager.sh start"
else
    echo "❌ Android container not found"
    echo "Run: ./run-android.sh"
fi

# Test 7: Check VNC accessibility
echo ""
echo "🔍 Test 6: VNC Web Interface"
if curl -s -I http://localhost:6080 | grep -q "200 OK"; then
    echo "✅ VNC web interface is accessible at http://localhost:6080"
else
    echo "❌ VNC web interface is not accessible"
fi

# Test 8: Check network ports
echo ""
echo "🔍 Test 7: Network Ports"
open_ports=$(netstat -tlnp 2>/dev/null | grep -E ':(6080|5901|5555)' | wc -l)
echo "✅ Open Android ports: $open_ports/3"

echo ""
echo "🎯 QUICK COMMANDS:"
echo "=================="
echo "./run-android.sh          - Start optimized Android (no gray background)"
echo "./perfect-fit.sh          - Apply perfect window fit optimizations"
echo "./android-manager.sh status - Check detailed status"
echo "./display-optimizer.sh    - Change resolution settings"
echo ""
echo "🌐 Access Android: http://localhost:6080 (password: android)"
echo ""
if docker ps | grep -q android-container && curl -s -I http://localhost:6080 | grep -q "200 OK"; then
    echo "🎮 STATUS: READY FOR ARKNIGHTS GAMING!"
else
    echo "⚠️  STATUS: SETUP REQUIRED"
fi
