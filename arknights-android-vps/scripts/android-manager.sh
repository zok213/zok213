#!/bin/bash

echo "🔧 ANDROID CONTAINER MANAGER"
echo "============================"
echo

case "$1" in
    start)
        echo "🚀 Starting Android container..."
        ./start-arknights.sh
        ;;
    stop)
        echo "🛑 Stopping Android container..."
        docker stop android-container
        echo "✅ Container stopped"
        ;;
    restart)
        echo "🔄 Restarting Android container..."
        docker stop android-container
        docker rm android-container
        ./start-arknights.sh
        ;;
    status)
        echo "📊 Android Container Status:"
        echo "============================"
        
        # Container Status
        if docker ps | grep -q "android-container"; then
            echo "✅ Container: RUNNING"
            docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}" | grep android-container
        else
            echo "❌ Container: NOT RUNNING"
            exit 1
        fi
        
        # Android Boot Status
        BOOT_STATUS=$(timeout 5 docker exec android-container adb -s emulator-5554 shell getprop sys.boot_completed 2>/dev/null || echo "0")
        if [ "$BOOT_STATUS" = "1" ]; then
            echo "✅ Android: FULLY BOOTED"
        else
            echo "⏳ Android: Still booting..."
        fi
        
        # Android Version
        ANDROID_VERSION=$(timeout 5 docker exec android-container adb -s emulator-5554 shell getprop ro.build.version.release 2>/dev/null || echo "Unknown")
        echo "📱 Android Version: $ANDROID_VERSION"
        
        # VNC Status
        if curl -s -I http://localhost:6080 | grep -q "200 OK"; then
            echo "✅ VNC Web: http://localhost:6080"
        else
            echo "❌ VNC Web: NOT ACCESSIBLE"
        fi
        
        # System Resources
        echo
        echo "📊 System Resources:"
        MEMORY_USAGE=$(free | grep Mem | awk '{printf "%.1f", $3/$2 * 100.0}')
        echo "   Memory Usage: ${MEMORY_USAGE}%"
        ;;
    logs)
        echo "📋 Container logs:"
        docker logs android-container --tail 20
        ;;
    shell)
        echo "🐚 Connecting to container shell..."
        docker exec -it android-container /bin/bash
        ;;
    install)
        if [ -z "$2" ]; then
            echo "❌ Usage: $0 install <apk-file>"
            exit 1
        fi
        echo "📦 Installing APK: $2"
        docker exec android-container adb -s emulator-5554 install "$2"
        ;;
    clean)
        echo "🧹 Cleaning up..."
        docker stop android-container 2>/dev/null
        docker rm android-container 2>/dev/null
        docker system prune -f
        echo "✅ Cleanup complete"
        ;;
    *)
        echo "Usage: $0 {start|stop|restart|status|logs|shell|install|clean}"
        echo
        echo "Commands:"
        echo "  start    - Start Android container"
        echo "  stop     - Stop Android container" 
        echo "  restart  - Restart Android container"
        echo "  status   - Show detailed status"
        echo "  logs     - Show container logs"
        echo "  shell    - Open shell in container"
        echo "  install  - Install APK file"
        echo "  clean    - Clean up containers"
        echo
        echo "Examples:"
        echo "  $0 start"
        echo "  $0 install arknights.apk"
        echo "  $0 status"
        exit 1
        ;;
esac
