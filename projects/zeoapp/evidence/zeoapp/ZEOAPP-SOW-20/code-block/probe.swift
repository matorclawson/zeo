import AppKit
@main enum Probe { @MainActor static func main() {
    _ = NSApplication.shared
    let doc = OperatorMarkdownImport.document(markdown: "Before\n\n```\nzeo intake add\n```\n\nAfter", splitFrontmatter: false).document
    for (tk1, fullWidth) in [(true, false), (true, true), (false, false), (false, true)] {
        let view = tk1 ? NSTextView(usingTextLayoutManager: false) : NSTextView()
        view.frame = NSRect(x: 0, y: 0, width: 400, height: 200)
        view.drawsBackground = false
        let text = NSMutableAttributedString(attributedString: OperatorDocumentAdapter.reading(doc))
        if fullWidth {
            text.enumerateAttribute(.paragraphStyle, in: NSRange(location: 0, length: text.length)) { value, range, _ in
                guard let style = value as? NSParagraphStyle, let block = style.textBlocks.first else { return }
                block.setValue(100, type: .percentageValueType, for: .width)
                block.backgroundColor = .systemRed
            }
        } else {
            text.enumerateAttribute(.paragraphStyle, in: NSRange(location: 0, length: text.length)) { value, _, _ in
                (value as? NSParagraphStyle)?.textBlocks.first?.backgroundColor = .systemRed
            }
        }
        view.textStorage?.setAttributedString(text)
        view.layoutManager?.ensureLayout(for: view.textContainer!)
        let rep = view.bitmapImageRepForCachingDisplay(in: view.bounds)!
        view.cacheDisplay(in: view.bounds, to: rep)
        // sample a column near the left edge across the height; count reddish pixels
        var red = 0
        for y in 0..<rep.pixelsHigh { for x in [2, 200, 390] { if let c = rep.colorAt(x: x, y: y)?.usingColorSpace(.sRGB), c.redComponent > 0.8, c.greenComponent < 0.5, c.alphaComponent > 0.5 { red += 1 } } }
        print("TextKit \(tk1 ? 1 : 2) fullWidth=\(fullWidth): red samples \(red), textLayoutManager \(view.textLayoutManager == nil ? "nil" : "set")")
    }
} }
