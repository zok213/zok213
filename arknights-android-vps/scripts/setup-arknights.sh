#!/bin/bash

echo "🎮 ARKNIGHTS SETUP & OPTIMIZATION"
echo "================================="
echo

# Check if Android container is running
if ! docker ps | grep -q "android-container"; then
    echo "❌ Android container is not running!"
    echo "Please run ./start-arknights.sh first"
    exit 1
fi

# Function to optimize Android for gaming
optimize_android() {
    echo "🔧 Applying Android optimizations for Arknights..."
    
    # Wait for Android to boot if not ready
    timeout=30
    while [ $timeout -gt 0 ]; do
        if docker exec android-container adb -s emulator-5554 shell getprop sys.boot_completed 2>/dev/null | grep -q "1"; then
            echo "✅ Android is ready!"
            break
        fi
        echo "Waiting for Android... ($timeout seconds remaining)"
        sleep 5
        timeout=$((timeout-5))
    done
    
    if [ $timeout -le 0 ]; then
        echo "❌ Timeout waiting for Android to boot"
        return 1
    fi
    
    echo "🎮 Applying gaming optimizations..."
    
    # Performance optimizations
    docker exec android-container adb -s emulator-5554 shell settings put global development_settings_enabled 1
    docker exec android-container adb -s emulator-5554 shell settings put system accelerometer_rotation 1
    
    # Gaming display settings
    docker exec android-container adb -s emulator-5554 shell settings put system user_rotation 1
    docker exec android-container adb -s emulator-5554 shell settings put global policy_control "immersive.full=*"
    docker exec android-container adb -s emulator-5554 shell wm size 1920x1080
    docker exec android-container adb -s emulator-5554 shell wm density 240
    
    # Disable animations for better performance
    docker exec android-container adb -s emulator-5554 shell settings put global window_animation_scale 0.0
    docker exec android-container adb -s emulator-5554 shell settings put global transition_animation_scale 0.0
    docker exec android-container adb -s emulator-5554 shell settings put global animator_duration_scale 0.0
    
    # Performance mode
    docker exec android-container adb -s emulator-5554 shell settings put global low_power 0
    docker exec android-container adb -s emulator-5554 shell settings put system screen_brightness 255
    
    # Apply changes
    docker exec android-container adb -s emulator-5554 shell input keyevent KEYCODE_HOME
    
    echo "✅ Gaming optimizations applied!"
}

# Function to install Arknights
install_arknights() {
    echo "📱 Installing Arknights..."
    
    if [ ! -f "arknights.apk" ]; then
        echo "❌ arknights.apk not found in current directory"
        echo
        echo "Download Arknights APK from:"
        echo "- APKPure: https://apkpure.com/arknights/com.hypergryph.arknights"
        echo "- QooApp: https://apps.qoo-app.com/en/app/6393"
        echo
        echo "Then place the APK file in this directory and run this script again."
        return 1
    fi
    
    echo "📦 Installing Arknights APK..."
    docker exec android-container adb -s emulator-5554 install arknights.apk
    
    if [ $? -eq 0 ]; then
        echo "✅ Arknights installed successfully!"
        echo "🎮 You can now launch Arknights from the Android home screen"
    else
        echo "❌ Failed to install Arknights"
        return 1
    fi
}

# Function to show display optimization tips
display_tips() {
    echo "🖥️  DISPLAY OPTIMIZATION TIPS"
    echo "============================"
    echo
    echo "To make Android fill your screen:"
    echo
    echo "1. VNC Settings (Recommended):"
    echo "   - Go to http://localhost:6080"
    echo "   - Click gear icon → Scaling Mode → 'Remote Resizing'"
    echo "   - Set scaling to 100% or higher"
    echo
    echo "2. Browser Controls:"
    echo "   - Press F11 for fullscreen"
    echo "   - Use Ctrl + Plus (+) to zoom in"
    echo
    echo "3. Android Settings:"
    echo "   - Rotate device to landscape"
    echo "   - Hide navigation bars for gaming"
    echo "   - Set display size to Large"
}

# Main menu
show_menu() {
    echo
    echo "=== ARKNIGHTS SETUP OPTIONS ==="
    echo "1. Optimize Android for gaming"
    echo "2. Install Arknights (requires APK file)"
    echo "3. Display optimization tips"
    echo "4. Check ADB connection"
    echo "5. Launch Android settings"
    echo "6. Exit"
    echo
    read -p "Choose an option (1-6): " choice
    
    case $choice in
        1) optimize_android ;;
        2) install_arknights ;;
        3) display_tips ;;
        4) 
            echo "🔌 Testing ADB connection..."
            docker exec android-container adb -s emulator-5554 devices
            ;;
        5) 
            echo "🔧 Launching Android settings..."
            docker exec android-container adb -s emulator-5554 shell am start -a android.settings.SETTINGS
            ;;
        6) exit 0 ;;
        *) echo "❌ Invalid option" ;;
    esac
}

# Main loop
while true; do
    show_menu
    echo
    read -p "Press Enter to continue or Ctrl+C to exit..."
done
