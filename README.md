# 💬 Messenger - Native macOS App

A native macOS desktop application wrapper for Facebook Messenger (https://www.messenger.com).

<p align="center">
  <img src="logo.png" alt="Messenger Logo" width="200"/>
</p>

## 📖 About

Since Facebook discontinued the native Messenger app, this project provides a native-feeling desktop experience by wrapping the web version in a lightweight Go application using [Wails](https://wails.io).

## ⬇️ Installation

### Option 1: Download DMG (Recommended)

1. Go to the [Releases page](https://github.com/jenspauwels/messenger/releases)
2. Download the latest `Messenger-X.X.X-macOS.dmg`
3. Open the DMG file
4. Drag Messenger to your Applications folder
5. Launch Messenger from Applications or Spotlight

### Option 2: Build from Source

```bash
# Clone the repository
git clone https://github.com/jenspauwels/messenger.git
cd messenger

# Make the build script executable
chmod +x build.sh

# Run the build script
./build.sh
```

The DMG will be created in the `releases/` directory.

## 🛠️ Development

### Prerequisites

- Go 1.22 or higher
- Wails CLI v2
- Xcode Command Line Tools (for macOS)

### Setup

1. Install Wails CLI:
```bash
go install github.com/wailsapp/wails/v2/cmd/wails@latest
```

2. Install dependencies:
```bash
go mod download
```

3. Run in development mode:
```bash
wails dev
```

### Manual Build

```bash
wails build
```

The built app will be located in `build/bin/Messenger.app`.

## ✨ Features

- 🖥️ Native macOS application experience
- 💬 Full access to messenger.com functionality
- 🪶 Lightweight wrapper around the web interface
- 🎨 Custom app icon and styling
- 🔄 Automatic updates (when using web version)
- 📦 Easy distribution via DMG

## 📦 Creating a Release

1. Update the version in `wails.json`
2. Run the build script:
   ```bash
   ./build.sh
   ```
3. The DMG will be created in `releases/Messenger-X.X.X-macOS.dmg`
4. Upload the DMG to GitHub Releases

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## ⚠️ Disclaimer

This is an unofficial wrapper for Facebook Messenger. It is not affiliated with, endorsed by, or in any way officially connected with Meta Platforms, Inc. (Facebook).

## 🙏 Acknowledgments

- Built with [Wails](https://wails.io)
- Messenger web interface by Meta Platforms, Inc.

---

Made with ❤️ by [Jens Pauwels](https://github.com/jenspauwels)
