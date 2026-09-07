## PR 90 exact-source packet — part 2 of 3

Created 2026-09-07. Historical merged baseline `91da4f8401501b47197769e7177ce7bbbbd1b674`; identical tree to reviewed head `f5a6b077561507de8aa1d064c25d946764d8da76`. These bytes are supplied for inspection, not endorsed as defect-free. Postmerge adversarial tests have now confirmed two defects in this baseline: expired admissions poison the roster, and promoted `bytes.Buffer.ReadFrom` bypasses the output cap. The follow-up patch and RED/GREEN evidence will be supplied separately. Configured admission does not validate organizational authority.

### `app/ZEOPlayground/OperatorConsole.swift`

SHA-256: `f197c807019e79573ea926c552fbc8dcd7c93d85db15e5da2bd94eb3cb867e9a`. Complete file at merge.

```swift
#if ZEO_OPERATOR_CONSOLE
import SwiftUI
import AppKit
import Darwin
import ZEOConsoleRenderer

struct ConsoleSeat: Decodable, Identifiable, Sendable {
    let id: String
    let organization: String
    let project: String
    let seat: String
    let expires_at: String
    let access: String
}

struct ConsoleSnapshot: Decodable, Sendable {
    let id: String
    let observed_at: String
    let columns: Int
    let rows: Int
    let cursor_x: Int
    let cursor_y: Int
    let screen: Data
}

enum ConsoleSocket {
    struct Failure: Error, LocalizedError {
        let message: String
        var errorDescription: String? { message }
    }

    /// A local Unix socket only. The selected runtime is in the same-user trust
    /// domain. This does not authenticate a human or grant organizational access.
    static func call<T: Decodable & Sendable>(_ socketPath: String, method: String,
                                              id: String? = nil) throws -> T {
        let fd = Darwin.socket(AF_UNIX, SOCK_STREAM, 0)
        guard fd >= 0 else { throw Failure(message: "Cannot open the runtime connection.") }
        defer { Darwin.close(fd) }
        var timeout = timeval(tv_sec: 3, tv_usec: 0)
        var one: Int32 = 1
        setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &timeout, socklen_t(MemoryLayout.size(ofValue: timeout)))
        setsockopt(fd, SOL_SOCKET, SO_SNDTIMEO, &timeout, socklen_t(MemoryLayout.size(ofValue: timeout)))
        setsockopt(fd, SOL_SOCKET, SO_NOSIGPIPE, &one, socklen_t(MemoryLayout.size(ofValue: one)))
        var address = sockaddr_un()
        address.sun_family = sa_family_t(AF_UNIX)
        address.sun_len = UInt8(MemoryLayout<sockaddr_un>.size)
        let path = Array(socketPath.utf8) + [0]
        guard path.count <= MemoryLayout.size(ofValue: address.sun_path) else {
            throw Failure(message: "The runtime socket path is too long.")
        }
        withUnsafeMutableBytes(of: &address.sun_path) { $0.copyBytes(from: path) }
        let connected = withUnsafePointer(to: &address) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) {
                Darwin.connect(fd, $0, socklen_t(MemoryLayout<sockaddr_un>.size))
            }
        }
        guard connected == 0 else { throw Failure(message: "Runtime unavailable. Reconnect when it is running.") }
        var uid: uid_t = 0
        var gid: gid_t = 0
        guard getpeereid(fd, &uid, &gid) == 0, uid == getuid() else {
            throw Failure(message: "Runtime belongs to a different local user.")
        }
        let requestID = UUID().uuidString
        let params: [String: String] = id.map { ["id": $0] } ?? [:]
        let body = try JSONSerialization.data(withJSONObject: [
            "api_version": 1, "request_id": requestID, "method": method, "params": params
        ])
        var length = UInt32(body.count).bigEndian
        var packet = withUnsafeBytes(of: &length) { Data($0) }
        packet.append(body)
        try packet.withUnsafeBytes { raw in
            var offset = 0
            while offset < raw.count {
                let written = Darwin.write(fd, raw.baseAddress!.advanced(by: offset), raw.count - offset)
                if written < 0 && errno == EINTR { continue }
                guard written > 0 else { throw Failure(message: "Runtime connection interrupted.") }
                offset += written
            }
        }
        func read(_ count: Int) throws -> Data {
            var bytes = [UInt8](repeating: 0, count: count)
            try bytes.withUnsafeMutableBytes { raw in
                var offset = 0
                while offset < count {
                    let received = Darwin.read(fd, raw.baseAddress!.advanced(by: offset), count - offset)
                    if received < 0 && errno == EINTR { continue }
                    guard received > 0 else { throw Failure(message: "Runtime connection interrupted.") }
                    offset += received
                }
            }
            return Data(bytes)
        }
        let header = try read(4)
        let size = header.reduce(0) { ($0 << 8) | Int($1) }
        guard size > 0 && size <= 1 << 20 else { throw Failure(message: "Runtime response exceeded its limit.") }
        let data = try read(size)
        guard let envelope = try JSONSerialization.jsonObject(with: data) as? [String: Any],
              envelope["api_version"] as? Int == 1, envelope["request_id"] as? String == requestID else {
            throw Failure(message: "Runtime response did not match this request.")
        }
        if let error = envelope["error"] as? [String: String] {
            let detail = error["message"] ?? ""
            let explanation: String
            switch detail {
            case "console.endpoint_changed": explanation = "The admitted process changed. Its replacement is not admitted to this view."
            case "console.admission_expired": explanation = "This console's viewing permission has expired."
            case "console.admission_changed", "console.admission_unavailable": explanation = "This console's admission was withdrawn or changed."
            case "console.geometry_changed": explanation = "The pane changed size during capture. Reconnect to refresh."
            case "console.unsafe_store", "console.invalid_admission": explanation = "The runtime console configuration needs repair."
            default: explanation = "This console is unavailable. Check its admission and reconnect."
            }
            throw Failure(message: explanation)
        }
        guard let result = envelope["result"] else { throw Failure(message: "Runtime response is incomplete.") }
        return try JSONDecoder().decode(T.self, from: JSONSerialization.data(withJSONObject: result))
    }
}

@MainActor
struct OperatorConsoleWindow: View {
    @AppStorage("operatorConsoleRuntimeRoot") private var root = ""
    @State private var seats: [ConsoleSeat] = []
    @State private var selected: String?
    @State private var snapshot: ConsoleSnapshot?
    @State private var message = "Choose an explicitly configured runtime folder."
    @State private var revision = UUID()
    @State private var paused = false

    private var socketPath: String { root + "/service/zeo.sock" }

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Operator consoles").font(.headline)
                Text("Read-only feasibility").foregroundStyle(.secondary)
                Spacer()
                Button("Choose Runtime…", action: chooseRuntime)
                Button("Reconnect") { revision = UUID() }
            }.padding()
            HSplitView {
                List(seats, selection: $selected) { seat in
                    VStack(alignment: .leading) {
                        Text(seat.seat).font(.headline)
                        Text("\(seat.organization) / \(seat.project)").font(.caption)
                        Text(String(seat.id.suffix(8))).font(.caption2).foregroundStyle(.secondary)
                    }.tag(seat.id)
                }.frame(minWidth: 210, idealWidth: 240)
                VStack(alignment: .leading) {
                    if let snapshot {
                        ConsoleScreenView(snapshot: snapshot)
                            .accessibilityLabel("Read-only terminal snapshot")
                        HStack {
                            Text("Observed \(snapshot.observed_at) · \(snapshot.columns) × \(snapshot.rows)")
                            Spacer()
                            Toggle("Pause updates to select text", isOn: $paused)
                        }.font(.caption)
                    } else {
                        ContentUnavailableView("No console displayed", systemImage: "terminal",
                                               description: Text(message))
                    }
                }.padding(12).frame(minWidth: 550)
            }
            HStack {
                Text(message)
                Spacer()
                Text("Input disabled · Seat authority and credentials unverified")
            }.font(.caption).foregroundStyle(.secondary).padding()
        }
        .frame(minWidth: 850, minHeight: 550)
        .task(id: root + revision.uuidString) {
            snapshot = nil; seats = []; selected = nil
            guard !root.isEmpty else { return }
            let socket = socketPath
            do {
                let loaded: [ConsoleSeat] = try await Task.detached {
                    try ConsoleSocket.call(socket, method: "console.list")
                }.value
                guard !Task.isCancelled else { return }
                seats = loaded
                selected = seats.first?.id
                message = seats.isEmpty ? "No admitted panes. Unmapped panes are hidden." : "Select an admitted seat."
            } catch {
                guard !Task.isCancelled else { return }
                message = error.localizedDescription
            }
        }
        .task(id: (selected ?? "") + root + revision.uuidString) {
            snapshot = nil; paused = false
            guard let id = selected else { return }
            let socket = socketPath
            while !Task.isCancelled {
                do {
                    let observed: ConsoleSnapshot = try await Task.detached {
                        try ConsoleSocket.call(socket, method: "console.snapshot", id: id)
                    }.value
                    guard !Task.isCancelled, selected == id, observed.id == id else { return }
                    guard observed.columns > 0, observed.columns <= 1000, observed.rows > 0,
                          observed.rows <= 500, observed.screen.count <= 256 << 10 else {
                        throw ConsoleSocket.Failure(message: "Console observation exceeded its limits.")
                    }
                    if !paused { snapshot = observed }
                    message = paused ? "Display paused. Admission is still checked." : "Screen snapshots only; closing this window leaves the actor running."
                    try await Task.sleep(for: .seconds(1))
                } catch {
                    guard !Task.isCancelled else { return }
                    snapshot = nil
                    message = error.localizedDescription
                    return // No silent successor attachment or indefinite stale display.
                }
            }
        }
    }

    private func chooseRuntime() {
        let panel = NSOpenPanel()
        panel.canChooseDirectories = true
        panel.canChooseFiles = false
        panel.allowsMultipleSelection = false
        panel.message = "Choose the runtime folder containing service/zeo.sock and its explicit console admissions."
        if panel.runModal() == .OK, let url = panel.url {
            root = url.resolvingSymlinksInPath().path
            revision = UUID()
        }
    }
}

private struct ConsoleScreenView: NSViewRepresentable {
    let snapshot: ConsoleSnapshot
    func makeNSView(context: Context) -> ConsoleScreen { ConsoleScreen(frame: .zero) }
    func updateNSView(_ view: ConsoleScreen, context: Context) {
        view.display(screen: snapshot.screen, columns: snapshot.columns, rows: snapshot.rows,
                     cursorX: snapshot.cursor_x, cursorY: snapshot.cursor_y)
    }
}

struct OperatorConsoleCommands: Commands {
    @Environment(\.openWindow) private var openWindow
    var body: some Commands {
        CommandMenu("Operator") {
            Button("Open Consoles") { openWindow(id: "operator-consoles") }
                .keyboardShortcut("k", modifiers: [.command, .shift])
        }
    }
}
#endif

```

