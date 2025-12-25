# OnePlus 9R (lemonades) KernelSU Patcher

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Device](https://img.shields.io/badge/Device-OnePlus%209R-red.svg)](https://www.oneplus.com/9r)
[![Android](https://img.shields.io/badge/Android-16-green.svg)](https://www.android.com/)

An automated tool to patch LineageOS 23.0 (Android 16) boot images with KernelSU for the OnePlus 9R (codename: lemonades).

## 🎯 Purpose

As of December 2025, there are no pre-built KernelSU kernels available for the OnePlus 9R running Android 16. This project fills that gap by providing an automated patching solution that integrates a KernelSU-enabled kernel into your existing boot image.

### Why KernelSU over Magisk?

- **Stealth**: Operates at the kernel level, making it significantly harder to detect
- **Security Research**: Ideal for malware analysis and mobile security research
- **Non-GKI Support**: Works with older kernel versions (4.19) that don't support GKI 2.0

## � Prerequisites

Before using this tool, ensure you have:

- **OnePlus 9R** (lemonades) with an **unlocked bootloader**
- **LineageOS 23.0** (or any Android 16-based ROM) installed
- **Linux PC** with `fastboot` and `adb` installed
- **Stock boot.img** from your current ROM
- **KernelSU-enabled kernel Image** (see [Getting the Kernel](#getting-the-kernel))

## 📂 Project Structure

```
lemonades-ksu-patcher/
├── patch.sh           # Main automation script
├── tools/
│   └── magiskboot     # Boot image unpacker/repacker (x86_64)
├── input/
│   ├── boot.img       # Your stock boot image (place here)
│   └── Image          # KernelSU-enabled kernel (place here)
└── output/
    └── patched-boot.img  # Generated patched boot image
```

## 🚀 Quick Start

### 1. Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/lemonades-ksu-patcher.git
cd lemonades-ksu-patcher
```

### 2. Get the Required Files

#### a) Extract Your Stock Boot Image

```bash
# Pull from your device
adb pull /dev/block/by-name/boot_a input/boot.img

# OR extract from your ROM zip
unzip lineage-23.0-*-lemonades.zip boot.img -d input/
```

#### b) Get the KernelSU Kernel Image

Download the latest KernelSU-enabled kernel for lemonades from [AzusaHana/KernelSU_Build_Test](https://github.com/AzusaHana/KernelSU_Build_Test/actions):

1. Go to the **Actions** tab
2. Find the latest successful **"Build LineageOS OPlus SM8250 Kernel"** run
3. Download the **AnyKernel3** artifact
4. Extract the `Image` file from the zip
5. Place it in `input/Image`

### 3. Run the Patcher

```bash
chmod +x patch.sh
./patch.sh
```

Expected output:
```
🚀 Starting OnePlus 9R KernelSU Patcher...
📦 Unpacking boot.img...
🔧 Patching kernel...
🔨 Repacking boot.img...
✅ Patching complete!
🎉 Success! Your patched boot image is at: output/patched-boot.img
```

### 4. Flash the Patched Boot Image

```bash
# Reboot to bootloader
adb reboot bootloader

# Flash the patched boot image
fastboot flash boot output/patched-boot.img

# Reboot to system
fastboot reboot
```

### 5. Install KernelSU Manager

Download and install the [KernelSU Manager APK](https://github.com/tiann/KernelSU/releases) to manage root permissions.

## 🛡️ Safety & Recovery

### Backup Your Original Boot Image

**CRITICAL**: Always keep a backup of your original `boot.img`:

```bash
# If something goes wrong, restore with:
fastboot flash boot input/boot.img
fastboot reboot
```

### Verification

After flashing, verify KernelSU is working:

1. Open KernelSU Manager
2. Check that it shows "Installed" status
3. Grant root to a test app (e.g., Root Checker)

## 🔧 Troubleshooting

### Boot Loop After Flashing

1. Boot to bootloader: Hold `Volume Down + Power` while powering on
2. Flash original boot image: `fastboot flash boot input/boot.img`
3. Reboot: `fastboot reboot`

### "Unsupported" in KernelSU Manager

- Ensure you're using a kernel built specifically for kernel 4.19
- Verify the `Image` file is for the correct device (lemonades/SM8250)
- Try downloading a different build from the Actions artifacts

### Patch Script Fails

```bash
# Check that all required files exist:
ls -lh input/boot.img input/Image tools/magiskboot

# Re-run with verbose output:
bash -x ./patch.sh
```

## 🧪 Technical Details

### How It Works

1. **Unpacks** the stock `boot.img` using `magiskboot`
2. **Replaces** the stock kernel with the KernelSU-enabled `Image`
3. **Repacks** the boot image with the new kernel
4. **Preserves** all other boot image components (ramdisk, dtb, etc.)

### Kernel Information

- **Version**: 4.19.x (LineageOS 23.0)
- **Architecture**: ARM64
- **Chipset**: Qualcomm SM8250 (Snapdragon 870)
- **KernelSU Version**: Compatible with v0.9.5+ (non-GKI)

## 📜 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## ⚠️ Disclaimer

- **Educational Use Only**: This tool is intended for security research and educational purposes.
- **No Warranty**: Flashing custom kernels can brick your device. Proceed at your own risk.
- **Backup Everything**: Always maintain backups of your data and stock boot image.
- **Warranty Void**: Unlocking the bootloader and rooting will void your warranty.

## 🙏 Acknowledgments

- [KernelSU](https://github.com/tiann/KernelSU) - Kernel-based root solution
- [AzusaHana](https://github.com/AzusaHana/KernelSU_Build_Test) - Pre-built KernelSU kernels
- [topjohnwu](https://github.com/topjohnwu/Magisk) - Magiskboot tool
- [LineageOS](https://lineageos.org/) - Custom Android ROM

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📞 Support

If you encounter issues:

1. Check the [Troubleshooting](#troubleshooting) section
2. Search existing [GitHub Issues](https://github.com/YOUR_USERNAME/lemonades-ksu-patcher/issues)
3. Open a new issue with detailed logs and device information

---

**Made with ❤️ for the OnePlus 9R community**
