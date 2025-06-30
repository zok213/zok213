# 🎮 Arknights Android VPS - Clean Installation

This folder contains the **best and final version** of all scripts and documentation for running Arknights on your VPS.

## 📁 Folder Structure

```
arknights-android-vps/
├── start-arknights.sh          # 🚀 MAIN LAUNCHER - Start here!
├── test-setup.sh               # 🧪 Test installation
├── scripts/
│   ├── android-manager.sh      # 🔧 Container management
│   └── setup-arknights.sh      # 🎮 Game setup & optimization
└── docs/
    ├── README.md              # 📖 Complete guide
    └── INSTALLATION.md        # 📋 Installation requirements
```

## 🚀 Quick Start (3 Steps)

### 1. Start Android Environment
```bash
cd arknights-android-vps
./start-arknights.sh
```

### 2. Access via Browser
- Open: http://localhost:6080
- Password: android
- Click gear icon → Scaling Mode → "Remote Resizing"

### 3. Install Arknights
```bash
./scripts/setup-arknights.sh
# Choose option 2 to install APK
```

## ✨ What Makes This Version Special

### ✅ **Optimized for Gaming**
- Android 11 with gaming performance tweaks
- Landscape mode with rotation support
- Fullscreen without device frame
- 4GB RAM + 4 CPU cores allocated

### ✅ **Easy Management**
- Single command to start everything
- Simple container management
- Automated optimization scripts
- Built-in troubleshooting

### ✅ **Clean Interface**
- No Samsung device frame/gray area
- Pure Android interface
- VNC scales to fit window
- Touch controls work perfectly

### ✅ **Production Ready**
- Persistent data storage
- Proper error handling
- Resource monitoring
- Security considerations

## 🎯 Features Included

- **No Device Frame**: Pure Android without phone borders
- **Landscape Gaming**: Optimized for horizontal gameplay
- **VNC Web Access**: No additional software needed
- **Touch Controls**: Full touch and gesture support
- **Rotation Support**: Can rotate between orientations
- **Performance Mode**: Disabled animations, max brightness
- **Resource Allocation**: Dedicated RAM and CPU cores
- **Persistent Storage**: Game data survives container restarts

## 🔧 Management Commands

```bash
# Container control
./scripts/android-manager.sh start|stop|restart|status

# Game setup
./scripts/setup-arknights.sh

# Installation test
./test-setup.sh
```

## 📖 Full Documentation

See `docs/README.md` for complete setup guide and troubleshooting.

---
**This is the clean, production-ready version for Arknights gaming on VPS! 🎉**
