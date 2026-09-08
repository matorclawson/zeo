## Postmerge correction — complete patch

Created 2026-09-07. Apply this complete patch to the exact baseline supplied in parts 1–2 above to obtain `cd50216a479d17cef2814af626acadaf42f0c2af`. It includes the new tests and explicit one-seat native read harness. No repository access is needed to inspect it.

Two confirmed defects are fixed: expired entries poisoning the ordinary roster and the subprocess output cap bypass through promoted `ReadFrom`. The earlier hand-written `Write` unit test passed while actual subprocess output escaped the cap; this is why the new test exercises the real process/copy path.

Corrected baseline comparison, using the same new tests against merged `view.go` through Go's file overlay (no source mutations):

```text
--- FAIL: TestRosterOmitsExpiredButRetainsValidAdmissions (0.01s)
    review_test.go:40: expired entry poisoned live roster: rows=[] err=console.admission_expired
--- FAIL: TestCaptureProcessOutputAndTimeoutBounds (2.26s)
    --- FAIL: TestCaptureProcessOutputAndTimeoutBounds/oversize (0.24s)
        review_test.go:83: limit failed: bytes=786432 err=<nil> elapsed=244.294041ms
FAIL
FAIL	github.com/zeroemployeeorg/zero-employee/internal/consoleview	2.548s
FAIL
```

With the patch, every new Go fixture passes, including expiry/withdrawal/corruption, output overflow, a stalled subprocess, same-socket server replacement and movement of the same pane between sessions. Full runtime, app and native-console gates pass. The new SwiftTerm test uses real hostile escape bytes and a positive-control delegate; it does not claim an operating-system-wide side-effect monitor.

