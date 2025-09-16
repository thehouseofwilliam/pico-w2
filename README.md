# Raspberry Pi Pico 2 W "Hello World" in c (Mac)

**Created by William Sanders (@thehouseofwilliam)**  
Follow me on: [TikTok](https://tiktok.com/@thehouseofwilliam) | [YouTube](https://youtube.com/@thehouseofwilliam) | [Instagram](https://instagram.com/thehouseofwilliam) | [GitHub](https://github.com/thehouseofwilliam)

This repository contains a simple "Hello World" program for the Raspberry Pi Pico 2 W (RP2350) microcontroller that outputs to USB serial.

## How it works

The code creates a basic embedded C program that:
1. Initializes the standard I/O system (`stdio_init_all()`)
2. Continuously prints "Hello World" every 1000ms to USB serial
3. Uses the Pico SDK's USB CDC (Communication Device Class) for serial output

## Setup Instructions

### 1. Install Prerequisites
```bash
#Install brew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv)"
brew --version

# Install ARM cross-compiler
brew install --cask gcc-arm-embedded

# Install CMake (if not already installed)
brew install cmake
```

### 2. Get the Code
Clone or download this repository, then initialize the Pico SDK:
```bash
git clone https://github.com/raspberrypi/pico-sdk.git
git -C pico-sdk submodule update --init
```

### 3. Build the Firmware
```bash
chmod +x build.sh
./build.sh
```

This creates `build/main.uf2` - the firmware file for your Pico.

### 4. Flash to Pico 2 W
1. Hold the BOOTSEL button on your Pico 2 W
2. Connect it to your computer via USB (while holding BOOTSEL)
3. Release BOOTSEL - the Pico appears as a USB drive named "RP2350"
4. Copy `build/main.uf2` to the RP2350 drive
5. The Pico automatically reboots and runs your program

### 5. View Output
Connect to the USB serial port:
```bash
screen /dev/tty.usbmodem*
```

You'll see "Hello World" printed every second. Press `Ctrl+A` then `K` to exit screen.

## Key Configuration

The key configuration in `CMakeLists.txt` enables USB stdio output:
- `pico_enable_stdio_usb(main 1)` - enables USB serial
- `set(PICO_BOARD pico2_w)` - targets the Pico 2 W board

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.