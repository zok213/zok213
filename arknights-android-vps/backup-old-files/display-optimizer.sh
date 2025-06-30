#!/bin/bash

echo "🔧 Android Display Optimizer - Remove Gray Background & Perfect Fit"
echo "=================================================================="
echo

# Function to set optimal resolution and remove gray background
optimize_display() {
    local width=$1
    local height=$2
    local density=$3
    
    echo "📱 Setting Android resolution to ${width}x${height} with density ${density}"
    echo "🎯 Removing gray background and optimizing window fit..."
    
    # Connect to Android
    docker exec android-container adb -s emulator-5554 shell wm size ${width}x${height}
    docker exec android-container adb -s emulator-5554 shell wm density ${density}
    
    # Remove gray background and make Android fill entire window
    docker exec android-container adb -s emulator-5554 shell settings put global policy_control "immersive.full=*"
    docker exec android-container adb -s emulator-5554 shell settings put secure navigation_mode 2
    
    # Apply display settings for perfect fit
    docker exec android-container adb -s emulator-5554 shell settings put system screen_brightness 255
    docker exec android-container adb -s emulator-5554 shell settings put system accelerometer_rotation 1
    
    # Force immersive mode for no gray background
    docker exec android-container adb -s emulator-5554 shell am broadcast -a android.intent.action.CLOSE_SYSTEM_DIALOGS
    docker exec android-container adb -s emulator-5554 shell killall com.android.systemui
    sleep 2
    docker exec android-container adb -s emulator-5554 shell am start-service com.android.systemui/.SystemUIService
    
    echo "✅ Resolution updated and gray background removed! Refresh your VNC browser tab."
}

# Function to restart VNC for better scaling
restart_vnc() {
    echo "🔄 Restarting VNC services for better scaling..."
    docker exec android-container supervisorctl restart vnc_server
    docker exec android-container supervisorctl restart vnc_web
    sleep 3
    echo "✅ VNC services restarted"
}

# Display current resolution
echo "📊 Current Android display settings:"
CURRENT_SIZE=$(docker exec android-container adb -s emulator-5554 shell wm size 2>/dev/null | cut -d: -f2 | tr -d ' ')
CURRENT_DENSITY=$(docker exec android-container adb -s emulator-5554 shell wm density 2>/dev/null | cut -d: -f2 | tr -d ' ')
echo "   Resolution: $CURRENT_SIZE"
echo "   Density: $CURRENT_DENSITY"
echo

# Menu for resolution options
echo "🎮 Choose optimal resolution for Arknights:"
echo "1. 1920x1080 (Full HD) - Recommended for gaming"
echo "2. 1600x900 (HD+) - Good balance"
echo "3. 1280x720 (HD) - Lower resource usage"
echo "4. 2560x1440 (2K) - High quality (requires more resources)"
echo "5. Custom resolution"
echo "6. Reset to default"
echo "7. Just restart VNC services"
echo
read -p "Choose an option (1-7): " choice

case $choice in
    1)
        optimize_display 1920 1080 320
        restart_vnc
        ;;
    2)
        optimize_display 1600 900 280
        restart_vnc
        ;;
    3)
        optimize_display 1280 720 240
        restart_vnc
        ;;
    4)
        optimize_display 2560 1440 400
        restart_vnc
        ;;
    5)
        read -p "Enter width: " custom_width
        read -p "Enter height: " custom_height
        read -p "Enter density (240-400): " custom_density
        optimize_display $custom_width $custom_height $custom_density
        restart_vnc
        ;;
    6)
        echo "🔄 Resetting to default resolution..."
        docker exec android-container adb -s emulator-5554 shell wm size reset
        docker exec android-container adb -s emulator-5554 shell wm density reset
        restart_vnc
        ;;
    7)
        restart_vnc
        ;;
    *)
        echo "❌ Invalid option"
        exit 1
        ;;
esac

echo
echo "🎯 Additional VNC Scaling Tips:"
echo "================================"
echo "In your VNC browser tab:"
echo "1. Click the 'Settings' gear icon in VNC"
echo "2. Go to 'Scaling Mode' and select 'Remote Resizing'"
echo "3. Or use 'Local Scaling' and adjust the scale percentage"
echo "4. Try 'Full Screen' mode for maximum size"
echo
echo "🌐 Browser zoom:"
echo "- Press Ctrl + Plus (+) to zoom in"
echo "- Press Ctrl + Minus (-) to zoom out"
echo "- Press Ctrl + 0 to reset zoom"
echo
echo "✅ Optimization complete! Refresh your browser tab: http://localhost:6080"
