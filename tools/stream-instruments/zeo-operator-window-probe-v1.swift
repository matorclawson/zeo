import AppKit
import ApplicationServices
import Vision

func attr(_ element: AXUIElement, _ key: String) -> AnyObject? {
    var value: CFTypeRef?
    guard AXUIElementCopyAttributeValue(element, key as CFString, &value) == .success else { return nil }
    return value
}
func text(_ element: AXUIElement, _ key: String) -> String { attr(element, key) as? String ?? "" }
func walk(_ element: AXUIElement, depth: Int = 0) -> [AXUIElement] {
    var visited: [AXUIElement] = []
    func visit(_ node: AXUIElement, _ level: Int) {
        guard level < 32, visited.count < 4000, !visited.contains(where: { CFEqual($0, node) }) else { return }
        visited.append(node)
        let children = attr(node, kAXChildrenAttribute) as? [AXUIElement] ?? []
        let windows = attr(node, kAXWindowsAttribute) as? [AXUIElement] ?? []
        for child in windows + children { visit(child, level + 1) }
    }
    visit(element, depth)
    return visited
}
let args = CommandLine.arguments
precondition(args.count >= 3)
if args[2] == "environment" {
    let record: [String: Bool] = [
        "screen_locked": (CGSessionCopyCurrentDictionary() as? [String: Any])?["CGSSessionScreenIsLocked"] as? Bool ?? false,
        "ax_trusted": AXIsProcessTrusted(),
        "screen_capture_allowed": CGPreflightScreenCaptureAccess()
    ]
    let data = try JSONSerialization.data(withJSONObject: record, options: [.sortedKeys])
    print(String(decoding: data, as: UTF8.self))
    exit(0)
}
if args[1] == "ocr" {
    let request = VNRecognizeTextRequest()
    request.recognitionLevel = .accurate
    try VNImageRequestHandler(url: URL(fileURLWithPath: args[2])).perform([request])
    print((request.results ?? []).compactMap { $0.topCandidates(1).first?.string }.joined(separator: "\n"))
    exit(0)
}
if args[2] == "diagnose" {
    let pid = pid_t(args[1])!
    let app = AXUIElementCreateApplication(pid)
    AXUIElementSetMessagingTimeout(app, 2)
    var record: [String: Any] = ["pid": Int(pid), "ax_trusted": AXIsProcessTrusted(), "screen_capture_allowed": CGPreflightScreenCaptureAccess()]
    record["screen_locked"] = (CGSessionCopyCurrentDictionary() as? [String: Any])?["CGSSessionScreenIsLocked"] as? Bool ?? false
    if let running = NSRunningApplication(processIdentifier: pid) {
        record["bundle_id"] = running.bundleIdentifier ?? ""
        record["active"] = running.isActive
        record["hidden"] = running.isHidden
        record["activation_policy"] = running.activationPolicy.rawValue
    }
    for key in [kAXRoleAttribute, kAXWindowsAttribute, kAXChildrenAttribute] {
        var value: CFTypeRef?
        let status = AXUIElementCopyAttributeValue(app, key as CFString, &value)
        record[key + "_error"] = status.rawValue
        if let elements = value as? [AXUIElement] { record[key + "_count"] = elements.count }
        if let value = value as? String { record[key] = value }
    }
    let windows = CGWindowListCopyWindowInfo(.optionAll, kCGNullWindowID) as? [[String: Any]] ?? []
    record["cg_windows"] = windows.filter { ($0[kCGWindowOwnerPID as String] as? Int) == Int(pid) }
    record["nodes"] = walk(app).prefix(200).map { element in
        var row: [String: Any] = [:]
        for key in [kAXRoleAttribute, kAXTitleAttribute, kAXValueAttribute, kAXChildrenAttribute] {
            var value: CFTypeRef?
            let status = AXUIElementCopyAttributeValue(element, key as CFString, &value)
            row[key + "_error"] = status.rawValue
            if let value = value as? String { row[key] = value }
            if let elements = value as? [AXUIElement] { row[key + "_count"] = elements.count }
        }
        return row
    }
    let data = try JSONSerialization.data(withJSONObject: record, options: [.prettyPrinted, .sortedKeys])
    print(String(decoding: data, as: UTF8.self))
    exit(0)
}
if (CGSessionCopyCurrentDictionary() as? [String: Any])?["CGSSessionScreenIsLocked"] as? Bool == true {
    fputs("Operator desktop is locked; window automation cannot establish control state. Unlock the GUI session.\n", stderr)
    exit(3)
}
guard AXIsProcessTrusted() else { fputs("Accessibility permission unavailable to window probe\n", stderr); exit(2) }
let pid = pid_t(args[1])!
let app = AXUIElementCreateApplication(pid)
let nodes = walk(app)
let action = args[2]
func matches(_ e: AXUIElement, _ needle: String) -> Bool {
    [kAXTitleAttribute, kAXValueAttribute, kAXDescriptionAttribute, kAXIdentifierAttribute].contains { text(e, $0).contains(needle) }
}
switch action {
case "resize":
    guard let window = (attr(app,kAXWindowsAttribute) as? [AXUIElement] ?? []).first(where: { text($0,kAXTitleAttribute) == "Zeo" }) else { exit(4) }
    var size = CGSize(width: Double(args[3])!, height: Double(args[4])!)
    let value = AXValueCreate(.cgSize, &size)!
    precondition(AXUIElementSetAttributeValue(window,kAXSizeAttribute as CFString,value) == .success)
case "key":
    guard let running = NSRunningApplication(processIdentifier: pid) else { exit(4) }
    running.activate(options: [.activateAllWindows])
    let key = CGKeyCode(args[3])!
    let flags = CGEventFlags(rawValue: UInt64(args[4])!)
    let down = CGEvent(keyboardEventSource: nil, virtualKey: key, keyDown: true)!
    let up = CGEvent(keyboardEventSource: nil, virtualKey: key, keyDown: false)!
    down.flags = flags; up.flags = flags
    down.post(tap: .cghidEventTap); up.post(tap: .cghidEventTap)
case "type":
    guard let input = nodes.first(where: { matches($0,args[3]) && ["AXTextField","AXTextArea"].contains(text($0,kAXRoleAttribute)) }) else { exit(4) }
    precondition(AXUIElementSetAttributeValue(input,kAXValueAttribute as CFString,args[4] as CFString) == .success)
case "click":
    guard let button = nodes.first(where: { matches($0,args[3]) && text($0,kAXRoleAttribute) == "AXButton" }),
          let raw = attr(button,kAXPositionAttribute), CFGetTypeID(raw) == AXValueGetTypeID() else { exit(4) }
    var point = CGPoint.zero
    AXValueGetValue(raw as! AXValue,.cgPoint,&point)
    point.x += 8; point.y += 8
    CGEvent(mouseEventSource: nil,mouseType: .leftMouseDown,mouseCursorPosition: point,mouseButton: .left)?.post(tap: .cghidEventTap)
    CGEvent(mouseEventSource: nil,mouseType: .leftMouseUp,mouseCursorPosition: point,mouseButton: .left)?.post(tap: .cghidEventTap)
case "dump":
    for e in nodes {
        let role = text(e, kAXRoleAttribute)
        if ["AXWindow","AXButton","AXCheckBox","AXRow","AXStaticText","AXScrollBar","AXScrollArea"].contains(role) {
            print(role, text(e,kAXTitleAttribute), text(e,kAXDescriptionAttribute), text(e,kAXIdentifierAttribute), role == "AXStaticText" ? text(e,kAXValueAttribute) : "")
        }
    }
case "has":
    print(nodes.contains { matches($0,args[3]) })
case "has-row":
    print(nodes.contains { text($0,kAXRoleAttribute) == "AXRow" && walk($0).contains { text($0,kAXValueAttribute) == args[3] || text($0,kAXTitleAttribute) == args[3] } })
case "screen":
    let values = nodes.filter { text($0,kAXRoleAttribute) == "AXTextArea" }.map { text($0,kAXValueAttribute) }
    guard !values.isEmpty else { fputs("No terminal AXTextArea is exposed.\n",stderr); exit(4) }
    print(values.joined(separator: "\n"))
case "observed":
    print(nodes.filter { text($0,kAXRoleAttribute) == "AXStaticText" }.map { text($0,kAXValueAttribute) }.filter { $0.hasPrefix("Observed ") }.joined(separator: "\n"))
case "selected":
    let rows = nodes.filter { text($0,kAXRoleAttribute) == "AXRow" && (attr($0,kAXSelectedAttribute) as? Bool ?? false) }
    print(rows.flatMap { walk($0) }.filter { text($0,kAXRoleAttribute) == "AXStaticText" }.map { text($0,kAXValueAttribute) }.joined(separator: "\n"))
case "selected-admission":
    let rows = nodes.filter { text($0,kAXRoleAttribute) == "AXRow" && (attr($0,kAXSelectedAttribute) as? Bool ?? false) }
    guard rows.count == 1 else { fputs("Expected one selected admission row.\n",stderr); exit(4) }
    let prefix = "console-admission-"
    let identities = Set(walk(rows[0]).map { text($0,kAXIdentifierAttribute) }.filter { $0.hasPrefix(prefix) }.map { String($0.dropFirst(prefix.count)) })
    guard identities.count == 1, let identity = identities.first, !identity.isEmpty else {
        fputs("Selected row has no unique full admission identity.\n",stderr); exit(4)
    }
    print(identity)
case "press":
    let e = nodes.first { matches($0,args[3]) && ["AXButton","AXCheckBox"].contains(text($0,kAXRoleAttribute)) }!
    precondition(AXUIElementPerformAction(e,kAXPressAction as CFString) == .success)
case "select":
    let row = nodes.first { text($0,kAXRoleAttribute) == "AXRow" && walk($0).contains { matches($0,args[3]) } }!
    precondition(AXUIElementSetAttributeValue(row,kAXSelectedAttribute as CFString,kCFBooleanTrue) == .success)
case "scroll":
    guard let area = nodes.first(where: { element in
        let children = attr(element,kAXChildrenAttribute) as? [AXUIElement] ?? []
        return text(element,kAXRoleAttribute) == "AXScrollArea" && children.filter { text($0,kAXRoleAttribute) == "AXScrollBar" }.count == 2 && walk(element).contains { text($0,kAXRoleAttribute) == "AXTextArea" }
    }) else { fputs("No terminal viewport with two outer scrollbars is exposed.\n",stderr); exit(4) }
    let children = attr(area,kAXChildrenAttribute) as? [AXUIElement] ?? []
    for bar in children.filter({ text($0,kAXRoleAttribute) == "AXScrollBar" }) {
        let horizontal = text(bar,kAXOrientationAttribute) == kAXHorizontalOrientationValue
        let value = Double(args[horizontal ? 3 : 4])! as CFNumber
        precondition(AXUIElementSetAttributeValue(bar,kAXValueAttribute as CFString,value) == .success)
    }
case "window":
    let infos = CGWindowListCopyWindowInfo(.optionAll,kCGNullWindowID) as? [[String:Any]] ?? []
    // Screen capture is authorized before this action. macOS also attributes
    // offscreen menu-strip windows to this PID; layer zero alone is ambiguous.
    let candidates = infos.filter {
        ($0[kCGWindowOwnerPID as String] as? Int) == Int(pid) &&
        ($0[kCGWindowLayer as String] as? Int) == 0 &&
        ($0[kCGWindowIsOnscreen as String] as? Bool) == true &&
        ($0[kCGWindowName as String] as? String) == "Zeo"
    }
    guard CGPreflightScreenCaptureAccess(), candidates.count == 1,
          let number = candidates[0][kCGWindowNumber as String] else {
        fputs("Expected one authorized onscreen Zeo window for this PID.\n", stderr)
        exit(4)
    }
    print(number)
case "close":
    let window = (attr(app,kAXWindowsAttribute) as? [AXUIElement] ?? []).first { text($0,kAXTitleAttribute) == "Zeo" }!
    let button = attr(window,kAXCloseButtonAttribute) as! AXUIElement
    precondition(AXUIElementPerformAction(button,kAXPressAction as CFString) == .success)
default: fatalError("unsupported proof action")
}

