# Testing and packaging

Run from the repository root on a Mac with Swift command line tools. Quit any running copy before rebuilding it.

```sh
sh build.sh
bin="dist/ZBike Gears.app/Contents/MacOS/ZBikeGears"
"$bin" --check-ui
"$bin" --preview --check-ui
```

The checks open the AppKit panel and validate the menu without starting Bluetooth. A logged-in graphical session is required.

For a local diagnostic recording, run the following command. Each JSONL row should include `event` set to `value`, the full uppercase `service` and `char` UUIDs, and `hex` containing 40 hexadecimal digits. The program prints the initial index and each change.

```sh
"$bin" --replay /path/to/private-capture.jsonl
```

Keep recordings outside the repository. For a live smoke test, follow the [installation checklist](../README.md#install). Check both shift directions, automatic arrow dismissal, panel visibility and click-through in your riding app.

## Release checklist

1. Verify the app version in Info.plist and build from a clean checkout of the intended commit.
2. Run the checks above. Confirm the architecture and generate a ZIP with its checksum.

```sh
version=$(plutil -extract CFBundleShortVersionString raw Info.plist)
cd dist
archive="ZBike-Gears-${version}-macOS-$(uname -m).zip"
codesign --verify --strict "ZBike Gears.app"
file "ZBike Gears.app/Contents/MacOS/ZBikeGears"
ditto -c -k --keepParent "ZBike Gears.app" "$archive"
unzip -tq "$archive"
shasum -a 256 "$archive" > "$archive.sha256"
shasum -a 256 -c "$archive.sha256"
```

3. Attach the ZIP and checksum to a GitHub release for the matching commit. Keep the release in draft until reviewed. State the minimum OS, CPU architecture, signing status and known limitations.
4. Keep compiled apps, distribution archives, private identifiers and raw recordings out of Git.
