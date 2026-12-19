# ZBike Gears

**A floating gear indicator for the Zycle ZBike 2.0 on macOS.**

See your current gear while riding in Zwift. A mint ▲ appears when you shift up and an orange ▼ when you shift down. Each arrow disappears after two seconds. Drag the panel beside your ride metrics, then lock it so clicks reach the app underneath.

| Shift up | Shift down | Number only ▲ | Number only ▼ |
|:---:|:---:|:---:|:---:|
| <img src="docs/images/up.png" width="128" alt="Gear 3 after shifting up"> | <img src="docs/images/down.png" width="128" alt="Gear 2 after shifting down"> | <img src="docs/images/minimal-up.png" width="128" alt="3 and a mint up arrow"> | <img src="docs/images/minimal-down.png" width="128" alt="2 and an orange down arrow"> |

These images show the actual overlay rendered from recorded bike readings. The number-only view has a transparent background.

## Before you install

- **Mac** running macOS 13 or later. The downloadable build targets Apple silicon. Tested locally on macOS 15.6.1.
- **Zycle ZBike 2.0** with the Bluetooth name `ZycleBike2`. Tested with firmware 4.01 in a Zwift free ride.
- **Direct Bluetooth LE connection** from the bike to the same Mac. Pairing through a phone or ANT+ is outside the tested setup.

Other bike models, firmware versions, training modes and cycling apps are unverified. Full-screen behavior can vary. Try windowed mode if the panel is hidden.

## Install

1. Open [Releases](https://github.com/Oscar-Abad-Folgueira/zbike-gears/releases) and download the **macOS-arm64.zip** asset when available. If there is no published build, use [Build from source](#build-from-source).
2. Unzip the file and drag **ZBike Gears.app** to **Applications**.
3. Connect the bike to Zwift on your Mac, start a free ride and pedal.
4. Open **ZBike Gears** and allow Bluetooth access. Look for **ZB** in the menu bar and a floating panel near the lower left. The app has no Dock icon.
5. Shift up once, wait a few seconds and shift back. Check that the number returns to its starting value and Zwift continues to receive ride data.

The build is signed locally and has no Apple notarization. If macOS blocks it, review [Apple’s guidance for opening apps](https://support.apple.com/en-us/102445) or build it yourself. Keep system security protections enabled.

**If Zwift loses the bike or resistance changes unexpectedly, choose ZB → Quit ZBike Gears immediately.** Hiding the panel leaves Bluetooth active.

## Menu and settings

<img src="docs/images/menu.png" width="234" alt="ZB menu in preview mode showing connection, position, display, size and opacity controls">

Open **ZB** to see connection status. The screenshot shows preview mode. Normal launches look for the connected bike automatically.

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
| Quit ZBike Gears | Ends the local session and closes the app. |

Position, lock, numbering, appearance and size are saved locally. To uninstall, quit and move the app to the Trash.

## Troubleshooting

| Symptom | What to check |
|---|---|
| NO DATA | Check the status under ZB. Pedal in a free ride. The panel clears stale values after roughly 8–11 seconds. |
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

The script builds for the current Mac architecture. To position the panel without accessing Bluetooth, quit the running app and launch preview mode.

```sh
open "dist/ZBike Gears.app" --args --preview
```

See [Testing and packaging](docs/development.md) to verify a build or prepare a release.

## Feedback and license

[Report an issue](https://github.com/Oscar-Abad-Folgueira/zbike-gears/issues) with your macOS version, bike firmware, riding mode, connection method and the status shown under ZB. Remove account details and device identifiers from screenshots. Keep raw Bluetooth captures private.

[MIT license](LICENSE). Independent project by Oscar Abad Folgueira. Unaffiliated with Zycle or Zwift.