### `app/ConsoleRenderer/Sources/ZEOConsoleRenderer/ConsoleScreen.swift`

SHA-256: `a7b24ef4174aeb33fb295ffdf7c3778cd0b3a715d2b3c5052731be3ea7415c0b`. Complete file at merge.

```swift
import AppKit
import SwiftTerm

/// Render snapshots only. All terminal-originated effects and input are denied.
public final class ConsoleScreen: NSView, TerminalViewDelegate {
    private let terminal = TerminalView(frame: .zero, font: .monospacedSystemFont(ofSize: 13, weight: .regular))
    private var lastScreen = Data()
    private var lastColumns = 0
    private var lastRows = 0

    public override init(frame: NSRect) {
        super.init(frame: frame)
        terminal.terminalDelegate = self
        addSubview(terminal)
    }
    required init?(coder: NSCoder) { nil }

    public override func layout() {
        super.layout()
        terminal.frame = bounds
        if lastColumns > 0, lastRows > 0 {
            terminal.getTerminal().resize(cols: lastColumns, rows: lastRows)
        }
    }

    public func display(screen: Data, columns: Int, rows: Int, cursorX: Int, cursorY: Int) {
        guard screen != lastScreen || columns != lastColumns || rows != lastRows else { return }
        lastScreen = screen
        lastColumns = columns
        lastRows = rows
        terminal.getTerminal().resize(cols: columns, rows: rows)
        // Reset local state: snapshots are observations, not a lossless stream.
        // Do not accumulate repeated snapshots as fictitious scrollback.
        let reset = Array("\u{1b}c\u{1b}[?25l".utf8)
        terminal.feed(byteArray: reset[...])
        // tmux returns LF-separated rows, whereas a terminal LF preserves column.
        let normalized = Array(String(decoding: screen.last == 10 ? Data(screen.dropLast()) : screen, as: UTF8.self).replacingOccurrences(of: "\n", with: "\r\n").utf8)
        terminal.feed(byteArray: normalized[...])
    }

    public func sizeChanged(source: TerminalView, newCols: Int, newRows: Int) {}
    public func setTerminalTitle(source: TerminalView, title: String) {}
    public func hostCurrentDirectoryUpdate(source: TerminalView, directory: String?) {}
    public func send(source: TerminalView, data: ArraySlice<UInt8>) {}
    public func scrolled(source: TerminalView, position: Double) {}
    public func requestOpenLink(source: TerminalView, link: String, params: [String: String]) {}
    public func bell(source: TerminalView) {}
    public func clipboardCopy(source: TerminalView, content: Data) {}
    public func clipboardRead(source: TerminalView) -> Data? { nil }
    public func iTermContent(source: TerminalView, content: ArraySlice<UInt8>) {}
    public func rangeChanged(source: TerminalView, startY: Int, endY: Int) {}
}

```

