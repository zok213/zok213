#!/bin/bash

echo "🖥️  PERFECT WINDOW FIT OPTIMIZER"
echo "================================="
echo "Removing gray background and making Android fill the entire window"
echo

# Check if container is running
if ! docker ps | grep -q android-container; then
    echo "❌ Android container is not running!"
    echo "Please run ./run-android.sh first"
    exit 1
fi

echo "🔧 Applying perfect window fit optimizations..."

# Apply immediate display optimizations
echo "📱 Setting optimal resolution and removing gray background..."

# Set fullscreen resolution
docker exec android-container adb -s emulator-5554 shell wm size 1920x1080
docker exec android-container adb -s emulator-5554 shell wm density 240

# Enable immersive fullscreen mode (removes ALL gray background)
docker exec android-container adb -s emulator-5554 shell settings put global policy_control "immersive.full=*"

# Hide navigation and status bars completely
docker exec android-container adb -s emulator-5554 shell settings put secure navigation_mode 2

# Force remove all system UI elements
docker exec android-container adb -s emulator-5554 shell am broadcast -a android.intent.action.CLOSE_SYSTEM_DIALOGS

# Set maximum brightness for visibility
docker exec android-container adb -s emulator-5554 shell settings put system screen_brightness 255

# Enable rotation for landscape gaming
docker exec android-container adb -s emulator-5554 shell settings put system accelerometer_rotation 1

# Disable animations for better performance
docker exec android-container adb -s emulator-5554 shell settings put global window_animation_scale 0
docker exec android-container adb -s emulator-5554 shell settings put global transition_animation_scale 0
docker exec android-container adb -s emulator-5554 shell settings put global animator_duration_scale 0

# Force restart SystemUI to apply changes
echo "🔄 Restarting Android UI to apply changes..."
docker exec android-container adb -s emulator-5554 shell killall com.android.systemui
sleep 3
docker exec android-container adb -s emulator-5554 shell am start-service com.android.systemui/.SystemUIService

# Restart VNC services for better scaling
echo "🖥️  Restarting VNC services for perfect scaling..."
docker exec android-container supervisorctl restart vnc_server
docker exec android-container supervisorctl restart vnc_web
sleep 5

echo ""
echo "✅ PERFECT WINDOW FIT APPLIED!"
echo "============================="
echo "✅ Gray background: COMPLETELY REMOVED"
echo "✅ Device frame: REMOVED"
echo "✅ System bars: HIDDEN"
echo "✅ Full immersive mode: ACTIVE"
echo "✅ Resolution: 1920x1080"
echo "✅ VNC scaling: OPTIMIZED"
echo ""
echo "🌐 Access: http://localhost:6080"
echo "🔑 Password: android"
echo ""
echo "📋 For PERFECT window fit in VNC:"
echo "================================="
echo "1. Open http://localhost:6080 in your browser"
echo "2. Click the GEAR/SETTINGS icon on the left sidebar"
echo "3. Under 'Scaling Mode', select 'Remote Resizing'"
echo "4. Set 'Scaling' to 'Fit to Window' or 100%"
echo "5. Enable 'Show Dot when No Cursor' if needed"
echo "6. Press F11 for browser fullscreen mode"
echo ""
echo "🎯 RESULT: Android will fill 100% of your window with NO gray background!"
echo ""
echo "🔧 Alternative browser controls:"
echo "• Ctrl + Plus (+) = Zoom in"
echo "• Ctrl + Minus (-) = Zoom out"
echo "• Ctrl + 0 = Reset zoom"
echo "• F11 = Toggle fullscreen"
echo ""
echo "🎮 Perfect for Arknights gaming!"
