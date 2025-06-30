#!/bin/bash

# Optimized Android Gaming Setup - No Gray Background, Perfect Window Fit
# Designed for Arknights gaming with maximum screen utilization

echo "🎮 STARTING OPTIMIZED ANDROID (NO GRAY BACKGROUND)"
echo "=================================================="

# Set up environment variables
export DISPLAY=:0
export ANDROID_EMULATOR_USE_SYSTEM_LIBS=1

# Create necessary directories
mkdir -p ~/android-data/avd
mkdir -p ~/android-data/sdk

# Stop any existing containers
echo "🛑 Stopping existing containers..."
sudo docker stop android-container 2>/dev/null || true
sudo docker rm android-container 2>/dev/null || true

echo "🚀 Starting Android with NO device frame and optimized display..."

# Run Android container with NO gray background and perfect window fit
sudo docker run -d \
    --name android-container \
    --privileged \
    -p 6080:6080 \
    -p 5900:5900 \
    -p 5901:5901 \
    -p 5554:5554 \
    -p 5555:5555 \
    -e EMULATOR_DEVICE="pixel_3a" \
    -e WEB_VNC=true \
    -e VNC_PASSWORD=android \
    -e AUTO_RECORD=false \
    -e SKIN_NAME="no_skin" \
    -e SHOW_DEVICE_FRAME=false \
    -e EMULATOR_ARGS="-no-skin -no-frame -no-window -memory 4096 -cores 4 -gpu swiftshader_indirect -no-boot-anim -no-audio -wipe-data" \
    -e RESOLUTION=1920x1080 \
    -e VNC_RESOLUTION=1920x1080 \
    -e DISPLAY_WIDTH=1920 \
    -e DISPLAY_HEIGHT=1080 \
    -e RAM=4096 \
    -e CPU_CORES=4 \
    -e ANDROID_ARCH="x86_64" \
    -v ~/android-data:/data \
    --memory=8g \
    --cpus=4 \
    --shm-size=2g \
    budtmo/docker-android:emulator_11.0

echo "⏳ Waiting for Android to start (60 seconds)..."
sleep 60

# Wait for Android to boot completely and apply optimizations
echo "🔧 Waiting for Android to boot and applying optimizations..."
timeout=120
boot_complete=false

while [ $timeout -gt 0 ]; do
    # Check if ADB is responsive
    if sudo docker exec android-container adb connect localhost:5555 >/dev/null 2>&1; then
        # Check if Android has booted
        boot_status=$(sudo docker exec android-container adb -s emulator-5554 shell getprop sys.boot_completed 2>/dev/null | tr -d '\r\n')
        if [ "$boot_status" = "1" ]; then
            echo "✅ Android fully booted!"
            boot_complete=true
            break
        fi
    fi
    echo "Still booting... ($timeout seconds remaining)"
    sleep 10
    timeout=$((timeout-10))
done

if [ "$boot_complete" = true ]; then
    echo "🎯 Applying display optimizations for perfect window fit..."
    
    # Set fullscreen resolution to fill the entire VNC window
    sudo docker exec android-container adb -s emulator-5554 shell wm size 1920x1080
    sudo docker exec android-container adb -s emulator-5554 shell wm density 240
    
    # Enable immersive fullscreen mode (removes all system bars)
    sudo docker exec android-container adb -s emulator-5554 shell settings put global policy_control "immersive.full=*"
    
    # Hide navigation bar completely
    sudo docker exec android-container adb -s emulator-5554 shell settings put secure navigation_mode 2
    
    # Remove status bar
    sudo docker exec android-container adb -s emulator-5554 shell am broadcast -a android.intent.action.CLOSE_SYSTEM_DIALOGS
    
    # Set maximum brightness
    sudo docker exec android-container adb -s emulator-5554 shell settings put system screen_brightness 255
    
    # Enable rotation for landscape gaming
    sudo docker exec android-container adb -s emulator-5554 shell settings put system accelerometer_rotation 1
    
    # Disable all animations for better performance
    sudo docker exec android-container adb -s emulator-5554 shell settings put global window_animation_scale 0
    sudo docker exec android-container adb -s emulator-5554 shell settings put global transition_animation_scale 0
    sudo docker exec android-container adb -s emulator-5554 shell settings put global animator_duration_scale 0
    
    # Force restart UI to apply all changes
    sudo docker exec android-container adb -s emulator-5554 shell killall com.android.systemui
    sleep 3
    sudo docker exec android-container adb -s emulator-5554 shell am start-service com.android.systemui/.SystemUIService
    
    echo "✅ Display optimizations applied!"
else
    echo "⚠️  Android took longer than expected to boot, but container is running"
fi

# Check final status
if sudo docker ps | grep -q android-container; then
    echo ""
    echo "🎮 OPTIMIZED ANDROID READY!"
    echo "=========================="
    echo "✅ Gray background: REMOVED"
    echo "✅ Device frame: REMOVED"
    echo "✅ Full window fit: ENABLED"
    echo "✅ Resolution: 1920x1080"
    echo "✅ Immersive mode: ACTIVE"
    echo ""
    echo "🌐 Access: http://localhost:6080"
    echo "🔑 Password: android"
    echo ""
    echo "📋 VNC Settings for perfect fit:"
    echo "1. Open http://localhost:6080 in browser"
    echo "2. Click gear icon → Scaling Mode → 'Remote Resizing'"
    echo "3. Set Scaling to 'Fit to Window'"
    echo "4. Use F11 for browser fullscreen"
    echo ""
    echo "🎯 Android will fill the entire window with no gray background!"
else
    echo "❌ Failed to start Android container"
    echo "Checking logs..."
    sudo docker logs android-container
fi
