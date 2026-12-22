#!/usr/bin/env bash

# Epson Perfection V19 II
# Requires extra/sane and aur/epsonscan2

SCAN_DIR="$HOME/scans"
DEVICE="epsonscan2:Perfection V19II:esci2:usb:ES0282:318"

mkdir -p "$SCAN_DIR"

# Find the next available image number
num=1

while true; do
    printf -v filename "img%03d.tiff" "$num"

    if [[ ! -e "$SCAN_DIR/$filename" ]]; then
        break
    fi

    ((num++))
done

echo "Scanning to: $SCAN_DIR/$filename"

if scanimage \
    -d "$DEVICE" \
    --mode Color \
    --resolution 600 \
    --scan-area Manual \
    -l 0 \
    -t 0 \
    --rotate "270 degrees" \
    --format=tiff \
    --output-file="$SCAN_DIR/$filename" \
    --progress
then
    echo "Scan complete: $filename"
else
    echo "Scan failed!"
    rm -f "$SCAN_DIR/$filename"
    exit 1
fi
