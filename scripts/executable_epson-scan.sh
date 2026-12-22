#!/usr/bin/env bash

# This script scans documents using the Epson Perfection V19 II scanner.
# This script requires extra/sane and aur/epsonscan2 for the scanner utility and driver, respectively.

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

scanimage \
    -d "$DEVICE" \
    #--mode Grayscale \
    --mode Color \
    --resolution 600 \
    --scan-area Manual \
    -l 0 \
    -t 0 \
    #-x 180 \
    #-y 256 \
    --rotate "180 degrees" \
    --format=tiff \
    --output-file="$SCAN_DIR/$filename" \
    --progress

if [[ $? -eq 0 ]]; then
    echo "Scan complete: $filename"
else
    echo "Scan failed!"
    rm -f "$SCAN_DIR/$filename"
    exit 1
fi
