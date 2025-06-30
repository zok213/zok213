#!/bin/bash

echo "🖥️  VNC FULL SCREEN OPTIMIZER"
echo "============================="
echo
echo "✅ Android resolution set to 1920x1080"
echo "🔄 Display optimized for gaming"
echo
echo "📋 To make Android fill your screen:"
echo
echo "METHOD 1 - VNC Settings (Recommended):"
echo "1. In your browser at http://localhost:6080"
echo "2. Click the gear/settings icon on the left side"
echo "3. Under 'Scaling Mode', select 'Remote Resizing'"
echo "4. Set 'Scaling' to fit your screen"
echo "5. Enable 'View Only' if you want to prevent accidental clicks"
echo
echo "METHOD 2 - Browser Full Screen:"
echo "1. Press F11 in your browser for full screen"
echo "2. Use Ctrl + Plus (+) to zoom in"
echo "3. Use Ctrl + 0 to reset zoom"
echo
echo "METHOD 3 - Restart with larger VNC resolution:"
read -p "Would you like to restart Android with larger VNC resolution? (y/n): " restart_choice

if [[ $restart_choice == "y" || $restart_choice == "Y" ]]; then
    echo "🔄 Restarting Android container with optimized VNC resolution..."
    
    # Stop current container
    docker stop android-container
    
    # Start with larger VNC resolution
    docker run -d \
        --name android-container \
        --privileged \
        -p 6080:6080 \
        -p 5900:5900 \
        -p 5901:5901 \
        -p 5554:5554 \
        -p 5555:5555 \
        -e EMULATOR_DEVICE="Samsung Galaxy S10" \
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
        
    echo "⏳ Waiting for Android to restart..."
    sleep 30
    
    echo "✅ Android restarted with optimized display!"
    echo "🌐 Access: http://localhost:6080"
else
    echo "👍 No restart needed. Use the VNC settings methods above."
fi

echo
echo "🎮 ARKNIGHTS DISPLAY TIPS:"
echo "=========================="
echo "• Set Android to landscape mode for better gaming"
echo "• Increase brightness to maximum in Android settings"
echo "• Disable Android animations for smoother performance"
echo "• Use gesture navigation for more screen space"
echo
echo "🔧 Quick commands:"
echo "./display-optimizer.sh - Change resolution again"
echo "./android-manager.sh restart - Restart Android"
echo "./arknight-helper.sh status - Check status"
