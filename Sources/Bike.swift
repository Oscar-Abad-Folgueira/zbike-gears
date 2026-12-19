import Foundation
import CoreBluetooth

enum GearPacket {
    static let service = "BEEFEE02-4910-473C-BE46-960948C2F59C"
    static let characteristic = "BEEFE004-4910-473C-BE46-960948C2F59C"

    static func decode(_ data: Data) -> Int? {
        let b = Array(data)
        guard b.count == 20, b[0] == 0x10, b[13] == 4 else { return nil }
        return Int(b[12])
    }
}

final class Bike: NSObject, CBCentralManagerDelegate, CBPeripheralDelegate {
    private var central: CBCentralManager!
    private var bike: CBPeripheral?
    private var timer: Timer?
    private var lastPacket = Date.distantPast
    private var subscribed = false
    private var halted = false
    var update: (Int?, String) -> Void = { _,_ in }

    func start() {
        central = CBCentralManager(delegate: self, queue: nil)
        timer = Timer.scheduledTimer(withTimeInterval: 3, repeats: true) { [weak self] _ in self?.check() }
    }

    private func check() {
        guard central.state == .poweredOn, !halted else { return }
        if bike != nil {
            if Date().timeIntervalSince(lastPacket) > 8 {
                update(nil, subscribed ? "No recent data" : "Connection pending")
            }
            return
        }
        let services = ["1826","1818",GearPacket.service].map { CBUUID(string: $0) }
        let matches = central.retrieveConnectedPeripherals(withServices: services).filter { $0.name == "ZycleBike2" }
        guard matches.count == 1, let p = matches.first else {
            update(nil, matches.isEmpty ? "Waiting for ZycleBike2" : "Multiple bikes connected")
            return
        }
        bike = p
        p.delegate = self
        lastPacket = Date()
        update(nil, "Connecting")
        central.connect(p, options: nil)
    }

    func centralManagerDidUpdateState(_ central: CBCentralManager) {
        if central.state == .poweredOn { check(); return }
        bike = nil
        subscribed = false
        update(nil, central.state == .unauthorized ? "Bluetooth permission required" : "Bluetooth unavailable")
    }

    func centralManager(_ central: CBCentralManager, didConnect p: CBPeripheral) {
        guard p === bike else { return }
        p.discoverServices([CBUUID(string: GearPacket.service)])
    }

    private func fail(_ message: String) {
        halted = true
        update(nil, message)
    }

    func centralManager(_ central: CBCentralManager, didFailToConnect p: CBPeripheral, error: Error?) {
        fail("Connection failed · Restart to retry")
    }

    func centralManager(_ central: CBCentralManager, didDisconnectPeripheral p: CBPeripheral, error: Error?) {
        fail("Disconnected · Restart to retry")
    }

    func peripheral(_ p: CBPeripheral, didDiscoverServices error: Error?) {
        guard error == nil, let s = p.services?.first(where: { $0.uuid.uuidString == GearPacket.service }) else {
            fail("Gear service unavailable")
            return
        }
        p.discoverCharacteristics([CBUUID(string: GearPacket.characteristic)], for: s)
    }

    func peripheral(_ p: CBPeripheral, didDiscoverCharacteristicsFor service: CBService, error: Error?) {
        guard error == nil, let c = service.characteristics?.first(where: {
            $0.uuid.uuidString == GearPacket.characteristic && $0.properties.contains(.notify)
        }) else { fail("Gear notifications unavailable"); return }
        p.setNotifyValue(true, for: c)
    }

    func peripheral(_ p: CBPeripheral, didUpdateNotificationStateFor c: CBCharacteristic, error: Error?) {
        guard error == nil, c.isNotifying else { fail("Subscription failed"); return }
        subscribed = true
        update(nil, "Waiting for gear data")
    }

    func peripheral(_ p: CBPeripheral, didUpdateValueFor c: CBCharacteristic, error: Error?) {
        guard !halted, p === bike, c.uuid.uuidString == GearPacket.characteristic,
              c.service?.uuid.uuidString == GearPacket.service else { return }
        guard error == nil, let data = c.value, let index = GearPacket.decode(data) else {
            update(nil, "Unsupported packet or mode")
            return
        }
        lastPacket = Date()
        update(index, "ZycleBike2 connected")
    }
}
