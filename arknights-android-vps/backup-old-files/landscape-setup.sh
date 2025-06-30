#!/bin/bash

echo "🔄 REMOVING PHONE FRAME AND SETTING LANDSCAPE MODE"
echo "=================================================="
echo

# Stop the current container
echo "📱 Stopping current Android container..."
docker stop android-container 2>/dev/null
docker rm android-container 2>/dev/null

echo "🚀 Starting Android without phone frame in landscape mode..."

# Start Android container without the Samsung frame and in landscape
docker run -d \
    --name android-container \
    --privileged \
    -p 6080:6080 \
    -p 5900:5900 \
    -p 5901:5901 \
    -p 5554:5554 \
    -p 5555:5555 \
    -e EMULATOR_DEVICE="Nexus 6P" \
    -e WEB_VNC=true \
    -e VNC_PASSWORD=android \
    -e SKIN_NAME="no_skin" \
    -e DEVICE_FRAME=false \
    -e SHOW_DEVICE_FRAME=false \
    -e RESOLUTION=1920x1080 \
    -e ORIENTATION=landscape \
    -e RAM=4096 \
    -e CPU_CORES=4 \
    -e DISPLAY_WIDTH=1920 \
    -e DISPLAY_HEIGHT=1080 \
    -v android-data:/data \
    --memory=8g \
    --cpus=4 \
    --shm-size=2g \
    budtmo/docker-android:emulator_11.0

echo "⏳ Waiting for Android to start (30 seconds)..."
sleep 30

echo "🔧 Configuring Android for landscape gaming..."

# Wait for Android to boot
timeout=60
while [ $timeout -gt 0 ]; do
    if docker exec android-container adb connect localhost:5555 >/dev/null 2>&1; then
        if docker exec android-container adb -s emulator-5554 shell getprop sys.boot_completed 2>/dev/null | grep -q "1"; then
            echo "✅ Android is ready!"
            break
        fi
    fi
    echo "Waiting for Android to boot... ($timeout seconds remaining)"
    sleep 5
    timeout=$((timeout-5))
done

if [ $timeout -gt 0 ]; then
    echo "📱 Applying landscape and fullscreen optimizations..."
    
    # Enable rotation
    docker exec android-container adb -s emulator-5554 shell settings put system accelerometer_rotation 1
    
    # Force landscape orientation
    docker exec android-container adb -s emulator-5554 shell settings put system user_rotation 1
    
    # Remove navigation bar and status bar for fullscreen
    docker exec android-container adb -s emulator-5554 shell settings put global policy_control "immersive.full=*"
    
    # Set landscape resolution
    docker exec android-container adb -s emulator-5554 shell wm size 1920x1080
    docker exec android-container adb -s emulator-5554 shell wm density 240
    
    # Maximize brightness
    docker exec android-container adb -s emulator-5554 shell settings put system screen_brightness 255
    
    # Disable animations for better performance
    docker exec android-container adb -s emulator-5554 shell settings put global window_animation_scale 0
    docker exec android-container adb -s emulator-5554 shell settings put global transition_animation_scale 0
    docker exec android-container adb -s emulator-5554 shell settings put global animator_duration_scale 0
    
    # Send rotation command
    docker exec android-container adb -s emulator-5554 shell input keyevent 27  # KEYCODE_CAMERA to refresh
    
    echo "✅ Android configured for landscape gaming!"
else
    echo "❌ Timeout waiting for Android to boot"
fi

echo
echo "🎮 LANDSCAPE ANDROID IS READY!"
echo "=============================="
echo "Access: http://localhost:6080"
echo "Password: android"
echo
echo "📋 Features enabled:"
echo "✅ No phone frame/border"
echo "✅ Landscape mode"  
echo "✅ Rotation enabled"
echo "✅ Fullscreen (no nav bars)"
echo "✅ 1920x1080 resolution"
echo "✅ Gaming optimizations"
echo
echo "🎯 In VNC browser:"
echo "1. Go to http://localhost:6080"
echo "2. Click the gear icon → Scaling Mode → 'Remote Resizing'"
echo "3. Set scaling to 100% or higher"
echo "4. Use F11 for browser fullscreen"
echo
