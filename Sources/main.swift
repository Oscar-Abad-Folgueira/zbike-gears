import AppKit
import ServiceManagement

let prefs = UserDefaults.standard
prefs.register(defaults: ["size": 1.0, "opacity": 0.80])

final class Overlay: NSView {
    var index: Int?
    var direction = 0
    var hideArrow: Timer?
    var status = "Waiting for bike"

    override func acceptsFirstMouse(for event: NSEvent?) -> Bool { true }
    override func mouseDown(with event: NSEvent) {
        window?.performDrag(with: event)
    }

    func display(_ value: Int?, _ message: String) {
        guard index != value || status != message else { return }
        hideArrow?.invalidate()
        direction = 0
        if let old = index, let new = value, old != new {
            direction = new > old ? 1 : -1
            let timer = Timer(timeInterval: 2, repeats: false) { [weak self] _ in
                self?.direction = 0
                self?.needsDisplay = true
            }
            RunLoop.main.add(timer, forMode: .common)
            hideArrow = timer
        }
        index = value
        status = message
        needsDisplay = true
    }

    override func draw(_ dirtyRect: NSRect) {
        let scale = bounds.width / 128
        let minimal = prefs.bool(forKey: "minimal")
        if !minimal {
            let shape = NSBezierPath(roundedRect: bounds.insetBy(dx: 1, dy: 1),
                                     xRadius: 19*scale, yRadius: 19*scale)
            NSColor(calibratedRed: 0.045, green: 0.065, blue: 0.095,
                    alpha: prefs.double(forKey: "opacity")).setFill()
            shape.fill()
            NSColor.white.withAlphaComponent(0.26).setStroke()
            shape.stroke()
        }
        func label(_ text: String, _ size: CGFloat, _ x: CGFloat, _ y: CGFloat, _ color: NSColor) {
            let shadow = NSShadow()
            shadow.shadowColor = NSColor.black.withAlphaComponent(0.85)
            shadow.shadowBlurRadius = 4*scale
            shadow.shadowOffset = NSSize(width: 0, height: -1)
            let attributes: [NSAttributedString.Key:Any] = [
                .font: NSFont.monospacedDigitSystemFont(ofSize: size*scale, weight: .bold),
                .foregroundColor: color, .shadow: shadow]
            let dimensions = text.size(withAttributes: attributes)
            text.draw(at: NSPoint(x: x*scale-dimensions.width/2, y: y*scale-dimensions.height/2),
                      withAttributes: attributes)
        }
        if !minimal || index == nil {
            let heading = status == "Preview" ? "PREVIEW" : (index == nil ? "NO DATA" : "GEAR")
            label(heading, 14, 64, 87, .white)
        }
        let number = index.map { String($0 + (prefs.bool(forKey:"plusOne") ? 1 : 0)) } ?? "–"
        let y: CGFloat = minimal && index != nil ? 55 : 43
        label(number, number.count > 2 ? 40 : 60, 59, y, .white)
        if direction != 0 {
            label(direction > 0 ? "▲" : "▼", 18, 110, y+5, direction > 0 ? .systemMint : .systemOrange)
        }
    }
}

// A monochrome chainring keeps both arrows legible in light and dark menu bars.
func menuBarIcon() -> NSImage {
    let image = NSImage(size: NSSize(width: 20, height: 20), flipped: false) { rect in
        guard let ctx = NSGraphicsContext.current?.cgContext else { return false }
        ctx.saveGState()
        defer { ctx.restoreGState() }
        ctx.translateBy(x: rect.midX, y: rect.midY)
        NSColor.black.set()
        let rim = NSBezierPath(ovalIn: NSRect(x: -7.5, y: -7.5, width: 15, height: 15))
        rim.lineWidth = 1.8
        rim.stroke()
        for _ in 0..<12 {
            NSBezierPath(roundedRect: NSRect(x: -1.15, y: 7.6, width: 2.3, height: 2),
                         xRadius: 0.45, yRadius: 0.45).fill()
            ctx.rotate(by: .pi / 6)
        }
        for sign: CGFloat in [-1, 1] {
            let arrow = NSBezierPath()
            arrow.move(to: NSPoint(x: -3.8, y: sign))
            arrow.line(to: NSPoint(x: 0, y: 5 * sign))
            arrow.line(to: NSPoint(x: 3.8, y: sign))
            arrow.close()
            arrow.fill()
        }
        return true
    }
    image.isTemplate = true
    image.accessibilityDescription = "ZBike Gears"
    return image
}

