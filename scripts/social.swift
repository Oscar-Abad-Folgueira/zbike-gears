import AppKit

// Compose the repository card from the app icon and the original ride screenshot.
let bitmap = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: 1280, pixelsHigh: 640,
    bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false,
    colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: bitmap)!
NSGraphicsContext.current?.imageInterpolation = .high
NSColor(srgbRed: 0.045, green: 0.076, blue: 0.117, alpha: 1).setFill()
NSRect(x: 0, y: 0, width: 1280, height: 640).fill()
func label(_ text: String, _ x: CGFloat, _ y: CGFloat, _ size: CGFloat,
           _ weight: NSFont.Weight, _ color: NSColor) {
    text.draw(at: NSPoint(x: x, y: y), withAttributes: [
        .font: NSFont.systemFont(ofSize: size, weight: weight), .foregroundColor: color])
}
let mint = NSColor(srgbRed: 0.1, green: 0.94, blue: 0.74, alpha: 1)
let icon = NSImage(contentsOfFile: "docs/images/icon.png")!
icon.draw(in: NSRect(x: 44, y: 503, width: 126, height: 126))
label("ZBike Gears", 184, 532, 58, .bold, .white)
label("ZYCLE ZBIKE 2.0    /    macOS", 720, 576, 20, .bold, mint)
label("See your gear as you ride", 718, 526, 36, .semibold, .white)
let shot = NSImage(contentsOfFile: "docs/images/zwift.jpg")!
let width: CGFloat = 1176
let frame = NSRect(x: 52, y: 33, width: width, height: 457)
NSBezierPath(roundedRect: frame, xRadius: 24, yRadius: 24).addClip()
shot.draw(in: NSRect(x: frame.minX, y: frame.minY, width: width,
                    height: width * shot.size.height / shot.size.width))
NSGraphicsContext.current = nil
let jpg = bitmap.representation(using: .jpeg, properties: [.compressionFactor: 0.94])!
precondition(jpg.count < 1_000_000)
try jpg.write(to: URL(fileURLWithPath: "docs/images/social-preview.jpg"))
