#!/bin/bash

echo "=== Android Container Management ==="
echo

case "$1" in
    start)
        echo "🚀 Starting Android container..."
        ./run-android.sh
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
        ./run-android.sh
        ;;
    logs)
        echo "📋 Container logs:"
        docker logs android-container
        ;;
    shell)
        echo "🐚 Connecting to container shell..."
        docker exec -it android-container /bin/bash
        ;;
    vnc)
        echo "🖥️  VNC Connection Information:"
        echo "VNC Server: localhost:5901"
        echo "VNC Password: android"
        echo "Web VNC: http://localhost:6080"
        echo
        echo "To connect via VNC client:"
        echo "1. Install a VNC client (TigerVNC, RealVNC, etc.)"
        echo "2. Connect to localhost:5901"
        echo "3. Enter password: android"
        ;;
    status)
        ./check-android-status.sh
        ;;
    clean)
        echo "🧹 Cleaning up Android containers..."
        docker stop android-container 2>/dev/null
        docker rm android-container 2>/dev/null
        docker system prune -f
        echo "✅ Cleanup complete"
        ;;
    perfect-fit)
        echo "🖥️  Applying perfect window fit optimizations..."
        ./perfect-fit.sh
        ;;
    *)
        echo "Usage: $0 {start|stop|restart|logs|shell|vnc|status|clean|perfect-fit}"
        echo
        echo "Commands:"
        echo "  start       - Start the Android container"
        echo "  stop        - Stop the Android container"
        echo "  restart     - Restart the Android container"
        echo "  logs        - Show container logs"
        echo "  shell       - Open shell in container"
        echo "  vnc         - Show VNC connection info"
        echo "  status      - Check container status"
        echo "  clean       - Clean up containers and free space"
        echo "  perfect-fit - Remove gray background and perfect window fit"
        exit 1
        ;;
esac