### `app/ConsoleRenderer/Package.swift`

SHA-256: `5256afbeb8b3b17d5f0f5161676a55c548e37779a84454a30c0144dbc2d0ed12`. Complete file at merge.

```swift
// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "ZEOConsoleRenderer",
    platforms: [.macOS(.v14)],
    products: [.library(name: "ZEOConsoleRenderer", type: .dynamic, targets: ["ZEOConsoleRenderer"])],
    dependencies: [
        .package(url: "https://github.com/migueldeicaza/SwiftTerm.git",
                 revision: "5d14406844143538cd8f8851d2d8a67c1fe443e5")
    ],
    targets: [.target(name: "ZEOConsoleRenderer", dependencies: [
        .product(name: "SwiftTerm", package: "SwiftTerm")
    ])],
    swiftLanguageModes: [.v5]
)

```

### `app/ConsoleRenderer/Package.resolved`

SHA-256: `c40c6de624e82a8c3ba97618836cd35de2b601678728230849a5ef446686cec3`. Complete file at merge.

```json
{
  "originHash" : "5256afbeb8b3b17d5f0f5161676a55c548e37779a84454a30c0144dbc2d0ed12",
  "pins" : [
    {
      "identity" : "swift-argument-parser",
      "kind" : "remoteSourceControl",
      "location" : "https://github.com/apple/swift-argument-parser",
      "state" : {
        "revision" : "6a52f3251125d74daf04fcbd5e6f08a75d074382",
        "version" : "1.8.2"
      }
    },
    {
      "identity" : "swiftterm",
      "kind" : "remoteSourceControl",
      "location" : "https://github.com/migueldeicaza/SwiftTerm.git",
      "state" : {
        "revision" : "5d14406844143538cd8f8851d2d8a67c1fe443e5"
      }
    }
  ],
  "version" : 3
}

```

