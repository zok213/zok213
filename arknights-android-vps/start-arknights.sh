#!/bin/bash

echo "🎮 ARKNIGHTS ANDROID VPS - MAIN LAUNCHER"
echo "========================================"
echo

# Stop any existing containers
echo "🧹 Cleaning up existing containers..."
docker stop android-container 2>/dev/null
docker rm android-container 2>/dev/null

echo "🚀 Starting optimized Android container for Arknights..."

# Create volume for persistence
docker volume create android-data 2>/dev/null

# Start Android container with landscape orientation and no device frame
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
    -e RESOLUTION=1920x1080 \
    -e RAM=4096 \
    -e CPU_CORES=4 \
    -e DISPLAY_WIDTH=1920 \
    -e DISPLAY_HEIGHT=1080 \
    -v android-data:/data \
    --memory=8g \
    --cpus=4 \
    --shm-size=2g \
    budtmo/docker-android:emulator_11.0

if [ $? -eq 0 ]; then
    echo "✅ Android container started successfully!"
    echo "⏳ Waiting for Android to boot (this may take 2-3 minutes)..."
    
    # Wait for container to be ready
    sleep 30
    
    # Wait for Android to boot
    timeout=120
    while [ $timeout -gt 0 ]; do
        if docker exec android-container adb connect localhost:5555 >/dev/null 2>&1; then
            if docker exec android-container adb -s emulator-5554 shell getprop sys.boot_completed 2>/dev/null | grep -q "1"; then
                echo "✅ Android is fully booted!"
                break
            fi
        fi
        echo "Waiting for Android to boot... ($timeout seconds remaining)"
        sleep 10
        timeout=$((timeout-10))
    done
    
    if [ $timeout -gt 0 ]; then
        echo "🔧 Applying gaming optimizations..."
        
        # Enable rotation
        docker exec android-container adb -s emulator-5554 shell settings put system accelerometer_rotation 1
        
        # Set landscape orientation as default
        docker exec android-container adb -s emulator-5554 shell settings put system user_rotation 1
        
        # Remove navigation and status bars for fullscreen gaming
        docker exec android-container adb -s emulator-5554 shell settings put global policy_control "immersive.full=*"
        
        # Set optimal resolution for gaming
        docker exec android-container adb -s emulator-5554 shell wm size 1920x1080
        docker exec android-container adb -s emulator-5554 shell wm density 240
        
        # Gaming performance optimizations
        docker exec android-container adb -s emulator-5554 shell settings put system screen_brightness 255
        docker exec android-container adb -s emulator-5554 shell settings put global window_animation_scale 0
        docker exec android-container adb -s emulator-5554 shell settings put global transition_animation_scale 0
        docker exec android-container adb -s emulator-5554 shell settings put global animator_duration_scale 0
        
        # Apply changes
        docker exec android-container adb -s emulator-5554 shell input keyevent KEYCODE_HOME
        
        echo "✅ Gaming optimizations applied!"
    else
        echo "⚠️  Android boot timeout, but container is running"
    fi
    
    echo
    echo "🎮 ARKNIGHTS ANDROID IS READY!"
    echo "============================="
    echo "🌐 VNC Web Access: http://localhost:6080"
    echo "🔐 Password: android"
    echo
    echo "📋 Features:"
    echo "✅ Android 11 emulator"
    echo "✅ Landscape mode enabled"
    echo "✅ Rotation capability"
    echo "✅ Fullscreen gaming (no nav bars)"
    echo "✅ 1920x1080 resolution"
    echo "✅ 4GB RAM + 4 CPU cores"
    echo
    echo "🎯 Next steps:"
    echo "1. Open http://localhost:6080 in your browser"
    echo "2. In VNC: Gear icon → Scaling Mode → 'Remote Resizing'"
    echo "3. Download and install Arknights APK"
    echo "4. Enjoy gaming!"
    
else
    echo "❌ Failed to start Android container"
    exit 1
fi
