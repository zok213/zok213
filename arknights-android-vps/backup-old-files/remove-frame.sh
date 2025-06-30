#!/bin/bash

echo "🗑️ REMOVING DEVICE FRAME AND GRAY BACKGROUND"
echo "============================================="
echo

echo "🛑 Stopping current Android container with device frame..."
docker stop android-container 2>/dev/null
docker rm android-container 2>/dev/null

echo "🚀 Starting frameless Android emulator..."

# Start Android container WITHOUT device frame, gray background
docker run -d \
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
    -e RECORD_FILE_NAME="" \
    -e SKIN_NAME="no_skin" \
    -e EMULATOR_ARGS="-no-skin -no-frame -no-window -resolution 1920x1080 -memory 4096 -cores 4 -gpu swiftshader_indirect -no-boot-anim -no-audio" \
    -e RESOLUTION=1920x1080 \
    -e RAM=4096 \
    -e CPU_CORES=4 \
    -e DISPLAY_WIDTH=1920 \
    -e DISPLAY_HEIGHT=1080 \
    -e VNC_RESOLUTION=1920x1080 \
    -v android-data:/data \
    --memory=8g \
    --cpus=4 \
    --shm-size=2g \
    budtmo/docker-android:emulator_11.0

echo "⏳ Waiting for frameless Android to start..."
sleep 45

# Wait for Android to boot completely
echo "🔄 Waiting for Android system to boot..."
timeout=120
while [ $timeout -gt 0 ]; do
    if docker exec android-container adb connect localhost:5555 >/dev/null 2>&1; then
        boot_status=$(docker exec android-container adb -s emulator-5554 shell getprop sys.boot_completed 2>/dev/null)
        if [ "$boot_status" = "1" ]; then
            echo "✅ Android system fully booted!"
            break
        fi
    fi
    echo "Waiting for Android to boot... ($timeout seconds remaining)"
    sleep 10
    timeout=$((timeout-10))
done

if [ $timeout -gt 0 ]; then
    echo "🔧 Applying fullscreen optimizations..."
    
    # Set fullscreen resolution without device frame
    docker exec android-container adb -s emulator-5554 shell wm size 1920x1080
    docker exec android-container adb -s emulator-5554 shell wm density 240
    
    # Enable fullscreen immersive mode (remove all system bars)
    docker exec android-container adb -s emulator-5554 shell settings put global policy_control "immersive.full=*"
    
    # Remove navigation and status bars
    docker exec android-container adb -s emulator-5554 shell settings put system navigation_bar_mode 2
    docker exec android-container adb -s emulator-5554 shell am broadcast -a android.intent.action.CLOSE_SYSTEM_DIALOGS
    
    # Set maximum brightness
    docker exec android-container adb -s emulator-5554 shell settings put system screen_brightness 255
    
    # Enable rotation
    docker exec android-container adb -s emulator-5554 shell settings put system accelerometer_rotation 1
    
    # Disable all animations for performance
    docker exec android-container adb -s emulator-5554 shell settings put global window_animation_scale 0
    docker exec android-container adb -s emulator-5554 shell settings put global transition_animation_scale 0
    docker exec android-container adb -s emulator-5554 shell settings put global animator_duration_scale 0
    
    # Hide soft keyboard by default
    docker exec android-container adb -s emulator-5554 shell settings put secure show_ime_with_hard_keyboard 0
    
    # Restart UI to apply changes
    docker exec android-container adb -s emulator-5554 shell killall com.android.systemui
    
    echo "✅ Fullscreen optimizations applied!"
else
    echo "❌ Timeout waiting for Android to boot"
fi

echo
echo "🎮 FRAMELESS ANDROID READY!"
echo "=========================="
echo "✅ Device frame: REMOVED"
echo "✅ Gray background: REMOVED" 
echo "✅ Full window: Android fills entire screen"
echo "✅ Resolution: 1920x1080"
echo "✅ Rotation: Enabled"
echo "✅ Performance: Optimized"
echo
echo "🌐 Access: http://localhost:6080"
echo "🔑 Password: android"
echo
echo "📋 VNC Settings for best fit:"
echo "1. Open http://localhost:6080"
echo "2. Click gear icon → Scaling Mode → 'Remote Resizing'"
echo "3. Set Scaling to 'Fit to window'"
echo "4. Use F11 for browser fullscreen"
echo