### `app/ZEOPlayground/ZEOPlaygroundApp.swift`

SHA-256: `679f859a297d8292206f8874d3b104305e4805a04845bfe88df474bc56580e42`. Complete file at merge.

```swift
import SwiftUI

// A0-P / BUILD-1 — learning instrumentation, NOT product.
//
// NON-PRECEDENT (refusals 41-43): parses no zeo.surface-spec/v1 or
// zeo.surface-moment/v1 bytes; claims no component-registry conformance;
// uncitable as precedent. No protocol decoder exists in this target.
//
// No network or credential. Voice notes and meeting transcripts persist only
// as ordinary local files under the person's Documents/ZEO folder.

@main
@MainActor
struct ZEOPlaygroundApp: App {
    @StateObject private var meeting: MeetingCapture
    @StateObject private var meetingNotes: MeetingNotesLibrary
    @StateObject private var firstRun: FirstRunStore
    @State private var launchAction: FirstMeetingAction?

    init() {
        let store = MeetingStore()
        _meeting = StateObject(wrappedValue: MeetingCapture(store: store))
        _meetingNotes = StateObject(wrappedValue: MeetingNotesLibrary(meetingStore: store))
        _firstRun = StateObject(wrappedValue: FirstRunStore())
    }

    var body: some Scene {
#if ZEO_OPERATOR_CONSOLE
        Window("Operator consoles", id: "operator-consoles") {
            OperatorConsoleWindow()
        }.defaultSize(width: 1100, height: 720)
#endif
        // VQ-1 §2: the 13-inch MacBook window (1280×800 point size) is the
        // proof surface — the hero sequence must compose there, not merely
        // at whatever size .contentSize happens to shrink-wrap to. The
        // window still resizes freely (minWidth/minHeight keep it usable
        // smaller), but it now OPENS at the actual proof size instead of
        // opening at content-fit and leaving the 1280×800 claim unverified.
        WindowGroup("ZEO", id: "main") {
            ZEOAppRoot(
                firstRun: firstRun,
                meeting: meeting,
                meetingNotes: meetingNotes,
                launchAction: $launchAction
            )
                .frame(minWidth: 620, minHeight: 680)
                .frame(idealWidth: 1280, idealHeight: 800)
        }
        .windowResizability(.contentSize)
        .defaultSize(width: 1280, height: 800)
        .commands {
#if ZEO_OPERATOR_CONSOLE
            OperatorConsoleCommands()
#endif
            CommandMenu("Meeting") {
                Button("Record a Meeting") {
                    NotificationCenter.default.post(name: .zeoRecordMeeting, object: nil)
                }
                .keyboardShortcut("r", modifiers: [.command, .shift])
                Button("Import Recording…") {
                    NotificationCenter.default.post(name: .zeoImportRecording, object: nil)
                }
                .keyboardShortcut("o", modifiers: [.command])
                Divider()
                Button("Speak to Zeo") {
                    NotificationCenter.default.post(name: .zeoSpeak, object: nil)
                }
                .keyboardShortcut("z", modifiers: [.command, .shift])
            }
        }
    }
}

@MainActor
private struct ZEOAppRoot: View {
    @ObservedObject var firstRun: FirstRunStore
    @ObservedObject var meeting: MeetingCapture
    @ObservedObject var meetingNotes: MeetingNotesLibrary
    @Binding var launchAction: FirstMeetingAction?

    var body: some View {
        if firstRun.isComplete {
            MeetingWorkspace(
                capture: meeting,
                library: meetingNotes,
                launchAction: $launchAction
            )
        } else {
            FirstRunView(store: firstRun) { action in
                launchAction = action
            }
        }
    }
}

```