```diff
diff --git a/.release/operator-console-review.md b/.release/operator-console-review.md
new file mode 100644
index 0000000..0118e46
--- /dev/null
+++ b/.release/operator-console-review.md
@@ -0,0 +1 @@
+Fix expired console admissions hiding valid rows and enforce the snapshot byte cap through the actual subprocess copy path. Refresh the read-only roster, retry transient geometry changes and explicitly label unverified authority. Add server replacement, pane movement, timeout, output limit and renderer callback proof.
diff --git a/Makefile b/Makefile
index 754b26d..348ebd2 100644
--- a/Makefile
+++ b/Makefile
@@ -353,4 +353,5 @@ clean-all: clean ## Remove build artifacts and virtual environment
 verify-console: ## Opt-in native Operator console feasibility and isolated real tmux proof
 	@ZEO_RUN_CONSOLE_VIEW_TEST=1 go test -race -count=1 ./internal/consoleview ./internal/service
 	@./app/ZEOPlayground/build-operator-console-v2.sh
+	@swift test --package-path app/ConsoleRenderer -c release --disable-automatic-resolution
 	@./app/ZEOPlayground/test-operator-console-v1.sh
diff --git a/app/ConsoleRenderer/Package.swift b/app/ConsoleRenderer/Package.swift
index 170f27f..9e77474 100644
--- a/app/ConsoleRenderer/Package.swift
+++ b/app/ConsoleRenderer/Package.swift
@@ -11,6 +11,8 @@ let package = Package(
     ],
     targets: [.target(name: "ZEOConsoleRenderer", dependencies: [
         .product(name: "SwiftTerm", package: "SwiftTerm")
+    ]), .testTarget(name: "ConsoleRendererTests", dependencies: ["ZEOConsoleRenderer",
+        .product(name: "SwiftTerm", package: "SwiftTerm")
     ])],
     swiftLanguageModes: [.v5]
 )
diff --git a/app/ConsoleRenderer/Tests/ConsoleRendererTests/EffectsTests.swift b/app/ConsoleRenderer/Tests/ConsoleRendererTests/EffectsTests.swift
new file mode 100644
index 0000000..9f2b9a4
--- /dev/null
+++ b/app/ConsoleRenderer/Tests/ConsoleRendererTests/EffectsTests.swift
@@ -0,0 +1,47 @@
+import AppKit
+import XCTest
+import SwiftTerm
+import ZEOConsoleRenderer
+
+@MainActor
+final class EffectsTests: XCTestCase {
+    func testHostileBytesReachCallbacksButCannotChangeClipboard() {
+        _ = NSApplication.shared
+        let bytes = Array("\u{1b}]52;c;Y2FuYXJ5\u{7}\u{1b}]52;c;?\u{7}\u{1b}[6n\u{7}".utf8)
+        let probe = EffectProbe()
+        let terminal = TerminalView(frame: NSRect(x: 0, y: 0, width: 800, height: 400))
+        terminal.terminalDelegate = probe
+        terminal.feed(byteArray: bytes[...])
+        XCTAssertGreaterThan(probe.copies, 0, "fixture must exercise OSC clipboard callback")
+        XCTAssertGreaterThan(probe.sends, 0, "fixture must exercise terminal reply callback")
+        XCTAssertGreaterThan(probe.bells, 0, "fixture must exercise bell callback")
+        let board = NSPasteboard.general
+        let before = board.changeCount
+        let screen = ConsoleScreen(frame: terminal.frame)
+        screen.display(screen: Data(bytes), columns: 80, rows: 24, cursorX: 0, cursorY: 0)
+        XCTAssertEqual(board.changeCount, before)
+        XCTAssertNil(screen.clipboardRead(source: terminal))
+        // Exercise delegated interaction callbacks as well as terminal bytes.
+        screen.send(source: terminal, data: bytes[...])
+        screen.requestOpenLink(source: terminal, link: "https://example.invalid/console-canary", params: [:])
+        screen.iTermContent(source: terminal, content: bytes[...])
+        XCTAssertEqual(board.changeCount, before)
+    }
+}
+
+private final class EffectProbe: TerminalViewDelegate {
+    var copies = 0
+    var sends = 0
+    var bells = 0
+    func sizeChanged(source: TerminalView, newCols: Int, newRows: Int) {}
+    func setTerminalTitle(source: TerminalView, title: String) {}
+    func hostCurrentDirectoryUpdate(source: TerminalView, directory: String?) {}
+    func send(source: TerminalView, data: ArraySlice<UInt8>) { sends += 1 }
+    func scrolled(source: TerminalView, position: Double) {}
+    func requestOpenLink(source: TerminalView, link: String, params: [String: String]) {}
+    func bell(source: TerminalView) { bells += 1 }
+    func clipboardCopy(source: TerminalView, content: Data) { copies += 1 }
+    func clipboardRead(source: TerminalView) -> Data? { nil }
+    func iTermContent(source: TerminalView, content: ArraySlice<UInt8>) {}
+    func rangeChanged(source: TerminalView, startY: Int, endY: Int) {}
+}
diff --git a/app/ZEOPlayground/OperatorConsole.swift b/app/ZEOPlayground/OperatorConsole.swift
index c970137..f5f5e2a 100644
--- a/app/ZEOPlayground/OperatorConsole.swift
+++ b/app/ZEOPlayground/OperatorConsole.swift
@@ -26,6 +26,7 @@ struct ConsoleSnapshot: Decodable, Sendable {
 enum ConsoleSocket {
     struct Failure: Error, LocalizedError {
         let message: String
+        var code: String = ""
         var errorDescription: String? { message }
     }
 
@@ -105,11 +106,11 @@ enum ConsoleSocket {
             case "console.endpoint_changed": explanation = "The admitted process changed. Its replacement is not admitted to this view."
             case "console.admission_expired": explanation = "This console's viewing permission has expired."
             case "console.admission_changed", "console.admission_unavailable": explanation = "This console's admission was withdrawn or changed."
-            case "console.geometry_changed": explanation = "The pane changed size during capture. Reconnect to refresh."
+            case "console.geometry_changed": explanation = "The pane is resizing. Waiting for a stable screen…"
             case "console.unsafe_store", "console.invalid_admission": explanation = "The runtime console configuration needs repair."
             default: explanation = "This console is unavailable. Check its admission and reconnect."
             }
-            throw Failure(message: explanation)
+            throw Failure(message: explanation, code: detail)
         }
         guard let result = envelope["result"] else { throw Failure(message: "Runtime response is incomplete.") }
         return try JSONDecoder().decode(T.self, from: JSONSerialization.data(withJSONObject: result))
@@ -163,7 +164,7 @@ struct OperatorConsoleWindow: View {
             HStack {
                 Text(message)
                 Spacer()
-                Text("Input disabled · Seat authority and credentials unverified")
+                Text("Operator-configured viewing · Input disabled · Authority unverified")
             }.font(.caption).foregroundStyle(.secondary).padding()
         }
         .frame(minWidth: 850, minHeight: 550)
@@ -171,17 +172,27 @@ struct OperatorConsoleWindow: View {
             snapshot = nil; seats = []; selected = nil
             guard !root.isEmpty else { return }
             let socket = socketPath
-            do {
-                let loaded: [ConsoleSeat] = try await Task.detached {
-                    try ConsoleSocket.call(socket, method: "console.list")
-                }.value
-                guard !Task.isCancelled else { return }
-                seats = loaded
-                selected = seats.first?.id
-                message = seats.isEmpty ? "No admitted panes. Unmapped panes are hidden." : "Select an admitted seat."
-            } catch {
-                guard !Task.isCancelled else { return }
-                message = error.localizedDescription
+            while !Task.isCancelled {
+                do {
+                    let loaded: [ConsoleSeat] = try await Task.detached {
+                        try ConsoleSocket.call(socket, method: "console.list")
+                    }.value
+                    guard !Task.isCancelled else { return }
+                    seats = loaded
+                    if let id = selected, !seats.contains(where: { $0.id == id }) {
+                        snapshot = nil
+                        selected = nil
+                    }
+                    // Do not silently move to another actor when admission ends.
+                    if seats.isEmpty { message = "No admitted panes. Unmapped and expired panes are hidden." }
+                    else if selected == nil { message = "Select an admitted seat." }
+                    try await Task.sleep(for: .seconds(3))
+                } catch {
+                    guard !Task.isCancelled else { return }
+                    seats = []; selected = nil; snapshot = nil
+                    message = error.localizedDescription
+                    return
+                }
             }
         }
         .task(id: (selected ?? "") + root + revision.uuidString) {
@@ -205,6 +216,13 @@ struct OperatorConsoleWindow: View {
                     guard !Task.isCancelled else { return }
                     snapshot = nil
                     message = error.localizedDescription
+                    if let failure = error as? ConsoleSocket.Failure,
+                       failure.code == "console.geometry_changed" {
+                        // Clear the mismatched frame. Retry only this transient
+                        // condition; every retry repeats full admission checks.
+                        try? await Task.sleep(for: .seconds(1))
+                        continue
+                    }
                     return // No silent successor attachment or indefinite stale display.
                 }
             }
diff --git a/app/ZEOPlayground/test-real-console-read-v1.sh b/app/ZEOPlayground/test-real-console-read-v1.sh
new file mode 100755
index 0000000..3f59888
--- /dev/null
+++ b/app/ZEOPlayground/test-real-console-read-v1.sh
@@ -0,0 +1,14 @@
+#!/bin/bash
+# Explicitly selected one-seat read trial; never admit or send input here.
+set -euo pipefail
+cd "$(dirname "$0")/../.."
+[[ $# == 3 ]] || { echo "usage: $0 SOCKET ADMISSION_ID PRIVATE_PNG" >&2; exit 2; }
+renderer="$(swift build --package-path app/ConsoleRenderer -c release --show-bin-path)"
+swiftc -parse-as-library -D ZEO_OPERATOR_CONSOLE -warnings-as-errors \
+  -target arm64-apple-macos14.0 \
+  -I "$renderer/Modules" -L "$renderer" -lZEOConsoleRenderer \
+  -Xlinker -rpath -Xlinker "$renderer" \
+  -framework SwiftUI -framework AppKit -framework CryptoKit \
+  app/ZEOPlayground/OperatorConsole.swift app/ZEOPlaygroundTests/ConsoleRealRead.swift \
+  -o build/console-feasibility/real-read
+build/console-feasibility/real-read "$1" "$2" "$3"
diff --git a/app/ZEOPlaygroundTests/ConsoleRealRead.swift b/app/ZEOPlaygroundTests/ConsoleRealRead.swift
new file mode 100644
index 0000000..b22b236
--- /dev/null
+++ b/app/ZEOPlaygroundTests/ConsoleRealRead.swift
@@ -0,0 +1,42 @@
+#if ZEO_OPERATOR_CONSOLE
+import Foundation
+import AppKit
+import CryptoKit
+import ZEOConsoleRenderer
+
+@main
+struct ConsoleRealRead {
+    @MainActor
+    static func main() throws {
+        guard CommandLine.arguments.count == 4 else { fatalError("socket, admission ID and private PNG destination required") }
+        let socket = CommandLine.arguments[1], id = CommandLine.arguments[2]
+        let rows: [ConsoleSeat] = try ConsoleSocket.call(socket, method: "console.list")
+        guard rows.count == 1, rows[0].id == id else { fatalError("trial requires exactly one explicitly selected admission") }
+        _ = NSApplication.shared
+        let window = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 1400, height: 900),
+                              styleMask: [.titled], backing: .buffered, defer: false)
+        window.title = "ZEO real-seat read-only trial — authority unverified"
+        let view = ConsoleScreen(frame: NSRect(x: 0, y: 0, width: 1400, height: 900))
+        window.contentView = view
+        window.orderFront(nil)
+        view.layoutSubtreeIfNeeded()
+        var hashes = Set<String>()
+        for _ in 0..<10 {
+            let snapshot: ConsoleSnapshot = try ConsoleSocket.call(socket, method: "console.snapshot", id: id)
+            guard snapshot.id == id, !snapshot.screen.isEmpty else { fatalError("wrong or empty frame") }
+            hashes.insert(SHA256.hash(data: snapshot.screen).map { String(format: "%02x", $0) }.joined())
+            view.display(screen: snapshot.screen, columns: snapshot.columns, rows: snapshot.rows,
+                         cursorX: snapshot.cursor_x, cursorY: snapshot.cursor_y)
+            RunLoop.current.run(until: Date().addingTimeInterval(1))
+        }
+        guard let bitmap = view.bitmapImageRepForCachingDisplay(in: view.bounds) else { fatalError("no render") }
+        view.cacheDisplay(in: view.bounds, to: bitmap)
+        guard let png = bitmap.representation(using: .png, properties: [:]) else { fatalError("no PNG") }
+        let destination = URL(fileURLWithPath: CommandLine.arguments[3])
+        try png.write(to: destination, options: .atomic)
+        try FileManager.default.setAttributes([.posixPermissions: 0o600], ofItemAtPath: destination.path)
+        window.orderOut(nil)
+        print("PASS real admitted seat: 10 native socket/render observations; distinct frames=\(hashes.count); no input; perceptual verdict pending")
+    }
+}
+#endif
diff --git a/docs/operator-console-review-20260907.md b/docs/operator-console-review-20260907.md
new file mode 100644
index 0000000..3c0fd15
--- /dev/null
+++ b/docs/operator-console-review-20260907.md
@@ -0,0 +1,15 @@
+# Operator console postmerge review
+
+Created: 2026-09-07. Status: implementation review. Supersedes no historical evidence; supplements operator-console-feasibility.md and merged PR 90.
+
+Admission is trusted local operator configuration. Evidence and entitlement are nonempty bounded text, not typed or resolved authority references. This read-only experiment establishes process continuity using OS birth identities, not seat authority, GitHub identity or protection against another process running as the same user. Only explicit admissions appear; expiry and withdrawal remove ordinary rows within the next three-second roster refresh. Selection is never transferred to another row automatically. Malformed files still report repair required.
+
+Only the selected pane is captured, once per second after completion. No background capture occurs for other admitted rows. A roster refresh reads admission files every three seconds. Changed geometry clears the old image, says the pane is resizing, and retries after one second with full identity/admission checks. Other refusals clear the image and require reconnection. These UI branches require Rod's perceptual verdict.
+
+Capture uses an exact absolute socket and numeric pane ID. Moving the same pane process between tmux sessions preserves admission; session/window names are not its authority boundary. A server replacement at the same socket, even reusing the pane number, refuses. Pane-root process replacement also refuses. Same-user admission-file mutation is outside this experiment's security boundary.
+
+The 256 KiB subprocess cap now wraps a private bytes.Buffer rather than embedding it. Embedding promoted ReadFrom, which allowed os/exec's io.Copy fast path to bypass Write; a real subprocess emitting 768 KiB demonstrated the defect. New tests fail against merged PR 90 and pass with this fix. The two-second subprocess timeout is separately exercised with a stalled helper. Each capture uses up to three subprocesses; this is not an end-to-end two-second deadline. The native socket has three-second per-I/O timeouts, not a total transaction deadline against a malicious same-user server.
+
+SwiftTerm callback tests use real OSC 52, DSR and bell bytes and a positive-control delegate. Production rendering leaves clipboard changeCount unchanged and returns nil for clipboard reads. Reply, link, bell and iTerm delegates have no external action implementations. The test exercises these callbacks; it does not instrument the whole operating system to prove absence of every possible side effect. No PTY, process-terminal or input writer exists in this wrapper.
+
+The real read harness requires exactly one already-configured admission ID, renders ten snapshots and writes a private PNG. It never admits arbitrary panes, sends input or terminates actors. This proof and synthetic tests do not establish lossless streaming, spinner fidelity, deliberate input, sleep recovery or daily-use acceptance.
diff --git a/internal/consoleview/review_test.go b/internal/consoleview/review_test.go
new file mode 100644
index 0000000..51aba90
--- /dev/null
+++ b/internal/consoleview/review_test.go
@@ -0,0 +1,173 @@
+package consoleview
+
+import (
+	"context"
+	"encoding/json"
+	"os"
+	"os/exec"
+	"path/filepath"
+	"strings"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+)
+
+func TestRosterOmitsExpiredButRetainsValidAdmissions(t *testing.T) {
+	root, err := filepath.EvalSymlinks(t.TempDir())
+	if err != nil {
+		t.Fatal(err)
+	}
+	s := Store{Root: root}
+	if err := os.Mkdir(s.dir(), 0o700); err != nil {
+		t.Fatal(err)
+	}
+	a := Admission{ID: "view_00000000000000000000000000000001", Organization: "fixture", Project: "fixture", Seat: "one", Evidence: "operator attestation", Entitlement: "configured, not verified", Tmux: "/usr/bin/unused", Socket: "/unused", Pane: "%1", Server: processidentity.Identity{PID: 1}, Process: processidentity.Identity{PID: 2}, ExpiresAt: time.Now().Add(time.Hour)}
+	write := func(a Admission) {
+		t.Helper()
+		data, _ := json.Marshal(a)
+		if err := os.WriteFile(filepath.Join(s.dir(), a.ID+".json"), data, 0o600); err != nil {
+			t.Fatal(err)
+		}
+	}
+	write(a)
+	expired := a
+	expired.ID = "view_00000000000000000000000000000002"
+	expired.ExpiresAt = time.Now().Add(-time.Minute)
+	write(expired)
+	rows, err := s.List()
+	if err != nil || len(rows) != 1 || rows[0].ID != a.ID {
+		t.Fatalf("expired entry poisoned live roster: rows=%v err=%v", rows, err)
+	}
+	if _, err := s.Load(expired.ID); err == nil {
+		t.Fatal("expiry no longer refuses content")
+	}
+	if err := os.Remove(filepath.Join(s.dir(), a.ID+".json")); err != nil {
+		t.Fatal(err)
+	}
+	rows, err = s.List()
+	if err != nil || len(rows) != 0 {
+		t.Fatalf("withdrawal not removed: %v %v", rows, err)
+	}
+	if err := os.WriteFile(filepath.Join(s.dir(), a.ID+".json"), []byte("broken"), 0o600); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.List(); err == nil {
+		t.Fatal("corruption silently hidden")
+	}
+}
+
+func TestCaptureProcessOutputAndTimeoutBounds(t *testing.T) {
+	// The test binary itself acts as the admitted executable; no provider or
+	// provider runs. A shell wrapper execs the helper; both cases must refuse promptly.
+	if os.Getenv("ZEO_VIEW_HELPER") != "" {
+		t.Fatal("helper environment must not leak into tests")
+	}
+	exe, err := os.Executable()
+	if err != nil {
+		t.Fatal(err)
+	}
+	for _, mode := range []string{"oversize", "stall"} {
+		t.Run(mode, func(t *testing.T) {
+			ctx, cancel := context.WithTimeout(context.Background(), 3*time.Second)
+			defer cancel()
+			start := time.Now()
+			// A short, private executable wrapper selects a test-only helper.
+			wrapper := filepath.Join(t.TempDir(), "helper")
+			body := "#!/bin/sh\nexec " + shellQuote(exe) + " -test.run=TestConsoleCommandHelper -- " + mode + "\n"
+			if err := os.WriteFile(wrapper, []byte(body), 0o700); err != nil {
+				t.Fatal(err)
+			}
+			data, err := command(ctx, Admission{Tmux: wrapper, Socket: "/unused"}, "unused")
+			if err == nil || len(data) != 0 || time.Since(start) > 2800*time.Millisecond {
+				t.Fatalf("limit failed: bytes=%d err=%v elapsed=%v", len(data), err, time.Since(start))
+			}
+		})
+	}
+}
+
+func TestConsoleCommandHelper(t *testing.T) {
+	args := os.Args
+	if len(args) < 2 {
+		return
+	}
+	switch args[len(args)-1] {
+	case "oversize":
+		_, _ = os.Stdout.Write([]byte(strings.Repeat("x", MaxSnapshot*3)))
+		os.Exit(0)
+	case "stall":
+		time.Sleep(10 * time.Second)
+		os.Exit(0)
+	}
+}
+
+func shellQuote(value string) string { return "'" + strings.ReplaceAll(value, "'", "'\\''") + "'" }
+
+func TestLiveServerReplacementAndPaneMovement(t *testing.T) {
+	if os.Getenv("ZEO_RUN_CONSOLE_VIEW_TEST") != "1" {
+		t.Skip("isolated real tmux test")
+	}
+	tmux, err := exec.LookPath("tmux")
+	if err != nil {
+		t.Fatal(err)
+	}
+	tmp, err := os.MkdirTemp("/tmp", "zeo-view-review-")
+	if err != nil {
+		t.Fatal(err)
+	}
+	root, err := filepath.EvalSymlinks(tmp)
+	if err != nil {
+		t.Fatal(err)
+	}
+	t.Cleanup(func() { os.RemoveAll(root) })
+	socket := filepath.Join(root, "test.sock")
+	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
+	defer cancel()
+	run := func(args ...string) string {
+		t.Helper()
+		data, err := exec.CommandContext(ctx, tmux, append([]string{"-S", socket, "-f", "/dev/null"}, args...)...).CombinedOutput()
+		if err != nil {
+			t.Fatalf("tmux fixture: %v %s", err, data)
+		}
+		return strings.TrimSpace(string(data))
+	}
+	identity := ""
+	t.Cleanup(func() {
+		data, err := exec.Command(tmux, "-S", socket, "display-message", "-p", "#{pid}:#{start_time}").Output()
+		if err == nil && strings.TrimSpace(string(data)) == identity {
+			_ = exec.Command(tmux, "-S", socket, "kill-server").Run()
+		}
+	})
+	start := func() string {
+		pane := run("new-session", "-d", "-s", "one", "-P", "-F", "#{pane_id}", "/bin/sleep", "120")
+		identity = run("display-message", "-p", "#{pid}:#{start_time}")
+		time.Sleep(50 * time.Millisecond)
+		return pane
+	}
+	pane := start()
+	s := Store{Root: root}
+	a, err := s.Admit(ctx, Admission{Organization: "fixture", Project: "fixture", Seat: "one", Evidence: "test-owned", Entitlement: "test-owned", Tmux: tmux, Socket: socket, Pane: pane, ExpiresAt: time.Now().Add(time.Hour)})
+	if err != nil {
+		t.Fatal(err)
+	}
+	run("new-session", "-d", "-s", "two", "/bin/sleep", "120")
+	run("move-pane", "-d", "-s", pane, "-t", "two:")
+	if _, err := s.Capture(ctx, a.ID); err != nil {
+		t.Fatalf("same process moved to another session: %v", err)
+	}
+	// A new server can allocate the same pane number on the same socket path.
+	run("kill-server")
+	for i := 0; i < 100; i++ {
+		if _, err := os.Stat(socket); os.IsNotExist(err) {
+			break
+		}
+		time.Sleep(10 * time.Millisecond)
+	}
+	replacement := start()
+	if replacement != pane {
+		t.Fatalf("fixture did not reuse pane ID: %s vs %s", replacement, pane)
+	}
+	if frame, err := s.Capture(ctx, a.ID); err == nil || len(frame.Screen) != 0 {
+		t.Fatal("replacement server inherited admission")
+	}
+}
diff --git a/internal/consoleview/view.go b/internal/consoleview/view.go
index e225e91..64e04d4 100644
--- a/internal/consoleview/view.go
+++ b/internal/consoleview/view.go
@@ -27,6 +27,9 @@ import (
 
 const MaxSnapshot = 256 << 10
 
+var errExpired = errors.New("console.admission_expired")
+var errWithdrawn = errors.New("console.admission_unavailable")
+
 var idPattern = regexp.MustCompile(`^view_[0-9a-f]{32}$`)
 var panePattern = regexp.MustCompile(`^%[0-9]+$`)
 
@@ -143,6 +146,9 @@ func (s Store) Load(id string) (Admission, error) {
 	}
 	data, err := seatprofile.ReadPrivateDocument(filepath.Join(s.dir(), id+".json"))
 	if err != nil {
+		if _, statErr := os.Lstat(filepath.Join(s.dir(), id+".json")); errors.Is(statErr, os.ErrNotExist) {
+			return Admission{}, errWithdrawn
+		}
 		return Admission{}, errors.New("console.admission_unavailable")
 	}
 	var a Admission
@@ -152,7 +158,7 @@ func (s Store) Load(id string) (Admission, error) {
 		return Admission{}, errors.New("console.invalid_admission")
 	}
 	if !time.Now().Before(a.ExpiresAt) {
-		return Admission{}, errors.New("console.admission_expired")
+		return Admission{}, errExpired
 	}
 	return a, nil
 }
@@ -171,8 +177,11 @@ func (s Store) List() ([]Row, error) {
 			continue
 		}
 		a, err := s.Load(strings.TrimSuffix(entry.Name(), ".json"))
+		if errors.Is(err, errExpired) || errors.Is(err, errWithdrawn) {
+			continue // No content or ordinary roster entry after expiry/withdrawal.
+		}
 		if err != nil {
-			return nil, err // A corrupt or expired admission is never silently omitted.
+			return nil, err // Malformed admissions remain an explicit repair state.
 		}
 		rows = append(rows, Row{a.ID, a.Organization, a.Project, a.Seat, a.ExpiresAt, "READ_ONLY_SNAPSHOT"})
 	}
@@ -246,13 +255,17 @@ func (s Store) Capture(ctx context.Context, id string) (Snapshot, error) {
 	return Snapshot{id, time.Now().UTC(), after.columns, after.rows, after.x, after.y, data}, nil
 }
 
-type limitedBuffer struct{ bytes.Buffer }
+// Do not embed bytes.Buffer: its promoted ReadFrom bypasses Write in io.Copy.
+type limitedBuffer struct{ buffer bytes.Buffer }
+
+func (b *limitedBuffer) Len() int      { return b.buffer.Len() }
+func (b *limitedBuffer) Bytes() []byte { return b.buffer.Bytes() }
 
 func (b *limitedBuffer) Write(p []byte) (int, error) {
 	if b.Len()+len(p) > MaxSnapshot {
 		return 0, errors.New("console.output_limit")
 	}
-	return b.Buffer.Write(p)
+	return b.buffer.Write(p)
 }
 
 func command(ctx context.Context, a Admission, args ...string) ([]byte, error) {

```
