# Installation Requirements

## System Requirements

### Docker Installation
Docker must be installed and running on your VPS.

### Minimum VPS Specifications
- **RAM**: 8GB minimum (16GB recommended)
- **CPU**: 4 cores minimum (6+ recommended)  
- **Storage**: 20GB free space
- **OS**: Ubuntu 20.04 LTS or compatible
- **Network**: Stable internet connection

### Required Ports
The following ports need to be available:
- `6080` - VNC Web Interface
- `5900/5901` - VNC Server
- `5554/5555` - ADB Connection

## Pre-Installation Steps

### 1. Update System
```bash
sudo apt update && sudo apt upgrade -y
```

### 2. Install Docker (if not already installed)
```bash
sudo apt install docker.io -y
sudo systemctl start docker
sudo systemctl enable docker
sudo usermod -aG docker $USER
```

### 3. Verify Docker
```bash
docker --version
docker run hello-world
```

### 4. Check Available Resources
```bash
# Check RAM
free -h

# Check CPU cores
nproc

# Check disk space
df -h
```

## Network Configuration

### For Local Access Only
No additional configuration needed - access via `localhost:6080`

### For Remote Access (Optional)
If you need to access from outside the VPS:

#### SSH Tunnel (Recommended - Secure)
```bash
# From your local machine:
ssh -L 6080:localhost:6080 username@your-vps-ip
```

#### Firewall Rules (Less Secure)
```bash
# Only if necessary:
sudo ufw allow 6080
sudo ufw allow 5901
```

## Installation Verification

After setup, verify these components:
- [ ] Docker container running
- [ ] VNC web interface accessible
- [ ] Android fully booted
- [ ] ADB connection working
- [ ] Touch controls responsive
