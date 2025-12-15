#!/bin/bash

# Messenger macOS Build Script
# This script builds the Messenger app and creates a DMG for distribution

set -e

echo "🚀 Building Messenger for macOS..."

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Check if Wails is installed
if ! command -v wails &> /dev/null; then
    echo "❌ Wails is not installed. Installing..."
    go install github.com/wailsapp/wails/v2/cmd/wails@latest
fi

# Build the app
echo -e "${BLUE}Building application...${NC}"
wails build

# Create iconset and convert to icns if logo.png exists
if [ -f "logo.png" ]; then
    echo -e "${BLUE}Processing app icon...${NC}"
    mkdir -p build/appicon.iconset

    # Generate all icon sizes
    sips -z 16 16 logo.png --out build/appicon.iconset/icon_16x16.png > /dev/null 2>&1
    sips -z 32 32 logo.png --out build/appicon.iconset/icon_16x16@2x.png > /dev/null 2>&1
    sips -z 32 32 logo.png --out build/appicon.iconset/icon_32x32.png > /dev/null 2>&1
    sips -z 64 64 logo.png --out build/appicon.iconset/icon_32x32@2x.png > /dev/null 2>&1
    sips -z 128 128 logo.png --out build/appicon.iconset/icon_128x128.png > /dev/null 2>&1
    sips -z 256 256 logo.png --out build/appicon.iconset/icon_128x128@2x.png > /dev/null 2>&1
    sips -z 256 256 logo.png --out build/appicon.iconset/icon_256x256.png > /dev/null 2>&1
    sips -z 512 512 logo.png --out build/appicon.iconset/icon_256x256@2x.png > /dev/null 2>&1
    sips -z 512 512 logo.png --out build/appicon.iconset/icon_512x512.png > /dev/null 2>&1
    sips -z 1024 1024 logo.png --out build/appicon.iconset/icon_512x512@2x.png > /dev/null 2>&1

    # Convert to icns
    iconutil -c icns build/appicon.iconset -o build/appicon.icns

    # Copy to app bundle
    cp build/appicon.icns build/bin/Messenger.app/Contents/Resources/iconfile.icns

    echo -e "${GREEN}✓ Icon processed${NC}"
fi

# Create releases directory
mkdir -p releases

# Get version from wails.json or use default
VERSION=$(grep -o '"productVersion": "[^"]*"' wails.json | cut -d'"' -f4)
if [ -z "$VERSION" ]; then
    VERSION="1.0.0"
fi

DMG_NAME="Messenger-${VERSION}-macOS.dmg"
DMG_PATH="releases/${DMG_NAME}"

# Remove old DMG if it exists
if [ -f "$DMG_PATH" ]; then
    rm "$DMG_PATH"
fi

echo -e "${BLUE}Creating DMG installer...${NC}"

# Create a temporary directory for DMG contents
TMP_DIR=$(mktemp -d)
cp -R build/bin/Messenger.app "$TMP_DIR/"

# Create a symbolic link to Applications folder
ln -s /Applications "$TMP_DIR/Applications"

# Create DMG
hdiutil create -volname "Messenger" \
    -srcfolder "$TMP_DIR" \
    -ov -format UDZO \
    "$DMG_PATH"

# Clean up
rm -rf "$TMP_DIR"

# Update icon cache
touch build/bin/Messenger.app

echo -e "${GREEN}✓ Build complete!${NC}"
echo -e "${GREEN}✓ DMG created: ${DMG_PATH}${NC}"
echo ""
echo "📦 You can now:"
echo "   - Install: Open ${DMG_PATH} and drag Messenger to Applications"
echo "   - Distribute: Upload ${DMG_PATH} to GitHub Releases"
echo ""
