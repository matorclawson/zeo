// PROVES: production SwiftUI view composition using labelled review data.
// PAID-FAILURE: a hosted render must never be represented as a desktop screenshot.
// proven-at: candidate; method follows VisualEvidenceRenderer.renderHosted bytes.
import AppKit
import SwiftUI

@main
struct OperatorCompositionRenderer {
    @MainActor
    static func main() async {
        guard CommandLine.arguments.count == 7 else { exit(64) }
        let args = CommandLine.arguments
        guard let width = Double(args[4]), let height = Double(args[5]), width >= 760, height >= 600 else { exit(64) }
        let app = NSApplication.shared
        app.setActivationPolicy(.accessory)
        let store = OperatorStore(loadConnection: false)
        store.loadReviewScenario(args[1])
        switch args[2] {
        case "today": store.week = false
        case "week": store.week = true
        case "shutdown": await store.ratify(); await store.closeShift()
        case "work": await store.open(store.decisions[0])
        case "meeting": store.destination = .meetings
        case "source": await store.open(store.decisions[0]); store.showMeeting = true
        case "history": await store.open(store.decisions[0]); await store.submitReviewedChange(); store.destination = .history
        case "details": await store.open(store.decisions[0]); store.showDetails = true
        default: exit(64)
        }
        let bounds = NSRect(x:0,y:0,width:width,height:height)
        let window = NSWindow(contentRect:bounds,styleMask:[.titled,.closable,.resizable],backing:.buffered,defer:false)
        window.appearance = NSAppearance(named: args[3] == "dark" ? .darkAqua : .aqua)
        let host = NSHostingView(rootView: VStack(spacing:0) {
            Text("NATIVE COMPOSITION · REDUCED TRANSPARENCY · NOT A WINDOW SCREENSHOT")
              .font(.system(size:11,weight:.medium)).padding(8).frame(maxWidth:.infinity)
              .foregroundStyle(.white).background(Color.black)
            OperatorShell(store:store)
        }.frame(width:width,height:height).environment(\.accessibilityReduceTransparency,true).environment(\.colorScheme,args[3] == "dark" ? .dark : .light))
        host.frame = bounds
        window.contentView = host
        window.makeKeyAndOrderFront(nil)
        app.activate(ignoringOtherApps: true)
        host.layoutSubtreeIfNeeded()
        do { try await Task.sleep(for:.milliseconds(1400)) } catch { exit(1) }
        host.layoutSubtreeIfNeeded()
        guard let bitmap = host.bitmapImageRepForCachingDisplay(in:host.bounds) else { exit(1) }
        host.cacheDisplay(in:host.bounds,to:bitmap)
        guard let png = bitmap.representation(using:.png,properties:[:]) else { exit(1) }
        do { try png.write(to:URL(fileURLWithPath:args[6]),options:.withoutOverwriting) } catch { exit(1) }
        window.orderOut(nil)
        print("Hosted production view rendered; no desktop screenshot or interaction verdict claimed.")
    }
}