### `app/ZEOPlayground/build-operator-console-v2.sh`

SHA-256: `1a8efeacedc767fcc9d77e33237f2373b12ef90ff80d25717a06a93ffdb0b0e5`. Complete file at merge.

```bash
#!/bin/bash
# Console feasibility build, v2: resources belong under Contents/Resources.
# Supersedes v1, whose root resource placement failed macOS signing.
# The wrapper uses CoreText; the optional upstream Metal renderer is not enabled.
set -euo pipefail
cd "$(dirname "$0")/../.."
NO_LAUNCH=1 ./app/ZEOPlayground/build-playground.sh
swift build --package-path app/ConsoleRenderer -c release --product ZEOConsoleRenderer --disable-automatic-resolution
renderer="$(swift build --package-path app/ConsoleRenderer -c release --show-bin-path)"
operator_app="app/build/ZEOOperator.app"
rm -rf "$operator_app"
cp -R app/build/ZEOPlayground.app "$operator_app"
mkdir -p "$operator_app/Contents/Frameworks" "$operator_app/Contents/Resources/ThirdPartyLicenses"
cp "$renderer/libZEOConsoleRenderer.dylib" "$operator_app/Contents/Frameworks/"
cp -R "$renderer/SwiftTerm_SwiftTerm.bundle" "$operator_app/Contents/Resources/"
cp app/ConsoleRenderer/.build/checkouts/SwiftTerm/LICENSE "$operator_app/Contents/Resources/ThirdPartyLicenses/SwiftTerm-MIT.txt"
swiftc -O -warnings-as-errors -D ZEO_OPERATOR_CONSOLE \
  -target arm64-apple-macos14.0 \
  -I "$renderer/Modules" -L "$renderer" -lZEOConsoleRenderer \
  -Xlinker -rpath -Xlinker @executable_path/../Frameworks \
  -framework SwiftUI -framework AppKit -framework AVFoundation -framework Speech \
  -framework ScreenCaptureKit -framework CoreMedia -framework CryptoKit \
  -o "$operator_app/Contents/MacOS/ZEOPlayground" \
  app/ZEOPlayground/*.swift app/ZEOPlayground/Experience/*.swift \
  app/ZEOPlayground/Voice/*.swift app/ZEOPlayground/Meeting/*.swift
/usr/libexec/PlistBuddy -c 'Set :CFBundleIdentifier org.zeroemployee.zeo.operator-feasibility' "$operator_app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c 'Set :CFBundleName ZEO Operator' "$operator_app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c 'Set :CFBundleDisplayName ZEO Operator' "$operator_app/Contents/Info.plist"
codesign --force --sign - "$operator_app/Contents/Frameworks/libZEOConsoleRenderer.dylib"
codesign --force --sign - --entitlements app/ZEOPlayground/ZEOPlayground.entitlements "$operator_app"
codesign --verify --deep --strict "$operator_app"
echo "Built: $operator_app — Operator > Open Consoles. Read-only snapshots."

```

