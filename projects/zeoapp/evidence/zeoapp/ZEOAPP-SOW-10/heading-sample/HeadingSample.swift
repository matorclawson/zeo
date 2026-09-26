import AppKit
// Renders heading levels 1-4 and body text through OperatorDocumentAdapter, for the operator to judge.
@main enum HeadingSample {
    @MainActor static func main() throws {
        _ = NSApplication.shared
        typealias B = OperatorDocument.Block
        let doc = OperatorDocument(schema: 5, blocks: [
            B(id: "1", style: "heading", runs: [.init(text: "Level 1 · ZEOAPP-SOW-09: contract v1")]),
            B(id: "b1", runs: [.init(text: "Body text at 14 pt. The steward rules on the design; the operator judges every screen.")]),
            B(id: "2", style: "subheading", runs: [.init(text: "Level 2 · 3. Steward r3, carried out as follow-ups")]),
            B(id: "b2", runs: [.init(text: "A paragraph under level 2, with "), .init(text: "a bold phrase", marks: ["bold"]), .init(text: " to compare against level 4.")]),
            B(id: "3", style: "heading3", runs: [.init(text: "Level 3 · 3.1 The gate follow-up")]),
            B(id: "b3", runs: [.init(text: "A paragraph under level 3.")]),
            B(id: "4", style: "heading4", runs: [.init(text: "Level 4 · What make verify ran")]),
            B(id: "b4", runs: [.init(text: "A paragraph under level 4, which must never look smaller than this text.")]),
        ])
        precondition(doc.supported)
        let text = OperatorDocumentAdapter.attributed(doc)
        for appearance in [NSAppearance.Name.aqua, .darkAqua] {
            let view = NSTextView(frame: NSRect(x: 0, y: 0, width: 640, height: 430))
            view.appearance = NSAppearance(named: appearance)
            view.textContainerInset = NSSize(width: 24, height: 24)
            view.drawsBackground = true
            view.backgroundColor = appearance == .aqua ? .white : NSColor(srgbRed: 0x2D/255, green: 0x2B/255, blue: 0x31/255, alpha: 1)
            view.textStorage?.setAttributedString(text)
            view.layoutManager?.ensureLayout(for: view.textContainer!)
            let name = appearance == .aqua ? "light" : "dark"
            try view.dataWithPDF(inside: view.bounds).write(to: URL(fileURLWithPath: CommandLine.arguments[1] + "/heading-levels-\(name).pdf"))
        }
        print("wrote heading-levels-light.pdf and heading-levels-dark.pdf")
    }
}
