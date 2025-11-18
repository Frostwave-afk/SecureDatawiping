#!/bin/bash

# LUKS Crypto Wipe - System Rescue Launcher Script
# This script helps set up the environment and launch the GUI application

echo "🔥 LUKS Crypto Wipe - System Rescue Launcher"
echo "=============================================="

# Check if running as root
if [ "$EUID" -ne 0 ]; then
    echo "❌ Error: This script must be run as root"
    echo "Please run: sudo ./launch.sh"
    exit 1
fi

# Check if X11 is running
if [ -z "$DISPLAY" ]; then
    echo "⚠️  Warning: No display server detected"
    echo "Starting X11 display server..."
    
    # Try to start X11
    X :0 &
    sleep 2
    export DISPLAY=:0
    
    # Start a simple window manager
    if command -v openbox >/dev/null 2>&1; then
        openbox &
    elif command -v fluxbox >/dev/null 2>&1; then
        fluxbox &
    elif command -v icewm >/dev/null 2>&1; then
        icewm &
    else
        echo "⚠️  Warning: No window manager found. GUI may not work properly."
    fi
    
    sleep 2
fi

# Check required tools
echo "🔍 Checking required tools..."
MISSING_TOOLS=""

if ! command -v cryptsetup >/dev/null 2>&1; then
    MISSING_TOOLS="$MISSING_TOOLS cryptsetup"
fi

if ! command -v dd >/dev/null 2>&1; then
    MISSING_TOOLS="$MISSING_TOOLS dd"
fi

if ! command -v umount >/dev/null 2>&1; then
    MISSING_TOOLS="$MISSING_TOOLS umount"
fi

if [ -n "$MISSING_TOOLS" ]; then
    echo "❌ Missing required tools: $MISSING_TOOLS"
    echo "Installing missing tools..."
    
    # Try different package managers
    if command -v pacman >/dev/null 2>&1; then
        pacman -Sy --noconfirm $MISSING_TOOLS
    elif command -v apt-get >/dev/null 2>&1; then
        apt-get update && apt-get install -y $MISSING_TOOLS
    elif command -v yum >/dev/null 2>&1; then
        yum install -y $MISSING_TOOLS
    else
        echo "❌ Cannot install missing tools automatically"
        echo "Please install manually: $MISSING_TOOLS"
        exit 1
    fi
fi

echo "✅ All required tools available"

# Check if executable exists
if [ ! -f "./drive-purge-preview" ]; then
    echo "❌ Error: drive-purge-preview executable not found in current directory"
    echo "Please ensure the executable is in the same directory as this script"
    exit 1
fi

# Make sure it's executable
chmod +x ./drive-purge-preview

# Launch the application
echo "🚀 Launching LUKS Crypto Wipe GUI..."
echo "⚠️  WARNING: This tool will permanently destroy data!"
echo "Press Ctrl+C within 5 seconds to cancel..."

for i in 5 4 3 2 1; do
    echo -n "$i... "
    sleep 1
done
echo ""

echo "🎯 Starting application..."
./drive-purge-preview

echo "✅ Application closed"
