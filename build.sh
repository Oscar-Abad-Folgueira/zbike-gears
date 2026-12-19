#!/bin/sh
set -eu
cd "$(dirname "$0")"
app="${OUTPUT_DIR:-dist}/ZBike Gears.app"
mkdir -p .build "$app/Contents/MacOS" "$app/Contents/Resources"
work=$(mktemp -d .build/universal.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
plutil -lint Info.plist
mkdir "$work/AppIcon.iconset"
xcrun swift scripts/icon.swift "$work/AppIcon.iconset"
iconutil -c icns "$work/AppIcon.iconset" -o "$work/AppIcon.icns"
for arch in arm64 x86_64; do
    xcrun swiftc -swift-version 5 -target "$arch-apple-macosx13.0" -O Sources/*.swift -o "$work/$arch"
done
xcrun lipo -create "$work/arm64" "$work/x86_64" -output "$work/ZBikeGears"
xcrun lipo "$work/ZBikeGears" -verify_arch arm64 x86_64
cp Info.plist "$app/Contents/"
cp "$work/AppIcon.icns" "$app/Contents/Resources/"
mv "$work/ZBikeGears" "$app/Contents/MacOS/"
codesign --force --sign - "$app"
codesign --verify --strict "$app"
