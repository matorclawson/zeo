// PROVES: exact HTML composition renders to an original WebKit PNG at a named viewport.
// PAID-FAILURE: source-only visual claims concealed an undesigned console.
// proven-at: issue614 Operator design packet records the rendered artifacts.
import AppKit
import WebKit

final class Renderer: NSObject, WKNavigationDelegate {
    let view: WKWebView
    let window: NSWindow
    let output: URL
    let options: String

    init(input: URL, output: URL, width: Double, height: Double, options: String) {
        self.output = output
        self.options = options
        let frame = NSRect(x: 0, y: 0, width: width, height: height)
        view = WKWebView(frame: frame)
        window = NSWindow(contentRect: frame, styleMask: [.borderless], backing: .buffered, defer: false)
        super.init()
        window.contentView = view
        view.navigationDelegate = self
        view.loadFileURL(input, allowingReadAccessTo: input.deletingLastPathComponent())
    }

    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        webView.evaluateJavaScript("{const s=document.createElement('style');s.textContent='*{transition:none!important;animation:none!important}';document.head.appendChild(s)}; configure(\(options))") { _, error in
            if let error { self.fail(String(describing: error)); return }
            webView.evaluateJavaScript("JSON.stringify(['html','body','.nav.active','.tool','.artifact-button'].map(s=>{let e=document.querySelector(s),c=getComputedStyle(e);return {s,color:c.color,bg:c.backgroundColor,paper:c.getPropertyValue('--paper'),scheme:c.colorScheme}}))") { result, error in
                print("STYLE RECEIPT \(String(describing: result)) error=\(String(describing: error))")
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                let config = WKSnapshotConfiguration()
                config.rect = self.view.bounds
                config.snapshotWidth = NSNumber(value: Double(self.view.bounds.width))
                self.view.takeSnapshot(with: config) { image, error in
                    guard error == nil, let image, let tiff = image.tiffRepresentation,
                          let bitmap = NSBitmapImageRep(data: tiff),
                          let png = bitmap.representation(using: .png, properties: [:])
                    else { self.fail("snapshot failed: \(String(describing: error))"); return }
                    do {
                        try png.write(to: self.output, options: .withoutOverwriting)
                        print("RENDERED STATIC MOCK \(self.output.path) \(bitmap.pixelsWide)x\(bitmap.pixelsHigh) \(png.count) bytes")
                        NSApplication.shared.terminate(nil)
                    } catch { self.fail(String(describing: error)) }
                }
            }
        }
    }

    func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
        fail(String(describing: error))
    }

    func fail(_ text: String) {
        FileHandle.standardError.write(Data((text + "\n").utf8))
        exit(1)
    }
}

guard CommandLine.arguments.count == 7,
      let width = Double(CommandLine.arguments[3]),
      let height = Double(CommandLine.arguments[4]),
      width >= 600, height >= 500
else { fatalError("usage: render input.html output.png width height dark|light managed|mirror|artifact") }
let app = NSApplication.shared
app.setActivationPolicy(.prohibited)
let options = "{dark: \(CommandLine.arguments[5] == "dark"), mirror: \(CommandLine.arguments[6] == "mirror"), artifact: \(CommandLine.arguments[6] == "artifact")}"
let renderer = Renderer(input: URL(fileURLWithPath: CommandLine.arguments[1]), output: URL(fileURLWithPath: CommandLine.arguments[2]), width: width, height: height, options: options)
DispatchQueue.main.asyncAfter(deadline: .now() + 25) { renderer.fail("render timeout") }
app.run()
