# 🎮 Arknights on VPS - Complete Setup

A complete solution to run Arknights smoothly on your VPS using Docker and Android emulation.

## ✅ Features

- **Android 11 Emulator** in Docker container
- **Landscape gaming mode** with rotation support
- **Fullscreen VNC access** via web browser
- **Gaming optimizations** for smooth performance
- **Easy management scripts** for container control
- **No device frame** - pure Android interface
- **4GB RAM + 4 CPU cores** allocated for gaming

## 🚀 Quick Start

### 1. Start Arknights Android Environment
```bash
chmod +x start-arknights.sh
./start-arknights.sh
```

### 2. Access Android Interface
- **URL**: http://localhost:6080
- **Password**: android

### 3. Optimize Display
In VNC browser:
1. Click the gear icon on the left
2. Go to "Scaling Mode" → Select "Remote Resizing"
3. Set scaling to 100% or higher
4. Use F11 for browser fullscreen

### 4. Install Arknights
```bash
# Download APK first, then:
./scripts/setup-arknights.sh
# Choose option 2 to install
```

## 📋 Management Commands

### Container Management
```bash
# Check status
./scripts/android-manager.sh status

# Start/stop/restart
./scripts/android-manager.sh start
./scripts/android-manager.sh stop
./scripts/android-manager.sh restart

# View logs
./scripts/android-manager.sh logs

# Install APK
./scripts/android-manager.sh install arknights.apk

# Clean up
./scripts/android-manager.sh clean
```

### Game Setup
```bash
# Run optimization wizard
./scripts/setup-arknights.sh
```

## 🎯 Optimizations Applied

### Android Settings
- ✅ **Resolution**: 1920x1080 (Full HD)
- ✅ **Orientation**: Landscape with rotation enabled
- ✅ **Display**: Fullscreen, no navigation bars
- ✅ **Performance**: Animations disabled
- ✅ **Brightness**: Maximum for gaming

### Container Resources
- ✅ **Memory**: 8GB allocated
- ✅ **CPU**: 4 cores dedicated
- ✅ **Storage**: Persistent data volume
- ✅ **Network**: All gaming ports exposed

### VNC Configuration
- ✅ **Web Access**: http://localhost:6080
- ✅ **Resolution**: Optimized for gaming
- ✅ **Scaling**: Remote resizing enabled
- ✅ **Password**: Protected access

## 🔧 Troubleshooting

### Container Issues
```bash
# Restart everything
./scripts/android-manager.sh restart

# Check logs for errors
./scripts/android-manager.sh logs

# Clean up and start fresh
./scripts/android-manager.sh clean
./start-arknights.sh
```

### Display Issues
1. **Small screen**: Use VNC scaling options
2. **Wrong orientation**: Enable rotation in Android settings
3. **Poor performance**: Restart container with optimizations

### Connection Issues
```bash
# Check if ports are open
netstat -tlnp | grep -E ':(6080|5555)'

# Test VNC access
curl -I http://localhost:6080
```

## 📱 Downloading Arknights

### Trusted Sources
- **APKPure**: https://apkpure.com/arknights/com.hypergryph.arknights
- **QooApp**: https://apps.qoo-app.com/en/app/6393
- **Official stores** for your region

### Installation
1. Download APK to this directory
2. Run: `./scripts/setup-arknights.sh`
3. Choose option 2 to install
4. Launch from Android home screen

## 🎮 Gaming Tips

### Performance
- Keep Android in landscape mode
- Close unused Android apps
- Use hardware acceleration
- Maintain stable internet connection

### Display
- Use fullscreen VNC mode
- Adjust scaling for comfort
- Hide Android navigation bars
- Set brightness to maximum

### Controls
- Touch controls work via VNC
- Drag and swipe gestures supported
- Multi-touch for complex actions
- Rotation gestures enabled

## 📊 System Requirements

### Minimum
- **RAM**: 8GB total (4GB for container)
- **CPU**: 4 cores
- **Storage**: 10GB free space
- **Network**: Stable internet connection

### Recommended
- **RAM**: 16GB+ total
- **CPU**: 6+ cores
- **Storage**: 20GB+ free space
- **Network**: High-speed connection

## 🛡️ Security Notes

- VNC is password protected
- Container runs in isolated environment
- No root access required on host
- Data persisted in Docker volumes

## 📁 File Structure

```
arknights-android-vps/
├── start-arknights.sh          # Main launcher
├── scripts/
│   ├── android-manager.sh      # Container management
│   └── setup-arknights.sh      # Game setup wizard
└── docs/
    └── README.md              # This file
```

## 🎉 Success Indicators

When everything is working correctly:
- ✅ Container shows "RUNNING" status
- ✅ VNC web interface loads at http://localhost:6080
- ✅ Android shows landscape home screen
- ✅ No device frame visible
- ✅ Touch controls responsive
- ✅ Arknights launches and runs smoothly

---
**Ready to play Arknights on your VPS! 🎮**