### `app/ZEOPlayground/test-operator-console-v1.sh`

SHA-256: `7ea0cacd448abdd451b87c5563229da9dedfdfbf83c19f68e276686a5e71cd35`. Complete file at merge.

```bash
#!/bin/bash
# Full native socket/renderer smoke against a disposable, synthetic tmux server.
set -euo pipefail
cd "$(dirname "$0")/../.."
mkdir -p build/console-feasibility
go build -o build/console-feasibility/zeo ./cmd/zeo
renderer="$(swift build --package-path app/ConsoleRenderer -c release --show-bin-path)"
swiftc -parse-as-library -D ZEO_OPERATOR_CONSOLE -warnings-as-errors \
  -target arm64-apple-macos14.0 \
  -I "$renderer/Modules" -L "$renderer" -lZEOConsoleRenderer \
  -Xlinker -rpath -Xlinker "$renderer" \
  -framework SwiftUI -framework AppKit \
  app/ZEOPlayground/OperatorConsole.swift app/ZEOPlaygroundTests/ConsoleSocketSmoke.swift \
  -o build/console-feasibility/native-smoke
python3 - <<'PY'
import datetime, json, os, pathlib, shutil, subprocess, tempfile, time
repo = pathlib.Path.cwd()
binary = repo / 'build/console-feasibility/zeo'
tmux = shutil.which('tmux')
assert tmux, 'tmux required'
with tempfile.TemporaryDirectory(prefix='zeo-view-native-', dir='/tmp') as scratch:
    root = pathlib.Path(scratch).resolve()
    socket = str(root / 'tmux.sock')
    server_identity = None
    runtime = None
    def run(*args):
        return subprocess.check_output([tmux, '-S', socket, '-f', '/dev/null', *args], text=True).strip()
    try:
        pane = run('new-session', '-d', '-s', 'fixture', '-x', '100', '-y', '32', '-P', '-F', '#{pane_id}',
                   '/bin/sh', '-c', "printf '\033[32mADMITTED-CANARY λ\033[0m\\nNative ZEO console feasibility\\nSynthetic data only. Input disabled.\\n'; exec /bin/sleep 120")
        server_identity = run('display-message', '-p', '#{pid}:#{start_time}')
        run('split-window', '-d', '-t', pane, '/bin/sh', '-c', "printf 'UNMAPPED-SECRET\\n'; exec /bin/sleep 120")
        time.sleep(0.1)
        expires = (datetime.datetime.now(datetime.timezone.utc) + datetime.timedelta(minutes=10)).isoformat(timespec='seconds')
        admission = subprocess.check_output([str(binary), 'console-view', 'admit', '--runtime-root', str(root),
            '--tmux', tmux, '--socket', socket, '--pane', pane, '--organization', 'synthetic-org',
            '--project', 'console-feasibility', '--seat', 'Synthetic seat', '--evidence', 'owned fixture',
            '--entitlement', 'owned synthetic data', '--expires', expires], text=True)
        assert json.loads(admission)['pane'] == pane
        with (repo/'build/console-feasibility/runtime.log').open('w') as log:
            runtime = subprocess.Popen([str(binary), 'daemon', 'run', '--runtime-root', str(root)], stdout=log, stderr=log)
            for _ in range(100):
                if (root/'service/zeo.sock').exists(): break
                assert runtime.poll() is None, 'runtime stopped during startup'
                time.sleep(0.05)
            else: raise AssertionError('runtime socket did not appear')
            subprocess.run([str(repo/'build/console-feasibility/native-smoke'), str(root/'service/zeo.sock'),
                            str(repo/'build/console-feasibility/native.png')], check=True, timeout=20)
            runtime.terminate(); runtime.wait(timeout=10); runtime=None
        assert run('display-message', '-p', '-t', pane, '#{pane_dead}') == '0', 'runtime shutdown killed actor'
        print('PASS native transport and runtime shutdown preserve test actor')
    finally:
        if runtime is not None:
            runtime.terminate(); runtime.wait(timeout=10)
        if server_identity is not None and run('display-message', '-p', '#{pid}:#{start_time}') == server_identity:
            run('kill-server')
PY

```

