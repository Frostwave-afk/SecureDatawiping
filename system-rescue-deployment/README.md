# LUKS Crypto Wipe - System Rescue Deployment

## 🔥 LUKS Crypto Wipe Tool for System Rescue OS

This is a secure data destruction tool that uses LUKS encryption to permanently wipe drives.

### ✅ What's Included:
- `drive-purge-preview` - Main GUI executable
- This README with deployment instructions

### 🚀 System Requirements:
- System Rescue OS (or any Linux distro)
- X11/Wayland display server for GUI
- Root/sudo privileges
- Required tools: cryptsetup, dd, umount

---

## 📋 Installation Steps for System Rescue OS

### Method 1: USB Stick Integration (Recommended)

1. **Mount your System Rescue USB:**
   ```bash
   # Find your System Rescue USB
   lsblk
   # Mount it (replace sdX1 with your USB partition)
   sudo mount /dev/sdX1 /mnt
   ```

2. **Copy the executable:**
   ```bash
   # Create tools directory
   sudo mkdir -p /mnt/tools
   # Copy the executable
   sudo cp drive-purge-preview /mnt/tools/
   # Make it executable
   sudo chmod +x /mnt/tools/drive-purge-preview
   # Sync and unmount
   sudo sync
   sudo umount /mnt
   ```

### Method 2: Live System Installation

1. **Boot System Rescue OS**

2. **Copy via USB/Network:**
   ```bash
   # If copying from USB
   mount /dev/sdX1 /mnt
   cp /mnt/path/to/drive-purge-preview /root/
   chmod +x /root/drive-purge-preview
   
   # Or download if available online
   wget https://your-server.com/drive-purge-preview
   chmod +x drive-purge-preview
   ```

---

## 🖥️ Running GUI Applications in System Rescue OS

### Step 1: Start X11 Display Server
```bash
# Method 1: Start X with a window manager
startx

# Method 2: Start X with specific display
X :0 &
export DISPLAY=:0
openbox &  # or another window manager
```

### Step 2: Install Required Dependencies (if missing)
```bash
# Update package database
pacman -Sy

# Install cryptsetup if not available
pacman -S cryptsetup

# Install GUI libraries if needed
pacman -S libx11 libxcursor libxrandr libxi
```

### Step 3: Run the Application
```bash
# Make sure you're root or use sudo
sudo ./drive-purge-preview

# Or if you're already root
./drive-purge-preview
```

---

## 🛠️ Troubleshooting

### GUI Won't Start:
```bash
# Check if X11 is running
echo $DISPLAY
# Should show :0 or similar

# Start X11 if not running
X :0 &
export DISPLAY=:0

# Install window manager if needed
pacman -S openbox
openbox &
```

### Missing Dependencies:
```bash
# Install cryptsetup
pacman -S cryptsetup device-mapper

# Check if tools are available
which cryptsetup
which dd
which umount
```

### Permission Issues:
```bash
# Ensure you're running as root
sudo su -
# Or use sudo
sudo ./drive-purge-preview
```

---

## 🔒 Security Notes

- **This tool PERMANENTLY destroys data** - use with caution
- **Always verify the target device** before starting
- **Disconnect other drives** to prevent accidental wiping
- **The process cannot be undone** once started

---

## 📝 Usage Instructions

1. **Launch the application** with sudo/root privileges
2. **Select target drive** from the dropdown menu
3. **Verify the device** is correct (check size/model)
4. **Click "Start Wipe"** to begin the LUKS crypto wipe
5. **Monitor progress** - the process may take several hours
6. **Wait for completion** certificate

The tool uses military-grade LUKS encryption with AES-XTS-Plain64 cipher to ensure data is completely unrecoverable.

---

## 🚨 WARNING

**THIS TOOL WILL PERMANENTLY DESTROY ALL DATA ON THE SELECTED DRIVE!**

**THERE IS NO UNDO OPERATION!**

Always double-check the selected device before starting the wipe process.
