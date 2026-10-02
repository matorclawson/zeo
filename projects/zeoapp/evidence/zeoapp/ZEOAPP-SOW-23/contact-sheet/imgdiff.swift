// Compares two PNGs pixel by pixel. Prints: changed-pixel count, total, and the changed region's bounding box.
// usage: swift imgdiff.swift <before.png> <after.png>   (a pixel changes when any channel differs by more than 8 of 255)
import CoreGraphics
import Foundation
import ImageIO

func pixels(_ path: String) -> (Int, Int, [UInt8])? {
    guard let src = CGImageSourceCreateWithURL(URL(fileURLWithPath: path) as CFURL, nil),
          let img = CGImageSourceCreateImageAtIndex(src, 0, nil) else { return nil }
    let w = img.width, h = img.height
    var buf = [UInt8](repeating: 0, count: w * h * 4)
    let ok = buf.withUnsafeMutableBytes { raw -> Bool in
        guard let ctx = CGContext(data: raw.baseAddress, width: w, height: h, bitsPerComponent: 8, bytesPerRow: w * 4,
                                  space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else { return false }
        ctx.draw(img, in: CGRect(x: 0, y: 0, width: w, height: h)); return true
    }
    return ok ? (w, h, buf) : nil
}
let args = CommandLine.arguments
var i = 1
while i + 1 < args.count {
    let a = args[i], b = args[i + 1]; i += 2
    guard let (w1, h1, p1) = pixels(a), let (w2, h2, p2) = pixels(b) else { print("UNREADABLE \(a) \(b)"); continue }
    guard w1 == w2, h1 == h2 else { print("SIZE \(w1)x\(h1) \(w2)x\(h2) \(b)"); continue }
    var n = 0, x0 = w1, y0 = h1, x1 = -1, y1 = -1
    for y in 0..<h1 { for x in 0..<w1 {
        let o = (y * w1 + x) * 4
        if abs(Int(p1[o]) - Int(p2[o])) > 8 || abs(Int(p1[o+1]) - Int(p2[o+1])) > 8 || abs(Int(p1[o+2]) - Int(p2[o+2])) > 8 {
            n += 1; x0 = min(x0, x); y0 = min(y0, y); x1 = max(x1, x); y1 = max(y1, y)
        }
    } }
    print(n == 0 ? "SAME 0 \(w1 * h1) - \(b)" : "DIFF \(n) \(w1 * h1) \(x0),\(y0)-\(x1),\(y1) \(b)")
}
