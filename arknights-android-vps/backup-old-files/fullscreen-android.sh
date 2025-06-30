#!/bin/bash

echo "🎯 CREATING FULLSCREEN ANDROID (NO DEVICE FRAME)"
echo "==============================================="
echo

# Use a different Docker image that supports frameless mode
echo "🚀 Starting fullscreen Android emulator..."

docker run -d \
    --name android-container \
    --privileged \
    -p 6080:6080 \
    -p 5554:5554 \
    -p 5555:5555 \
    -e DEVICE="Samsung Galaxy S10" \
    -e WEB_VNC=true \
    -e NOVNC=true \
    -e VNC_PASSWORD=android \
    -e EMULATOR_ARGS="-no-skin -no-frame -gpu swiftshader_indirect -memory 4096 -partition-size 8192" \
    -e ANDROID_ARCH=x86_64 \
    -e ANDROID_API_LEVEL=30 \
    -e TARGET_PLATFORM=google_apis \
    --shm-size=2g \
    --memory=8g \
    --cpus=4 \
    budtmo/docker-android:emulator_11.0

echo "⏳ Waiting for Android to start (this takes about 2 minutes)..."
sleep 60

# Check if container started
if docker ps | grep -q android-container; then
    echo "✅ Container started successfully!"
    
    # Wait for Android to boot
    echo "🔄 Waiting for Android system to boot completely..."
    timeout=120
    while [ $timeout -gt 0 ]; do
        boot_completed=$(docker exec android-container adb shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')
        if [ "$boot_completed" = "1" ]; then
            echo "✅ Android fully booted!"
            break
        fi
        echo "Still booting... ($timeout seconds remaining)"
        sleep 10
        timeout=$((timeout-10))
    done
    
    if [ $timeout -gt 0 ]; then
        echo "🔧 Applying frameless display settings..."
        
        # Connect ADB
        docker exec android-container adb connect localhost:5554
        
        # Set fullscreen resolution
        docker exec android-container adb shell wm size 1920x1080
        docker exec android-container adb shell wm density 240
        
        # Enable immersive fullscreen mode
        docker exec android-container adb shell settings put global policy_control "immersive.full=*"
        
        # Hide navigation bar
        docker exec android-container adb shell settings put secure navigation_mode 2
        
        # Maximize brightness
        docker exec android-container adb shell settings put system screen_brightness 255
        
        # Enable rotation
        docker exec android-container adb shell settings put system accelerometer_rotation 1
        
        echo "✅ Fullscreen settings applied!"
    fi
else
    echo "❌ Failed to start container"
    docker logs android-container
    exit 1
fi

echo
echo "🎮 FULLSCREEN ANDROID IS READY!"
echo "=============================="
echo "Access: http://localhost:6080"
echo "Password: android"
echo
echo "📋 To maximize the screen in VNC:"
echo "1. Open http://localhost:6080 in browser"
echo "2. Click the settings/gear icon"
echo "3. Set 'Scaling Mode' to 'Remote Resizing'"
echo "4. Set 'Scaling' to 'Fit to Window'"
echo "5. Press F11 for browser fullscreen"
echo
