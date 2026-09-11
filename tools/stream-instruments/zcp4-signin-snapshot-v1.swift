// PROVES: Captures actual local WebKit sign-in render and viewport dimensions; no human visual verdict.
// PAID-FAILURE: connection-program-682 requires rendered evidence beyond route/template existence.
// proven-at: rodriveracom/zeoconnect@67335bc20c6775702127b066c88f1c68c20b346c
import AppKit
import WebKit

final class Capture: NSObject, WKNavigationDelegate {
    let web: WKWebView
    let destination: String
    init(width: Double, height: Double, destination: String) {
        self.destination = destination
        web = WKWebView(frame: NSRect(x: 0, y: 0, width: width, height: height))
        super.init()
        web.navigationDelegate = self
    }
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            webView.evaluateJavaScript("JSON.stringify({width:innerWidth,scrollWidth:document.documentElement.scrollWidth,height:document.documentElement.scrollHeight,title:document.title})") { result, error in
                if let result = result { print(result) }
                if error != nil { exit(2) }
                let config = WKSnapshotConfiguration()
                config.rect = webView.bounds
                webView.takeSnapshot(with: config) { image, error in
                    guard error == nil, let data = image?.tiffRepresentation,
                          let bitmap = NSBitmapImageRep(data: data),
                          let png = bitmap.representation(using: .png, properties: [:]) else { exit(3) }
                    do { try png.write(to: URL(fileURLWithPath: self.destination)); exit(0) }
                    catch { exit(4) }
                }
            }
        }
    }
    func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) { exit(5) }
}
let app = NSApplication.shared
app.setActivationPolicy(.prohibited)
app.appearance = NSAppearance(named: CommandLine.arguments[4] == "dark" ? .darkAqua : .aqua)
let capture = Capture(width: Double(CommandLine.arguments[1])!, height: Double(CommandLine.arguments[2])!, destination: CommandLine.arguments[3])
capture.web.load(URLRequest(url: URL(string: "http://127.0.0.1:18768/signin")!))
DispatchQueue.main.asyncAfter(deadline: .now() + 20) { exit(6) }
app.run()
