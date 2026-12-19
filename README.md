# ZBike Gears

**English** · [Español](README.es.md)

<img src="docs/images/icon.png" width="92" align="right" alt="ZBike Gears">

![macOS 13+](https://img.shields.io/badge/macOS-13%2B-222831) ![Swift](https://img.shields.io/badge/Swift-F05138) ![Bluetooth LE](https://img.shields.io/badge/Bluetooth-LE-1677CB) [![MIT](https://img.shields.io/badge/License-MIT-18795A)](LICENSE) [![0.2.1](https://img.shields.io/badge/Version-0.2.1-315478)](CHANGELOG.md)

**A floating gear indicator for the Zycle ZBike 2.0 on macOS.**

[![macOS](https://img.shields.io/badge/Download_for_macOS-Universal-117661?style=for-the-badge&logo=apple&logoColor=white)](https://github.com/Oscar-Abad-Folgueira/zbike-gears/releases/download/v0.2.1/ZBike-Gears-0.2.1-macOS-universal.zip)

[Installation instructions](#install) · [Project page](https://oscarabadfolgueira.com/labs/zbike-gears/) · [Bluetooth test notes in Spanish](https://oscarabadfolgueira.com/archivo-tecnico/marchas-zbike-zwift-bluetooth/)

![Gear 4 displayed over a Zwift ride on macOS](docs/images/zwift.jpg)

## Why I built ZBike Gears

I built ZBike Gears so I could see which gear I was in without leaving my Zwift ride or counting button presses. The app reads the gear directly from the bike over Bluetooth and displays it in a small panel over Zwift. You keep shifting with the original handlebar buttons, and Zwift keeps controlling resistance.

A mint ▲ appears when you shift up and an orange ▼ when you shift down. Each arrow disappears after two seconds. Drag the panel beside your ride metrics, then lock it so clicks reach the app underneath.

<img src="docs/images/shifts.gif" width="154" alt="0 → 1 → 2 → 3 → 2 → 1 → 0">

The screenshot shows a live ride. The GIF replays recorded shifts at a faster pace.

| Shift up | Shift down | Number only ▲ | Number only ▼ |
|:---:|:---:|:---:|:---:|
| <img src="docs/images/up.png" width="128" alt="Gear 3 after shifting up"> | <img src="docs/images/down.png" width="128" alt="Gear 2 after shifting down"> | <img src="docs/images/minimal-up.png" width="128" alt="3 and a mint up arrow"> | <img src="docs/images/minimal-down.png" width="128" alt="2 and an orange down arrow"> |

These images show the actual overlay rendered from recorded bike readings. The number-only view has a transparent background.

## Where I tested it

I tested ZBike Gears on a **Zwift free ride** using my **Zycle ZBike 2.0** (firmware 4.01) connected directly over Bluetooth LE to my **MacBook Pro with an M1 Pro chip and macOS 15.6.1**. I ran Zwift and ZBike Gears on the same Mac.

To check the Bluetooth readings, I shifted up three times and back down three times, then repeated the sequence. All 12 shifts matched the recorded values, and Zwift continued to show power and cadence. I verified indices 0 through 4 across my tests. I haven't checked the full gear range or tested other cycling apps.

### Tested configurations

| Mac | Bike | App | Result |
|---|---|---|---|
| M1 Pro · macOS 15.6.1 | ZBike 2.0 · 4.01 | Zwift · direct BLE | Gear readings and overlay observed |

[Share your setup or request support for another bike](https://github.com/Oscar-Abad-Folgueira/zbike-gears/issues/new?template=compatibility.md)

## Before you install

- **Mac** running macOS 13 or later. The universal build includes Apple silicon and Intel. Intel hardware testing is pending.
- **Zycle ZBike 2.0** with the Bluetooth name `ZycleBike2`.
- **Direct Bluetooth LE connection** from the bike to the same Mac. Pairing through a phone or ANT+ is outside the tested setup.

Other bike models, firmware versions, training modes and cycling apps are unverified. Full-screen behavior can vary. Try windowed mode if the panel is hidden.

## Install

1. Check your macOS version under **Apple menu → About This Mac**. Use the universal ZIP for version 0.2.0 or later. Older arm64 builds require Apple silicon.
2. In [Releases](https://github.com/Oscar-Abad-Folgueira/zbike-gears/releases), look for the file ending in `-macOS-universal.zip` under **Assets**. The **Source code** downloads require compilation. If no build is published yet, follow [Build from source](#build-from-source).
3. Double-click the ZIP in Finder and drag **ZBike Gears.app** to **Applications**.

<details>
<summary>Optional ZIP integrity check</summary>

Download the matching `.zip.sha256` file from the same release. With both files in Downloads, run this in Terminal for version 0.2.1. Adjust the version for other releases.

```sh
cd ~/Downloads
shasum -a 256 -c ZBike-Gears-0.2.1-macOS-universal.zip.sha256
```

Look for `OK`. If verification fails, discard the download and check the release before trying again. A matching checksum confirms that the ZIP matches the supplied digest. It does not verify the developer’s identity.

</details>

### First launch

Open **ZBike Gears** from Applications. The app is signed locally (ad hoc), without an Apple Developer ID or Apple notarization. macOS may block the first launch.

If the warning says macOS cannot verify the developer or check the app for malicious software, proceed only if you trust the source and are confident the app has not been altered.

1. Dismiss the warning after attempting to open the app.
2. Go to **System Settings → Privacy & Security**. Scroll to **Security** and find **ZBike Gears**.
3. If **Open Anyway** is available for this app, click it, authenticate if prompted and confirm **Open**. This creates an exception for this app only.

If macOS reports damage or malware, stop. Keep system protections enabled. See [Apple’s instructions](https://support.apple.com/en-us/102445) for details.

### First ride

1. Allow Bluetooth access when prompted. Look for **the chainring icon with two arrows** in the menu bar and a floating panel near the lower left. The app has no Dock icon.
2. Connect the bike directly to Zwift on your Mac via Bluetooth. Start a free ride and pedal. The app looks for the connected bike automatically.
3. Shift up once, wait a few seconds and shift back. Check that the number returns to its starting value and Zwift continues to receive ride data.

**If Zwift loses the bike or resistance changes unexpectedly, choose ZBike Gears → Quit ZBike Gears immediately.** Hiding the panel leaves Bluetooth active.

## Menu and settings

<img src="docs/images/menu.png" width="234" alt="ZBike Gears menu in preview mode showing connection, position, display, size and opacity controls">

Open **the chainring icon with two arrows** to see connection status. The screenshot shows preview mode. Normal launches look for the connected bike automatically.

| Setting | What it does |
|---|---|
| Connect to Bike | Starts Bluetooth when you open the app in preview mode. |
| Hide Overlay / Show Overlay | Toggles the panel while keeping the app running. |
| Lock Position · Click Through | Passes clicks to the app below. Unlock to drag again. |
| Reset Position | Returns the panel to its default corner. |
| Number Only | Removes the panel background and heading during live readings. |
| Start at 1 (+1) | Adds one to the displayed index. Use this if you prefer the lowest position to read 1. |
| Size | Select 75%, 100% or 150%. |
| Background | Select 50%, 80% or 100% opacity. Turn off Number Only to see this setting. |
| Launch at Login | Start the app when you sign in. Off by default. Move the app to Applications first. If prompted, choose Approve in System Settings. |
| Quit ZBike Gears | Ends the local session and closes the app. |

Position, lock, numbering, appearance and size are saved locally. To uninstall, turn off Launch at Login, quit and move the app to the Trash.

## FAQ

**Do I need a Zwift plugin?** No. Both apps use the same Mac Bluetooth connection. ZBike Gears has no Zwift login or plugin.

**Why does the display start at 0?** The lowest observed bike index was 0. Enable Start at 1 (+1) to change the label only.

**Does it work with other cycling apps?** Only Zwift has been tested. The bike must be connected directly to the Mac and send compatible packets.

**Will it change resistance?** No. The app only subscribes to gear notifications.

## Troubleshooting

| Symptom | What to check |
|---|---|
| NO DATA | Check the status in the ZBike Gears menu. Pedal in a free ride. The panel clears stale values after roughly 8–11 seconds. |
| Waiting for ZycleBike2 | Confirm that Zwift connects directly to the bike over Bluetooth on this Mac. |
| Bluetooth permission required | Check System Settings → Privacy & Security → Bluetooth and reopen the app. |
| Disconnected | Reconnect in Zwift, then quit and reopen ZBike Gears. |
| Unsupported packet or mode | Return to a free ride. Include the bike model and firmware in a report if the problem persists. |
| Panel is missing | Choose Show Overlay if available, then Reset Position. Try Zwift in a window. |

## How it works

The app uses CoreBluetooth to find the connected bike and subscribe to its gear notifications. It reads the index directly from each compatible packet, so it can recover the current position when opened mid-ride. Zwift keeps control of resistance. ZBike Gears sends no trainer commands, asks for no account and stores no ride history.

See [Bluetooth observations and test limits](docs/bluetooth.md) for packet details. Indices 0 through 4 were verified. The highest possible index and the manufacturer's numbering remain unconfirmed.

## Build from source

Install the Xcode Command Line Tools with `xcode-select --install` if needed. The project uses Swift, AppKit and CoreBluetooth with no third-party packages.

```sh
git clone https://github.com/Oscar-Abad-Folgueira/zbike-gears.git
cd zbike-gears
sh build.sh
open "dist/ZBike Gears.app"
```

The script builds both architectures. To position the panel without accessing Bluetooth, quit the running app and launch preview mode.

```sh
open "dist/ZBike Gears.app" --args --preview
```

See [Testing and packaging](docs/development.md) to verify a build or prepare a release.

## Related projects

[KickrGears](https://github.com/booxdk/KickrGears) displays gears for the Wahoo KICKR BIKE on macOS. It inspired me to build a similar tool for my Zycle ZBike 2.0.

## Feedback and license

[Report an issue](https://github.com/Oscar-Abad-Folgueira/zbike-gears/issues) with your macOS version, bike firmware, riding mode, connection method and the status shown in the ZBike Gears menu. Remove account details and device identifiers from screenshots. Keep raw Bluetooth captures private.

[MIT license](LICENSE). Independent project by Oscar Abad Folgueira. Unaffiliated with Zycle or Zwift.

[Contributing](CONTRIBUTING.md) · [Changelog](CHANGELOG.md)
