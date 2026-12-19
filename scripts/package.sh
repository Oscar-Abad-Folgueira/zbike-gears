#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
version=$(plutil -extract CFBundleShortVersionString raw Info.plist)
export OUTPUT_DIR="dist/$version"
sh build.sh
cd "$OUTPUT_DIR"
archive="ZBike-Gears-$version-macOS-universal.zip"
ditto -c -k --norsrc --noextattr --keepParent "ZBike Gears.app" "$archive"
unzip -tq "$archive"
shasum -a 256 "$archive" > "$archive.sha256"
shasum -a 256 -c "$archive.sha256"