final class App: NSObject, NSApplicationDelegate, NSWindowDelegate, NSMenuDelegate {
    let bike = Bike()
    let overlay = Overlay()
    let panel = NSPanel(contentRect: .zero, styleMask: [.borderless, .nonactivatingPanel],
                        backing: .buffered, defer: false)
    let item = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
    var visible = true
    var preview = CommandLine.arguments.contains("--preview")

    func applicationDidFinishLaunching(_ notification: Notification) {
        panel.level = .floating
        panel.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .ignoresCycle]
        panel.isOpaque = false
        panel.backgroundColor = .clear
        panel.hasShadow = false
        panel.hidesOnDeactivate = false
        panel.contentView = overlay
        panel.delegate = self
        let menu = NSMenu()
        menu.delegate = self
        item.button?.image = menuBarIcon()
        item.button?.setAccessibilityLabel("ZBike Gears")
        item.button?.toolTip = "ZBike Gears · Zycle ZBike 2.0"
        menuNeedsUpdate(menu)
        item.menu = menu
        position()
        panel.orderFrontRegardless()
        bike.update = { [weak self] in self?.overlay.display($0, $1) }
        let args = CommandLine.arguments
        if args.contains("--check-ui") {
            if preview { overlay.display(nil, "Preview") }
            menuNeedsUpdate(menu)
            precondition((menu.item(withTitle: "Connect to Bike") != nil) == preview)
            precondition(item.button?.image?.isTemplate == true)
            precondition(menu.item(withTitle: "Launch at Login") != nil)
            precondition(menu.item(withTitle: "Quit ZBike Gears") != nil)
            panel.display()
            print("Panel", panel.frame, "menu items", menu.items.count)
            exit(panel.isVisible && menu.items.count >= 10 ? 0 : 1)
        }
        if preview {
            overlay.display(nil, "Preview")
        } else {
            bike.start()
        }
    }

    func windowDidMove(_ notification: Notification) {
        prefs.set(NSStringFromPoint(panel.frame.origin), forKey: "origin")
    }

    func applicationDidChangeScreenParameters(_ notification: Notification) { position() }

    func position() {
        let scale = prefs.double(forKey: "size")
        let size = NSSize(width: 128*scale, height: 110*scale)
        let saved = prefs.string(forKey: "origin").map { NSPointFromString($0) }
        let screen = NSScreen.screens.first { s in saved.map { s.visibleFrame.contains($0) } ?? false }
        guard let area = (screen ?? NSScreen.main ?? NSScreen.screens.first)?.visibleFrame else { return }
        var point = NSPoint(x: area.minX+40, y: area.minY+64)
        if screen != nil, let saved { point = saved }
        point.x = min(max(area.minX, point.x), area.maxX-size.width)
        point.y = min(max(area.minY, point.y), area.maxY-size.height)
        panel.setFrame(NSRect(origin: point, size: size), display: true)
        panel.ignoresMouseEvents = prefs.bool(forKey: "locked")
        overlay.needsDisplay = true
    }

    func menuNeedsUpdate(_ menu: NSMenu) {
        menu.removeAllItems()
        func add(_ title: String, _ key: String, _ checked: Bool = false) {
            let entry = menu.addItem(withTitle: title, action: #selector(selectItem(_:)), keyEquivalent: "")
            entry.target = self
            entry.representedObject = key
            entry.state = checked ? .on : .off
        }
        menu.addItem(withTitle: "ZBike Gears · macOS · ZBike 2.0", action: nil, keyEquivalent: "")
        if preview {
            add("Connect to Bike", "connect")
        }
        menu.addItem(withTitle: overlay.status, action: nil, keyEquivalent: "")
        menu.addItem(.separator())
        add(visible ? "Hide Overlay" : "Show Overlay", "visible")
        add("Lock Position · Click Through", "locked", prefs.bool(forKey: "locked"))
        add("Reset Position", "reset")
        menu.addItem(.separator())
        add("Number Only", "minimal", prefs.bool(forKey: "minimal"))
        add("Start at 1 (+1)", "plusOne", prefs.bool(forKey: "plusOne"))
        for (key, title, values) in [("size","Size",[0.75,1.0,1.5]), ("opacity","Background",[0.5,0.8,1.0])] {
            if key == "opacity" && prefs.bool(forKey: "minimal") { continue }
            menu.addItem(.separator())
            for value in values {
                add("\(title) · \(Int(value*100))%", "\(key)=\(value)", prefs.double(forKey:key) == value)
            }
        }
        menu.addItem(.separator())
        let login = SMAppService.mainApp.status
        add("Launch at Login", "login", login == .enabled)
        if login == .requiresApproval {
            add("Approve in System Settings…", "approval")
        }
        add("Quit ZBike Gears", "quit")
    }

    @objc func selectItem(_ sender: NSMenuItem) {
        guard let key = sender.representedObject as? String else { return }
        switch key {
        case "connect":
            guard preview else { return }
            preview = false
            overlay.display(nil, "Waiting for Bluetooth")
            bike.start()
        case "approval": SMAppService.openSystemSettingsLoginItems()
        case "login":
            let service = SMAppService.mainApp
            do {
                switch service.status {
                case .enabled: try service.unregister()
                case .requiresApproval: SMAppService.openSystemSettingsLoginItems()
                default:
                    try service.register()
                    if service.status == .requiresApproval {
                        SMAppService.openSystemSettingsLoginItems()
                    }
                }
            } catch {
                let alert = NSAlert(error: error)
                alert.messageText = "Could not change Launch at Login"
                alert.informativeText = error.localizedDescription + " Try moving ZBike Gears to Applications and reopening it."
                alert.runModal()
            }
        case "quit": NSApp.terminate(nil)
        case "visible":
            visible.toggle()
            if visible { panel.orderFrontRegardless() } else { panel.orderOut(nil) }
        case "reset": prefs.removeObject(forKey: "origin")
        case "locked","minimal","plusOne": prefs.set(!prefs.bool(forKey: key), forKey: key)
        default:
            let parts = key.components(separatedBy: "=")
            if parts.count == 2, let value = Double(parts[1]) { prefs.set(value, forKey: parts[0]) }
        }
        position()
    }
}

if CommandLine.arguments.count == 3 && CommandLine.arguments[1] == "--replay" {
    let raw = try String(contentsOfFile: CommandLine.arguments[2], encoding: .utf8)
    var last: Int?
    for line in raw.split(separator: "\n") {
        guard let row = try JSONSerialization.jsonObject(with: Data(line.utf8)) as? [String:Any],
              row["event"] as? String == "value", row["service"] as? String == GearPacket.service,
              row["char"] as? String == GearPacket.characteristic, let hex = row["hex"] as? String,
              hex.utf8.count == 40 else { continue }
        var data = Data()
        var digits = hex[...]
        while !digits.isEmpty, let byte = UInt8(digits.prefix(2), radix: 16) {
            data.append(byte)
            digits = digits.dropFirst(2)
        }
        if let value = GearPacket.decode(data), last != value { print(value); last = value }
    }
    exit(last == nil ? 1 : 0)
}
let app = NSApplication.shared
let delegate = App()
app.setActivationPolicy(.accessory)
app.delegate = delegate
app.run()
