import AppKit

// Render a chainring with the same shift symbols as the overlay.
let folder = URL(fileURLWithPath: CommandLine.arguments[1])
for size in [16, 32, 128, 256, 512] {
    for multiplier in [1,2] {
        let n = size * multiplier
        let image = NSBitmapImageRep(bitmapDataPlanes:nil, pixelsWide:n, pixelsHigh:n,
            bitsPerSample:8, samplesPerPixel:4, hasAlpha:true, isPlanar:false,
            colorSpaceName:.deviceRGB, bytesPerRow:0, bitsPerPixel:0)!
        NSGraphicsContext.saveGraphicsState()
        NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep:image)!
        let ctx = NSGraphicsContext.current!.cgContext
        let scale = CGFloat(n) / 1024
        ctx.scaleBy(x:scale,y:scale)
        ctx.translateBy(x:512,y:512)
        let base = NSBezierPath(roundedRect:NSRect(x:-422,y:-422,width:844,height:844),
                                xRadius:185,yRadius:185)
        NSGradient(starting:NSColor(srgbRed:0.14,green:0.24,blue:0.32,alpha:1),
                   ending:NSColor(srgbRed:0.02,green:0.04,blue:0.09,alpha:1))!.draw(in:base,angle:-90)
        NSColor.white.set()
        for _ in 0..<12 {
            NSBezierPath(roundedRect:NSRect(x:-41,y:257,width:82,height:67),
                         xRadius:16,yRadius:16).fill()
            ctx.rotate(by:.pi/6)
        }
        let ring = NSBezierPath(ovalIn:NSRect(x:-255,y:-255,width:510,height:510))
        ring.lineWidth = 66
        ring.stroke()
        for up in [true,false] {
            let sign:CGFloat = up ? 1 : -1
            let arrow = NSBezierPath()
            arrow.move(to:NSPoint(x:-111,y:44*sign))
            arrow.line(to:NSPoint(x:0,y:157*sign))
            arrow.line(to:NSPoint(x:111,y:44*sign))
            arrow.close()
            arrow.lineJoinStyle = .round
            arrow.lineWidth = 24
            (up ? NSColor(srgbRed:0.1,green:0.94,blue:0.74,alpha:1)
                : NSColor(srgbRed:1,green:0.55,blue:0.09,alpha:1)).set()
            arrow.fill()
            arrow.stroke()
        }
        NSGraphicsContext.restoreGraphicsState()
        let suffix = multiplier == 2 ? "@2x" : ""
        let name = "icon_\(size)x\(size)\(suffix).png"
        try image.representation(using:.png,properties:[:])!.write(to:folder.appendingPathComponent(name))
    }
}
