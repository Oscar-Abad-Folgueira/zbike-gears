# Bluetooth observations

These are observations from one Zycle ZBike 2.0 with firmware 4.01 during a Zwift free ride on macOS. They may change with firmware.

## Connection

The app queries macOS for connected peripherals advertising or implementing Fitness Machine (1826), Cycling Power (1818) or the service below. Exactly one device named `ZycleBike2` must match. The app opens its own local CoreBluetooth connection and subscribes to notifications. It does not request FTMS control, send proprietary commands or relay data.

| Field | Observed value |
|---|---|
| Service | `BEEFEE02-4910-473C-BE46-960948C2F59C` |
| Characteristic | `BEEFE004-4910-473C-BE46-960948C2F59C` |
| Packet size | 20 bytes |
| Format checks | Byte 0 equals `0x10` and byte 13 equals `0x04` |
| Gear index | Byte 12, interpreted as an unsigned integer |

Offsets start at zero. The decoder rejects unexpected lengths and format bytes. It compares successive indices to determine arrow direction. A missed intermediate packet can hide individual shifts.

## What we verified

- Two complete cycles followed 0 → 1 → 2 → 3 → 2 → 1 → 0. All 12 shifts matched. The index stayed stable as power and cadence varied.
- A new local session read the current index before the next shift. Two attempts to shift below 0 left the index at 0. A separate test reached 4.
- The median interval across 205 packets was 1.975 seconds. Physical button-to-display latency was not measured.
- The rider reported normal Zwift operation during the simultaneous connection test. The tests did not establish the maximum index, separate chainring and sprocket fields, or official gear labels.

The app displays the received value by default. **Start at 1 (+1)** changes only the label. It never writes to the bike.

A later ride also produced frames with byte 13 equal to `0x02`. The meaning of byte 12 in those frames is unverified. The reader rejects them and excludes them from the observed gear range.
