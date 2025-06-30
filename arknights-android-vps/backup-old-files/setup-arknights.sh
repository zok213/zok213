#!/bin/bash

echo "=== Arknights Optimization Script ==="
echo

# Function to optimize Android container for gaming
optimize_android() {
    echo "🔧 Applying Android optimizations for Arknights..."
    
    # Connect to Android via ADB
    if ! command -v adb &> /dev/null; then
        echo "📦 Installing ADB tools..."
        sudo apt update && sudo apt install -y android-tools-adb android-tools-fastboot
    fi
    
    # Wait for Android to boot
    echo "⏳ Waiting for Android to boot..."
    timeout=60
    while [ $timeout -gt 0 ]; do
        if adb connect localhost:5555 >/dev/null 2>&1; then
            if adb shell getprop sys.boot_completed 2>/dev/null | grep -q "1"; then
                echo "✅ Android is ready!"
                break
            fi
        fi
        echo "Waiting... ($timeout seconds remaining)"
        sleep 5
        timeout=$((timeout-5))
    done
    
    if [ $timeout -le 0 ]; then
        echo "❌ Timeout waiting for Android to boot"
        return 1
    fi
    
    echo "🎮 Applying gaming optimizations..."
    
    # Performance optimizations
    adb shell settings put global development_settings_enabled 1
    adb shell settings put global adb_enabled 1
    adb shell settings put system accelerometer_rotation 0
    
    # Disable animations for better performance
    adb shell settings put global window_animation_scale 0.0
    adb shell settings put global transition_animation_scale 0.0
    adb shell settings put global animator_duration_scale 0.0
    
    # Set performance mode
    adb shell settings put global low_power 0
    adb shell settings put system screen_brightness 255
    
    # Memory optimizations
    adb shell am kill-all
    adb shell am force-stop com.android.systemui
    adb shell am start com.android.systemui/.SystemUIService
    
    echo "✅ Optimizations applied!"
}

# Function to install Arknights
install_arknights() {
    echo "📱 Installing Arknights..."
    
    # Download Arknights APK (you'll need to provide the APK file)
    if [ ! -f "arknights.apk" ]; then
        echo "❌ arknights.apk not found in current directory"
        echo "Please download Arknights APK and place it in this directory"
        echo "You can download from:"
        echo "- APKPure: https://apkpure.com/arknights/com.hypergryph.arknights"
        echo "- QooApp: https://apps.qoo-app.com/en/app/6393"
        return 1
    fi
    
    echo "📦 Installing Arknights APK..."
    adb install arknights.apk
    
    if [ $? -eq 0 ]; then
        echo "✅ Arknights installed successfully!"
        echo "🎮 You can now launch Arknights from the Android home screen"
    else
        echo "❌ Failed to install Arknights"
        return 1
    fi
}

# Function to setup Google Play Services (if needed)
setup_gapps() {
    echo "📱 Setting up Google Play Services..."
    
    # Download and install Google Play Services APKs
    echo "Note: For full Google Play Services, you may need to:"
    echo "1. Download Google Play Services APK"
    echo "2. Download Google Play Store APK"
    echo "3. Install them manually via ADB"
    
    # This is a simplified version - full implementation would require specific APKs
    echo "⚠️  For now, try installing Arknights directly via APK"
}

# Main menu
show_menu() {
    echo
    echo "=== Arknights Setup Options ==="
    echo "1. Optimize Android for gaming"
    echo "2. Install Arknights (requires APK file)"
    echo "3. Setup Google Play Services"
    echo "4. Check ADB connection"
    echo "5. Launch Android settings"
    echo "6. Exit"
    echo
    read -p "Choose an option (1-6): " choice
    
    case $choice in
        1) optimize_android ;;
        2) install_arknights ;;
        3) setup_gapps ;;
        4) 
            echo "🔌 Testing ADB connection..."
            adb connect localhost:5555
            adb devices
            ;;
        5) 
            echo "🔧 Launching Android settings..."
            adb shell am start -a android.settings.SETTINGS
            ;;
        6) exit 0 ;;
        *) echo "❌ Invalid option" ;;
    esac
}

# Check if Android container is running
if ! docker ps | grep -q "android-container"; then
    echo "❌ Android container is not running!"
    echo "Please run ./run-android.sh first"
    exit 1
fi

# Main loop
while true; do
    show_menu
    echo
    read -p "Press Enter to continue or Ctrl+C to exit..."
done