### `app/ZEOPlaygroundTests/ConsoleSocketSmoke.swift`

SHA-256: `58910bab3b459e9ec9f912ffd190d508978afb01da4ce9b77578313b7c77c0c3`. Complete file at merge.

```swift
#if ZEO_OPERATOR_CONSOLE
import Foundation
import AppKit
import ZEOConsoleRenderer

@main
struct ConsoleSocketSmoke {
    @MainActor
    static func main() throws {
        guard CommandLine.arguments.count == 3 else { fatalError("socket and PNG destination required") }
        let socket = CommandLine.arguments[1]
        let rows: [ConsoleSeat] = try ConsoleSocket.call(socket, method: "console.list")
        guard rows.count == 1, let row = rows.first, row.organization == "synthetic-org" else {
            fatalError("native client did not read the runtime-owned admission")
        }
        let snapshot: ConsoleSnapshot = try ConsoleSocket.call(socket, method: "console.snapshot", id: row.id)
        let text = String(decoding: snapshot.screen, as: UTF8.self)
        guard snapshot.id == row.id, text.contains("ADMITTED-CANARY"), text.contains("λ"), !text.contains("UNMAPPED-SECRET") else {
            fatalError("native socket crossed pane scope or lost UTF-8")
        }
        _ = NSApplication.shared
        let window = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 1000, height: 600),
                              styleMask: [.titled], backing: .buffered, defer: false)
        let view = ConsoleScreen(frame: NSRect(x: 0, y: 0, width: 1000, height: 600))
        window.contentView = view
        window.orderFront(nil)
        view.layoutSubtreeIfNeeded()
        view.display(screen: snapshot.screen, columns: snapshot.columns, rows: snapshot.rows,
                     cursorX: snapshot.cursor_x, cursorY: snapshot.cursor_y)
        RunLoop.current.run(until: Date().addingTimeInterval(0.2))
        guard let bitmap = view.bitmapImageRepForCachingDisplay(in: view.bounds) else { fatalError("no render") }
        view.cacheDisplay(in: view.bounds, to: bitmap)
        guard let png = bitmap.representation(using: .png, properties: [:]) else { fatalError("no PNG") }
        try png.write(to: URL(fileURLWithPath: CommandLine.arguments[2]))
        window.orderOut(nil)
        print("PASS native client → runtime Unix socket → admitted tmux pane → SwiftTerm renderer; perceptual verdict pending")
    }
}
#endif

```

### `internal/service/coordinator.go` — routing/security excerpts only

Full-file SHA-256 `162d6faf2d4608ed00abb1774023b35d77ec1e7142937ee0f10f7cd2e448b617`. Numbered lines from merge; this is not the full file.

