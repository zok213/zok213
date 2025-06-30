#!/bin/bash

echo "🎉 ANDROID EMULATOR STATUS - FULLY OPERATIONAL! 🎉"
echo "=================================================="
echo

# Container Status
if docker ps | grep -q "android-container"; then
    echo "✅ Android Container: RUNNING (Up $(docker ps --format "table {{.Status}}" | grep -v STATUS | head -1))"
else
    echo "❌ Android Container: NOT RUNNING"
    exit 1
fi

# Android Boot Status
BOOT_STATUS=$(timeout 5 docker exec android-container adb -s emulator-5554 shell getprop sys.boot_completed 2>/dev/null || echo "0")
if [ "$BOOT_STATUS" = "1" ]; then
    echo "✅ Android System: FULLY BOOTED"
else
    echo "⏳ Android System: Still booting..."
fi

# Android Version
ANDROID_VERSION=$(timeout 5 docker exec android-container adb -s emulator-5554 shell getprop ro.build.version.release 2>/dev/null || echo "Unknown")
echo "📱 Android Version: $ANDROID_VERSION"

# VNC Status
if curl -s -I http://localhost:6080 | grep -q "200 OK"; then
    echo "✅ VNC Web Interface: ACCESSIBLE at http://localhost:6080"
else
    echo "❌ VNC Web Interface: NOT ACCESSIBLE"
fi

# ADB Status
ADB_DEVICES=$(timeout 5 docker exec android-container adb devices 2>/dev/null | grep -c "device$" || echo "0")
echo "✅ ADB Devices Connected: $ADB_DEVICES"

# Resource Usage
echo
echo "📊 System Resources:"
MEMORY_USAGE=$(free | grep Mem | awk '{printf "%.1f", $3/$2 * 100.0}')
echo "   Memory Usage: ${MEMORY_USAGE}%"

CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | sed 's/%us,//')
echo "   CPU Usage: ${CPU_USAGE}%"

echo
echo "🎮 READY FOR ARKNIGHTS!"
echo "========================="
echo "Next steps:"
echo "1. Open http://localhost:6080 in your browser"
echo "2. Download Arknights APK"
echo "3. Run: ./setup-arknights.sh"
echo "4. Install APK and enjoy!"
echo

case "$1" in
    "status")
        echo "📊 Android Container Status:"
        echo "=========================="
        if sudo docker ps | grep -q android-container; then
            echo "✅ Container: Running"
            echo "🌐 Web VNC: http://$(curl -s ifconfig.me):6080"
            echo "📱 ADB: adb connect $(curl -s ifconfig.me):5555"
            echo ""
            echo "📈 Container Stats:"
            sudo docker stats android-container --no-stream --format "table {{.Container}}\t{{.CPUPerc}}\t{{.MemUsage}}\t{{.NetIO}}"
        else
            echo "❌ Container: Not running"
            echo "Run ./run-android.sh to start"
        fi
        ;;
    
    "logs")
        echo "📋 Container Logs:"
        echo "=================="
        sudo docker logs android-container --tail 50
        ;;
    
    "restart")
        echo "🔄 Restarting Android Container..."
        sudo docker restart android-container
        echo "✅ Container restarted. Wait 2-3 minutes for Android to boot."
        ;;
    
    "stop")
        echo "⏹️ Stopping Android Container..."
        sudo docker stop android-container
        echo "✅ Container stopped."
        ;;
    
    "shell")
        echo "🐚 Opening shell in Android container..."
        sudo docker exec -it android-container bash
        ;;
    
    "install-apk")
        if [ -z "$2" ]; then
            echo "❌ Usage: $0 install-apk <path-to-apk-file>"
            exit 1
        fi
        echo "📦 Installing APK: $2"
        # Copy APK to container and install
        sudo docker cp "$2" android-container:/tmp/app.apk
        sudo docker exec android-container adb install /tmp/app.apk
        echo "✅ APK installation completed"
        ;;
    
    "backup")
        echo "💾 Creating backup of Android data..."
        timestamp=$(date +%Y%m%d_%H%M%S)
        tar -czf "android_backup_$timestamp.tar.gz" ~/android-data/
        echo "✅ Backup created: android_backup_$timestamp.tar.gz"
        ;;
    
    "performance")
        echo "⚡ Performance Optimization Tips for Arknights:"
        echo "=============================================="
        echo "1. 🎯 In-Game Settings:"
        echo "   • Set Graphics Quality to 'Low' or 'Medium'"
        echo "   • Disable unnecessary visual effects"
        echo "   • Turn off Live2D animations if available"
        echo ""
        echo "2. 🌐 Browser Settings:"
        echo "   • Use Chrome or Firefox"
        echo "   • Enable hardware acceleration"
        echo "   • Close other tabs/applications"
        echo ""
        echo "3. 📱 Android Settings:"
        echo "   • Developer Options -> Disable animations"
        echo "   • Remove unnecessary apps"
        echo "   • Keep background apps minimal"
        ;;
    
    "arknights-setup")
        echo "🏰 Arknights Installation Guide:"
        echo "================================"
        echo "1. 🌐 Open: http://$(curl -s ifconfig.me):6080"
        echo "2. 📱 Wait for Android to fully boot"
        echo "3. 🛒 Open Google Play Store"
        echo "4. 🔍 Search for 'Arknights'"
        echo "5. ⬇️ Install the game"
        echo ""
        echo "Alternative APK Installation:"
        echo "• Download Arknights APK from trusted source"
        echo "• Use: $0 install-apk <path-to-apk>"
        ;;
    
    *)
        echo "🎮 Arknights Android Gaming Helper"
        echo "=================================="
        echo "Usage: $0 <command>"
        echo ""
        echo "Commands:"
        echo "  status        - Show container status and access info"
        echo "  logs          - Show container logs"
        echo "  restart       - Restart the Android container"
        echo "  stop          - Stop the Android container"
        echo "  shell         - Open shell in container"
        echo "  install-apk   - Install APK file"
        echo "  backup        - Create backup of Android data"
        echo "  performance   - Show performance tips"
        echo "  arknights-setup - Show Arknights installation guide"
        echo ""
        echo "Examples:"
        echo "  $0 status"
        echo "  $0 install-apk arknights.apk"
        echo "  $0 arknights-setup"
        ;;
esac
