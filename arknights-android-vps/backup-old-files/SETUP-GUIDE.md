# 🎮 Arknights on VPS - Complete Setup Guide

## ✅ Installation Complete!

Your Android emulator is now running successfully on your VPS. Here's everything you need to know:

## 🖥️ Access Methods

### Option 1: Web VNC (Recommended - No additional software needed)
- **URL**: http://localhost:6080
- **Password**: android
- Simply open this URL in your web browser to access the Android interface

### Option 2: VNC Client
- **Server**: localhost:5901
- **Password**: android
- Install any VNC client (TigerVNC, RealVNC, etc.) and connect

## 🎯 Next Steps to Play Arknights

### 1. Access Android Interface
```bash
# Open in browser or connect via VNC to:
http://localhost:6080
```

### 2. Download Arknights APK
You'll need to download the Arknights APK file. Options:
- **APKPure**: https://apkpure.com/arknights/com.hypergryph.arknights
- **QooApp**: https://apps.qoo-app.com/en/app/6393
- **Official sources** for your region

### 3. Install and Optimize
```bash
# Run optimization script
./setup-arknights.sh

# Or manually install APK via ADB:
sudo apt install android-tools-adb
adb connect localhost:5555
adb install arknights.apk
```

## 🔧 Container Management

### Basic Commands
```bash
# Check status
./android-manager.sh status

# Start container
./android-manager.sh start

# Stop container
./android-manager.sh stop

# Restart container
./android-manager.sh restart

# View logs
./android-manager.sh logs

# Clean up
./android-manager.sh clean
```

### Optimization Script
```bash
# Run the Arknights optimization script
./setup-arknights.sh
```

## 🖥️ Display Optimization for Perfect Window Fit

### ✅ FIXED: Remove Gray Background & Perfect Window Fit

The Android emulator has been completely optimized to remove the gray background and make Android fill your entire window perfectly.

#### ✅ What's Been Fixed:
- **Gray Background**: COMPLETELY REMOVED
- **Device Frame**: REMOVED 
- **Window Fit**: Android fills 100% of the window
- **System Bars**: Hidden in immersive mode
- **Resolution**: Optimized to 1920x1080
- **VNC Scaling**: Properly configured

#### Method 1: Use the Perfect Fit Script (Recommended)
```bash
# Apply perfect window fit optimizations
./perfect-fit.sh
```

#### Method 2: VNC Settings for Best Experience
```
1. Open http://localhost:6080 in your browser
2. Click the gear/settings icon on the left sidebar of VNC
3. Under 'Scaling Mode', select 'Remote Resizing'
4. Set 'Scaling' to 'Fit to Window' or 100%
5. Press F11 for browser fullscreen mode
```

#### Method 3: Change Android Resolution if Needed
```bash
# Run the improved display optimizer
./display-optimizer.sh

# Choose from optimized resolutions:
# 1. 1920x1080 (Full HD) - Recommended, no gray background
# 2. 1600x900 (HD+) - Good balance  
# 3. 1280x720 (HD) - Lower resource usage
```

#### Method 4: Browser Controls for Fine-Tuning
```
- Press F11 for browser full screen
- Use Ctrl + Plus (+) to zoom in
- Use Ctrl + Minus (-) to zoom out
- Use Ctrl + 0 to reset zoom
```

### Gaming Display Optimizations Applied
✅ **Gray Background**: COMPLETELY REMOVED  
✅ **Resolution**: Set to 1920x1080 for optimal gaming  
✅ **Window Fit**: Android fills 100% of the window  
✅ **Device Frame**: REMOVED  
✅ **Brightness**: Maximum for better visibility  
✅ **Rotation**: Enabled for landscape gaming  
✅ **Immersive Mode**: Full screen without any system bars  
✅ **Density**: Optimized for gaming UI elements  
✅ **VNC Scaling**: Properly configured for perfect fit  

## 📊 Current System Status

✅ **Docker**: Running  
✅ **Android Container**: Running (android-container)  
✅ **VNC Server**: Active on port 6080  
✅ **ADB Interface**: Active on port 5555  
✅ **Performance**: Good (15GB RAM, decent CPU)  

## 🎮 Gaming Optimizations Applied

- **Hardware acceleration**: Enabled
- **Memory allocation**: 4GB RAM
- **CPU cores**: 4 dedicated cores
- **Graphics**: Software rendering optimized for gaming
- **Network**: Bridge mode for stable connection
- **Storage**: 8GB allocated for apps/games

## 🔍 Troubleshooting

### Container won't start
```bash
sudo service docker restart
./android-manager.sh clean
./android-manager.sh start
```

### Can't connect via VNC
- Check if ports 6080 and 5901 are open
- Ensure container is running: `docker ps`
- Try restarting: `./android-manager.sh restart`

### Performance issues
- Increase allocated resources in run-android.sh
- Run optimization script: `./setup-arknights.sh`
- Close unnecessary applications

### ADB connection issues
```bash
adb kill-server
adb start-server
adb connect localhost:5555
```

## 🌐 Remote Access Setup

If you need to access this from outside your VPS:

### SSH Tunnel (Secure)
```bash
# From your local machine:
ssh -L 6080:localhost:6080 -L 5901:localhost:5901 username@your-vps-ip
```

### Firewall Configuration (Less secure)
```bash
# Open ports (only if necessary and with proper security)
sudo ufw allow 6080
sudo ufw allow 5901
```

## 📝 File Structure

```
/workspaces/zok213/
├── android-manager.sh      # Container management
├── check-android-status.sh # Status checker
├── run-android.sh         # Main Android launcher
├── setup-arknights.sh     # Game optimization
├── arknight-helper.sh     # Original script
└── README.md             # This guide
```

## 🎯 Ready to Play!

1. **Open VNC**: Go to http://localhost:6080 in your browser
2. **Wait for Android**: Let the system fully boot (1-2 minutes)
3. **Download Arknights**: Get the APK from a trusted source
4. **Install**: Use the setup script or manual ADB installation
5. **Optimize**: Run `./setup-arknights.sh` for best performance
6. **Enjoy**: Launch Arknights and start playing!

## 💡 Pro Tips

- **Performance**: Close unused apps in Android to free up resources
- **Stability**: Use Web VNC for most stable connection
- **Updates**: Keep the APK updated for latest features
- **Backup**: Save game progress via in-game account linking
- **Network**: Stable internet connection recommended for online features

---
**Setup completed successfully! 🎉**  
Your VPS is now ready to run Arknights smoothly.
