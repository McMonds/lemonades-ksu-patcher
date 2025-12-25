#!/bin/bash

# OnePlus 9R (lemonades) KernelSU Patcher
# This script automates the process of patching a LineageOS boot.img with a KernelSU-enabled kernel.

set -e

TOOLS_DIR="./tools"
INPUT_DIR="./input"
OUTPUT_DIR="./output"
MAGISKBOOT="$TOOLS_DIR/magiskboot"

echo "🚀 Starting OnePlus 9R KernelSU Patcher..."

# Check for required files
if [ ! -f "$INPUT_DIR/boot.img" ]; then
    echo "❌ Error: input/boot.img not found!"
    exit 1
fi

if [ ! -f "$INPUT_DIR/Image" ]; then
    echo "❌ Error: input/Image (KernelSU-enabled kernel) not found!"
    exit 1
fi

if [ ! -f "$MAGISKBOOT" ]; then
    echo "❌ Error: tools/magiskboot not found!"
    exit 1
fi

# Cleanup previous runs
rm -rf work
mkdir work
cp "$INPUT_DIR/boot.img" work/boot.img
cp "$INPUT_DIR/Image" work/Image
cd work

echo "📦 Unpacking boot.img..."
../$MAGISKBOOT unpack boot.img

echo "🔧 Patching kernel..."
# Replace the stock kernel with the KernelSU-enabled Image
mv -f Image kernel

echo "🔨 Repacking boot.img..."
../$MAGISKBOOT repack boot.img

echo "✅ Patching complete!"
cp new-boot.img ../$OUTPUT_DIR/patched-boot.img
cd ..

echo "🎉 Success! Your patched boot image is at: $OUTPUT_DIR/patched-boot.img"
echo "👉 Flash it using: fastboot flash boot $OUTPUT_DIR/patched-boot.img"
