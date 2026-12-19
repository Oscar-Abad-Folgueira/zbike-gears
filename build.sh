#!/bin/sh
set -eu
cd "$(dirname "$0")"
app="dist/ZBike Gears.app"
mkdir -p "$app/Contents/MacOS"
plutil -lint Info.plist
cp Info.plist "$app/Contents/"
xcrun swiftc -target "$(uname -m)-apple-macosx13.0" -O -warnings-as-errors Sources/*.swift -o "$app/Contents/MacOS/ZBikeGears"
codesign --force --sign - "$app"
codesign --verify --strict "$app"