```go
234: 			return fmt.Errorf("project quarantined state for %s: %w", id, err)
235: 		}
236: 	}
237: 	_, err = c.repairIndex()
238: 	return err
239: }
240: 
241: func (c *Coordinator) handle(ctx context.Context, request RequestEnvelope) ResponseEnvelope {
242: 	if strings.HasPrefix(request.Method, "console.") {
243: 		return c.handleConsoleView(ctx, request)
244: 	}
245: 	if strings.HasPrefix(request.Method, "terminal.") {
246: 		return c.handleTerminal(ctx, request)
247: 	}
248: 	switch request.Method {
249: 	case "status":
250: 		identity := c.servingBuildIdentity()
251: 		return ResponseEnvelope{Result: map[string]any{"ready": true, "debug": c.Debug, "runtime_release_sha": identity.Revision, "build_identity_available": identity.Available, "build_identity_modified": identity.Modified}}
252: 	case "repair.index":
253: 		rows, err := c.repairIndex()
254: 		if err != nil {
255: 			return responseError("repair_failed", err)
```

### `internal/service/api.go` — routing/security excerpts only

Full-file SHA-256 `28711b142b574702b358718d3cc2f4edc9eedbb4fd76d0bef3512a5ee32ba769`. Numbered lines from merge; this is not the full file.

```go
105: 	}
106: 	err := s.listener.Close()
107: 	_ = os.Remove(s.socketPath)
108: 	return err
109: }
110: 
111: func (s *APIServer) serveConn(ctx context.Context, conn *net.UnixConn) {
112: 	defer conn.Close()
113: 	if err := verifyPeerOwner(conn); err != nil {
114: 		return
115: 	}
116: 	_ = conn.SetDeadline(time.Now().Add(10 * time.Second))
117: 	payload, err := readFrame(conn)
118: 	if err != nil {
119: 		_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, Error: &ErrorEnvelope{Code: "invalid_frame", Message: err.Error()}}))
120: 		return
121: 	}
122: 	var request RequestEnvelope
123: 	if err := json.Unmarshal(payload, &request); err != nil {
124: 		_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, Error: &ErrorEnvelope{Code: "invalid_json", Message: err.Error()}}))
125: 		return
126: 	}
127: 	if request.APIVersion != APIVersion {
128: 		_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, RequestID: request.RequestID, Error: &ErrorEnvelope{Code: "unsupported_version", Message: "unsupported api_version"}}))
129: 		return
130: 	}
131: 	if strings.HasPrefix(request.Method, "terminal.") {
132: 		peer, err := processidentity.Peer(conn)
133: 		if err != nil {
134: 			_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, RequestID: request.RequestID, Error: &ErrorEnvelope{Code: "terminal.peer_unavailable", Message: "kernel peer identity unavailable"}}))
135: 			return
136: 		}
137: 		ctx = context.WithValue(ctx, terminalPeerKey{}, peer)
138: 	}
139: 	if strings.HasPrefix(request.Method, "terminal.") {
140: 		budget := 30 * time.Second
141: 		if request.Method == "terminal.activate" {
142: 			budget = TerminalActivationHandlerBudget
143: 		}
144: 		var cancel context.CancelFunc
145: 		ctx, cancel = context.WithTimeout(ctx, budget)
146: 		defer cancel()
147: 	}
148: 	response := s.handler(ctx, request)
149: 	// Request-read time and handler work must not consume the reply write budget.
150: 	_ = conn.SetWriteDeadline(time.Now().Add(10 * time.Second))
160: 	}
161: 	raw, err := dialer.DialContext(ctx, "unix", socketPath)
162: 	if err != nil {
163: 		return ResponseEnvelope{}, err
164: 	}
165: 	defer raw.Close()
166: 	conn := raw.(*net.UnixConn)
167: 	if request.Method == "terminal.activate" || request.Method == "terminal.challenge" {
168: 		server, err := processidentity.Peer(conn)
169: 		executable, exeErr := os.Executable()
170: 		if err != nil || exeErr != nil || server.UID != uint32(os.Getuid()) || server.Executable != executable {
171: 			return ResponseEnvelope{}, errors.New("terminal.coordinator_identity_mismatch")
172: 		}
173: 	}
174: 	budget := 10 * time.Second
175: 	if request.Method == "terminal.activate" {
176: 		budget = TerminalActivationCallBudget
177: 	}
178: 	if request.Method == "terminal.launch" {
179: 		budget = 40 * time.Second
180: 	}
181: 	deadline := time.Now().Add(budget)
```

