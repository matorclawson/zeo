# Issues717 and719 — preparation checkpoint18

PREPARED / UNQUALIFIED. No completed-interface, deployment or SHIPPED claim.
Repository rodriveracom/zero-employee; branch codex/ci-review-reliability-20260921.
Exact unpushed head dbe34ef79f72ec83b2e742c606e348018ec39562.
Patch baselineb240fd075369f0af49a7805ebf544ad6f0b44bda (checkpoint17).

Operator gateway runtime.observe is read-only under enrolled read capability and
exact project scope. It excludes organization-wide seats/bindings, unscoped facts
and other projects' gap details, and refuses more than512 matching facts. Native
client models preserve evidence/timestamps/next actors and reject wrong scope,
duplicate fact identities and invalid bounds. IMPORTANT correction: OperatorScope
wire fields are organization_id/project_id, not organization/project. The prepared
reconciliation request example is corrected; typed Go fixtures already used the
right wire shape. Observation-map scope uses the same field names.

Selected enrolled projects now have a native Runtime status sheet in source.
It captures scope and connection before opening; each presentation has a newUUID.
It shows retained readback time, expandable states/evidence/owners/dependencies,
and next action as descriptive text only. Explicit refresh does not run provider
verification or an action. Empty/loading/failure states are distinguished; failed
same-scope refresh retains labeled history. Unknown recovery clocks omit as_of
rather than emitting year-one time. Request state rejects stale completion/failure/
cleanup, clears history on scope or complete connection change, and cannot relabel
same-name projects across runtimes. Prepared fixtures exercise these boundaries.

Go/Swift compilation, behavioral tests, real pointer/keyboard/window capture,
appearance/accessibility and full canonical-provider integration remain UNRUN.
Native-macos-delight skill was read and used; its real-window verification is
still owed under the separate candidate-execution restriction. Source preparation
is not a verified UI. No native app, service, provider or model was run.

Permitted static checks at exact cleanhead: qualified installed checker SHA256
54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1 reverified;
release-fragment(base9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b),no-python,
test-host-safety exit0.68advisories cmpidenticalb240fd07. gofmt-l empty/diffcheckclean.
No new717comments after owncheckpoint17comment5759370913. Named qualification
venue delegation remains outstanding under ruling5754861521; silence adds none.

Full717/719 remain ACTIVE/incomplete: current-head PR132 Appattestation, C1/live
recovery, operational gates/act9, publication end-to-end, panel orchestration,
accounting, containment and accepted work-ledger program remain open. No source
push, credentials, live mapping/enrollment/policy, activation, controller retry or
provider mutation. Historical Woodpecker PASS does not replace Appattestation.

## Incremental commits
96790936ea8906b517a7412d7b536f5978e70086 Expose project-scoped retained runtime facts through operator gateway
be53e0620128848a7a6bae62f7840bc3c1b81c3b Decode scoped runtime observations in the native operator client
4a2e8f0b716c258f1f3e70c3cb77d6e4c507de9b Show retained runtime evidence in a scoped native project sheet
0acb65457d0db58b5378dec39c366c23427b9983 Preserve unknown observation time and reset dismissed status reads
73950b21b8309f5ed9af838855f50659cb02947c Isolate native runtime read state and prepare stale-response fixtures
dbe34ef79f72ec83b2e742c606e348018ec39562 Bind native runtime history to the captured connection

## Exact incremental patch

```diff
diff --git a/Makefile b/Makefile
index 79217c5a..005b357f 100644
--- a/Makefile
+++ b/Makefile
@@ -302,7 +302,7 @@ verify-operator-shell: ## Native client recovery checks and signed unified Opera
 	@swiftc -warnings-as-errors -o build/operator-client/voice-lifecycle-tests app/ZEOPlayground/Voice/VoiceState.swift app/ZEOPlayground/Voice/VoiceCapture.swift app/ZEOPlaygroundTests/VoiceCaptureLifecycleTests.swift
 	@build/operator-client/voice-lifecycle-tests
 	@mkdir -p build/operator-client
-	@swiftc -warnings-as-errors -o build/operator-client/tests app/Operator/OperatorModels.swift app/Operator/OperatorGateway.swift app/Operator/OperatorAvailability.swift app/Operator/OperatorReviewScenario.swift app/Operator/OperatorStore.swift app/OperatorTests/OperatorClientTests.swift
+	@swiftc -warnings-as-errors -o build/operator-client/tests app/Operator/OperatorModels.swift app/Operator/OperatorGateway.swift app/Operator/OperatorRuntimeObservation.swift app/Operator/OperatorAvailability.swift app/Operator/OperatorReviewScenario.swift app/Operator/OperatorStore.swift app/OperatorTests/OperatorClientTests.swift
 	@build/operator-client/tests
 	@swiftc -warnings-as-errors -o build/operator-client/capture-tests app/Operator/OperatorModels.swift app/Operator/OperatorGateway.swift app/Operator/OperatorAvailability.swift app/Operator/OperatorReviewScenario.swift app/Operator/OperatorStore.swift app/Operator/OperatorCapturedSource.swift app/ZEOPlayground/Meeting/MeetingRecord.swift app/ZEOPlayground/Meeting/MeetingStore.swift app/ZEOPlayground/Meeting/MeetingTranscriptVersions.swift app/OperatorTests/OperatorCaptureTests.swift
 	@build/operator-client/capture-tests
diff --git a/app/Operator/OperatorRuntimeObservation.swift b/app/Operator/OperatorRuntimeObservation.swift
new file mode 100644
index 00000000..e6947d28
--- /dev/null
+++ b/app/Operator/OperatorRuntimeObservation.swift
@@ -0,0 +1,102 @@
+import Foundation
+
+// Retained evidence is presentation data. Neither a historical PASS nor a
+// suggested next action is executable authority in the native client.
+struct OperatorRuntimeFact: Codable, Sendable, Identifiable {
+  let kind: String
+  let source: String
+  let project: String
+  let reference: String
+  let state: String
+  let owner: String?
+  let dependencies: [String]?
+  let evidence: [String]?
+  let as_of: String?
+  let action: String?
+  let action_owner: String?
+
+  var id: String { [kind, source, project, reference].joined(separator: "\u{1f}") }
+}
+
+struct OperatorRuntimeObservation: Codable, Sendable {
+  let scope: OperatorScope
+  let observed_at: String
+  let facts: [OperatorRuntimeFact]
+  let evidence_gaps: [String]
+
+  func validate(for requestedScope: OperatorScope) throws {
+    guard scope == requestedScope, OperatorDate.parse(observed_at) != nil,
+      facts.count <= 512, evidence_gaps.count <= 32
+    else { throw OperatorClientError.invalidReply }
+    var identities = Set<String>()
+    for fact in facts {
+      guard fact.project == requestedScope.project_id,
+        !fact.kind.isEmpty, !fact.source.isEmpty, !fact.reference.isEmpty,
+        !fact.state.isEmpty, identities.insert(fact.id).inserted,
+        (fact.evidence?.count ?? 0) <= 128,
+        (fact.dependencies?.count ?? 0) <= 128,
+        fact.as_of == nil || OperatorDate.parse(fact.as_of ?? "") != nil
+      else { throw OperatorClientError.invalidReply }
+    }
+  }
+}
+
+extension OperatorGateway {
+  func runtimeObservation(scope: OperatorScope) async throws -> OperatorRuntimeObservation {
+    let reply = try await call("runtime.observe", params: .object([
+      "scope": .object([
+        "organization_id": .string(scope.organization_id),
+        "project_id": .string(scope.project_id),
+      ])
+    ]))
+    let observation = try reply.decode(OperatorRuntimeObservation.self)
+    try observation.validate(for: scope)
+    return observation
+  }
+}
+
+// The production view and behavior fixtures share this request state. Cancelling
+// a presentation invalidates its reply without relabeling retained observations.
+struct OperatorRuntimeReadState {
+  private(set) var observation: OperatorRuntimeObservation?
+  private(set) var failure: String?
+  private var request: UUID?
+  private var expectedScope: OperatorScope?
+  private var retainedConnection: OperatorConnection?
+  var loading: Bool { request != nil }
+
+  mutating func begin(scope: OperatorScope, connection: OperatorConnection) -> UUID? {
+    guard request == nil else { return nil }
+    if observation?.scope != scope || retainedConnection != connection { observation = nil }
+    retainedConnection = connection
+    let token = UUID()
+    request = token
+    expectedScope = scope
+    failure = nil
+    return token
+  }
+
+  mutating func complete(_ token: UUID, with value: OperatorRuntimeObservation) {
+    guard request == token, let expectedScope else { return }
+    do { try value.validate(for: expectedScope) }
+    catch { fail(token); return }
+    observation = value
+    request = nil
+    self.expectedScope = nil
+  }
+
+  mutating func fail(_ token: UUID) {
+    guard request == token else { return }
+    request = nil
+    expectedScope = nil
+    failure = observation == nil
+      ? "Runtime evidence is unavailable. Check the connection and enrolled project scope."
+      : "Refresh failed. The earlier readback is still shown."
+  }
+
+  mutating func cancel(_ token: UUID? = nil) {
+    guard token == nil || token == request else { return }
+    request = nil
+    expectedScope = nil
+  }
+}
diff --git a/app/Operator/OperatorRuntimeStatusView.swift b/app/Operator/OperatorRuntimeStatusView.swift
new file mode 100644
index 00000000..68582095
--- /dev/null
+++ b/app/Operator/OperatorRuntimeStatusView.swift
@@ -0,0 +1,93 @@
+import SwiftUI
+
+@MainActor
+struct OperatorRuntimeStatusView: View {
+  let scope: OperatorScope
+  let connection: OperatorConnection?
+  @Environment(\.dismiss) private var dismiss
+  @State private var read = OperatorRuntimeReadState()
+  private var observation: OperatorRuntimeObservation? { read.observation }
+  private var loading: Bool { read.loading }
+  private var failure: String? { read.failure }
+
+  var body: some View {
+    VStack(alignment: .leading, spacing: 16) {
+      HStack {
+        VStack(alignment: .leading, spacing: 4) {
+          Text("Runtime status").font(.title2.bold())
+          Text("\(scope.organization_id) / \(scope.project_id)").foregroundStyle(.secondary)
+        }
+        Spacer()
+        Button("Refresh", systemImage: "arrow.clockwise") { Task { await refresh() } }
+          .disabled(loading || connection == nil)
+          .help("Read retained runtime evidence for this project")
+        Button("Done") { dismiss() }.keyboardShortcut(.cancelAction)
+      }
+      Text("Retained evidence. Refresh reads runtime records; it does not verify current provider state.")
+        .font(.callout).foregroundStyle(.secondary)
+      if loading { ProgressView("Reading runtime evidence…").controlSize(.small) }
+      if let failure { Text(failure).font(.callout).foregroundStyle(.secondary) }
+      if let observation {
+        Text("Readback: \(observation.observed_at)").font(.caption).foregroundStyle(.secondary)
+          .textSelection(.enabled)
+        if observation.facts.isEmpty {
+          Text("No retained project facts were returned.").foregroundStyle(.secondary)
+        }
+        ScrollView {
+          LazyVStack(alignment: .leading, spacing: 12) {
+            ForEach(observation.facts) { fact in
+              DisclosureGroup {
+                VStack(alignment: .leading, spacing: 6) {
+                  Text("Reference: \(fact.reference)")
+                  Text("Source: \(fact.source)")
+				  if let owner = fact.owner, !owner.isEmpty { Text("Owner: \(owner)") }
+                  if let timestamp = fact.as_of { Text("Observed: \(timestamp)") }
+				  ForEach(Array((fact.dependencies ?? []).enumerated()), id: \.offset) { _, dependency in
+					Text("Depends on: \(dependency)")
+				  }
+                  ForEach(Array((fact.evidence ?? []).enumerated()), id: \.offset) { _, evidence in
+                    Text(evidence).font(.system(.caption, design: .monospaced))
+                  }
+                  if let action = fact.action, !action.isEmpty {
+                    Text("Next: \(action)")
+                    if let owner = fact.action_owner { Text("By: \(owner)") }
+                  }
+                }.font(.callout).textSelection(.enabled).padding(.top, 6)
+              } label: {
+                HStack {
+                  Text(fact.kind.replacingOccurrences(of: "_", with: " ").capitalized)
+                  Spacer()
+                  Text(fact.state).font(.caption.monospaced()).foregroundStyle(.secondary)
+                }
+              }
+              Divider()
+            }
+            ForEach(Array(observation.evidence_gaps.enumerated()), id: \.offset) { _, gap in
+              Text(gap).font(.callout).foregroundStyle(.secondary)
+            }
+          }
+        }
+      } else if !loading && failure == nil {
+        Text("Connect an enrolled runtime to read project evidence.").foregroundStyle(.secondary)
+      }
+    }
+    .padding(24).frame(minWidth: 580, idealWidth: 680, minHeight: 380, idealHeight: 520)
+    .task { await refresh() }
+    .onDisappear {
+      read.cancel()
+    }
+  }
+
+  private func refresh() async {
+    guard let connection, let request = read.begin(scope: scope, connection: connection) else { return }
+    defer { read.cancel(request) }
+    do {
+      let result = try await OperatorGateway(connection: connection).runtimeObservation(scope: scope)
+      guard !Task.isCancelled else { return }
+      read.complete(request, with: result)
+    } catch {
+      guard !Task.isCancelled else { return }
+      read.fail(request)
+    }
+  }
+}
diff --git a/app/Operator/OperatorWorkspaceViews.swift b/app/Operator/OperatorWorkspaceViews.swift
index df2bd827..17191415 100644
--- a/app/Operator/OperatorWorkspaceViews.swift
+++ b/app/Operator/OperatorWorkspaceViews.swift
@@ -13,6 +13,12 @@ struct OperatorWorkspaceBoard: View {
     @State private var showToolbarDate = false
     @State private var toolbarTaskID: String?
     @State private var tagFilter: String?
+	@State private var runtimeSelection: RuntimeSelection?
+	private struct RuntimeSelection: Identifiable {
+		let id = UUID()
+		let scope: OperatorScope
+		let connection: OperatorConnection
+	}
     private var actionableTask: OperatorTask? {
         tasks.first { $0.id == (workspace.highlightedTask ?? workspace.selectedTask) && $0.deleted == nil }
     }
@@ -185,6 +191,11 @@ struct OperatorWorkspaceBoard: View {
             }.labelStyle(.iconOnly).buttonStyle(OperatorToolbarButtonStyle()).foregroundStyle(.secondary).padding(.horizontal, 28).frame(height: 43)
         }
         .onReceive(NotificationCenter.default.publisher(for: .init("zeo.workspace.new"))) { _ in add() }
+		.sheet(item: $runtimeSelection) { selection in
+			OperatorRuntimeStatusView(scope: selection.scope, connection: selection.connection)
+		}
+		.onChange(of: workspace.selectedProject) { _ in runtimeSelection = nil }
+		.onChange(of: store.connection) { _ in runtimeSelection = nil }
         .onReceive(NotificationCenter.default.publisher(for: .init("zeo.workspace.finish"))) { _ in workspace.dismissTask() }
         .onReceive(NotificationCenter.default.publisher(for: .init("zeo.workspace.selection"))) { event in
             guard workspace.selectedTask == nil, let offset = event.object as? Int else { return }
@@ -203,6 +214,13 @@ struct OperatorWorkspaceBoard: View {
                 } else { Text(title) }
             }.font(.system(size: 26, weight: .bold))
             Spacer()
+			if let scope = scopes.first(where: { OperatorWorkspace.scopeID($0) == workspace.selectedProject }), let connection = store.connection {
+				Button("Runtime status", systemImage: "list.bullet.rectangle") {
+					runtimeSelection = RuntimeSelection(scope: scope, connection: connection)
+				}.disabled(store.connection == nil || store.isExample)
+				.help("Inspect retained runtime evidence for this project")
+				.accessibilityIdentifier("operator-runtime-status")
+			}
             if let project {
                 Menu {
                     Button(project.completed == nil ? "Complete Project" : "Reopen Project") {
diff --git a/app/OperatorTests/OperatorClientTests.swift b/app/OperatorTests/OperatorClientTests.swift
index bc2e39aa..b00a43d3 100644
--- a/app/OperatorTests/OperatorClientTests.swift
+++ b/app/OperatorTests/OperatorClientTests.swift
@@ -10,6 +10,58 @@ struct OperatorClientTests {
     }
     print("PASS \(name)")
   }
+  static func runtimeObservationModels() throws {
+    let raw = """
+      {"scope":{"organization_id":"org","project_id":"project"},
+       "observed_at":"2026-09-21T12:00:00Z","evidence_gaps":[],
+       "facts":[{"kind":"CI_CONTROLLER","source":"retained-controller-projection",
+       "project":"project","reference":"controller","state":"HELD",
+       "evidence":["provider_freshness=not_observed"],
+       "action":"Inspect current source","action_owner":"operator"}]}
+      """
+    let value = try JSONDecoder().decode(OperatorRuntimeObservation.self, from: Data(raw.utf8))
+    try value.validate(for: value.scope)
+    expect(value.facts[0].state == "HELD" && value.facts[0].action_owner == "operator",
+      "runtime observation retains hold and next actor")
+	let runtimeConnection = OperatorConnection(mode: .local, serverID: "runtime-one", operatorID: "owner")
+	var read = OperatorRuntimeReadState()
+	let abandoned = read.begin(scope: value.scope, connection: runtimeConnection)!
+	expect(read.begin(scope: value.scope, connection: runtimeConnection) == nil, "one runtime read at a time")
+	read.cancel()
+	let current = read.begin(scope: value.scope, connection: runtimeConnection)!
+	read.complete(abandoned, with: value)
+	read.fail(abandoned)
+	read.cancel(abandoned)
+	expect(read.loading && read.observation == nil && read.failure == nil,
+	  "late completion and cleanup cannot replace the new runtime read")
+	read.complete(current, with: value)
+	expect(!read.loading && read.observation?.facts.first?.state == "HELD",
+	  "current runtime read completes after reopen")
+	let failed = read.begin(scope: value.scope, connection: runtimeConnection)!
+	read.fail(failed)
+	expect(read.observation != nil && read.failure != nil && !read.loading,
+	  "failed refresh preserves labeled history")
+	var otherConnection = runtimeConnection
+	otherConnection.serverID = "runtime-two"
+	let switched = read.begin(scope: value.scope, connection: otherConnection)!
+	expect(read.observation == nil, "another runtime cannot inherit same-name project history")
+	read.fail(switched)
+	expect(read.observation == nil && read.failure != nil, "failed new-runtime read stays unavailable")
+	let foreignRequest = read.begin(scope: OperatorScope(organization_id: "other", project_id: "project"), connection: runtimeConnection)!
+	read.complete(foreignRequest, with: value)
+	expect(read.failure != nil && !read.loading && read.observation == nil,
+	  "request state refuses a foreign response without retaining another scope")
+    let duplicate = OperatorRuntimeObservation(scope: value.scope, observed_at: value.observed_at,
+      facts: value.facts + value.facts, evidence_gaps: [])
+    do {
+      try duplicate.validate(for: value.scope)
+      expect(false, "duplicate runtime fact refused")
+    } catch { expect(true, "duplicate runtime fact refused") }
+    do {
+      try value.validate(for: OperatorScope(organization_id: "other", project_id: "project"))
+      expect(false, "foreign runtime observation refused")
+    } catch { expect(true, "foreign runtime observation refused") }
+  }
   @MainActor
   static func main() async throws {
     if CommandLine.arguments.dropFirst().first == "gateway" {
@@ -27,6 +79,7 @@ struct OperatorClientTests {
         store.connected && store.plan != nil, "native Swift client decodes the real runtime plan")
       return
     }
+    try runtimeObservationModels()
     for name in ["Rod", "David"] {
       let example = OperatorStore(loadConnection: false)
       example.loadReviewScenario(name)
diff --git a/docs/ci-review-reliability-20260921.md b/docs/ci-review-reliability-20260921.md
index e61c4c64..2a2370cc 100644
--- a/docs/ci-review-reliability-20260921.md
+++ b/docs/ci-review-reliability-20260921.md
@@ -1551,3 +1551,105 @@ Prepared mapping fixture now includes policy storage and checks replacement both
 before and after changing the expected pin. Tests remain UNRUN; formatting and
 diff checks pass. Mapping example in the prior section is superseded by this
 required policy_digest field. No live configuration or controller execution ran.
+
+### Enrolled project observation gateway prepared
+
+The native client uses OperatorGateway, while architect.observe is a separate
+local-peer path. New runtime.observe uses existing enrolled read capability and
+requires params.scope:{organization,project}. It returns observed_at, only that
+project's retained facts, and a bounded generic evidence-gap indication. It does
+not return organization-wide seats/bindings, unscoped facts, arbitrary roots or
+other projects' gap details. More than512 matching facts refuses the observation
+instead of silently truncating it. No execution/retry operation is invoked.
+
+Existing socket fixture now prepares same-scope read and foreign-scope denial
+assertions. Tests remain UNRUN; installed gofmt/diff-check pass. Native view/model
+integration still remains to be implemented. Native-macos-delight skill and its
+Apple reference notes were read; real-window verification remains unavailable
+under the independent candidate-execution restriction, not a new skill approval.
+
+### Native observation model and scope contract prepared
+
+OperatorRuntimeObservation/OperatorRuntimeFact now preserve the gateway's retained
+facts, evidence, dependencies, timestamps and next-action metadata. The gateway
+extension sends the existing OperatorScope wire shape: organization_id/project_id.
+It rejects wrong response scope, foreign-project facts, duplicate identities,
+invalid timestamps and oversized collections. The model adds no action execution
+or automatic retry. The native shell source glob includes the file, and the
+explicit client test target now includes it too.
+
+Corrected the reconciliation request example: earlier prose/examples using
+scope:{organization,project} were inaccurate; all actual operator.Scope JSON uses
+scope:{organization_id,project_id}, including CI observation mapping entries.
+Go fixtures used the typed struct and did not have that wire-format mistake.
+
+Prepared native model assertions cover retained HELD/next actor, duplicate facts
+and foreign scope. They are UNRUN. Diff-check passes. No Swift compilation,
+behavioral or actual-window verification ran. The native view/state integration
+remains unfinished; this is not a completed interface or live qualification.
+
+### Native project runtime status sheet prepared
+
+The selected enrolled project now has a Runtime status button that captures its
+scope before opening a native sheet. The sheet performs one asynchronous retained
+observation and supports explicit Refresh and Done/Esc. It displays readback time,
+controller/review states, expandable exact evidence and next actor/action as text.
+It does not turn diagnostic actions into commands or color historical PASS as a
+new approval. Empty, disconnected, loading and failed-refresh states are explicit;
+a failed refresh keeps the earlier readback labeled as such.
+
+Changing selected project or connection dismisses the scope-bound sheet. A request
+generation plus task-cancellation check discards late results after dismissal.
+Networking remains in the existing detached gateway transport, outside view body
+construction. Synthetic review scenarios cannot open a live observation. The
+production shell source glob includes both new model and view files.
+
+Diff-check passes. No Swift compilation, behavior tests, pointer/keyboard tests,
+actual-window capture or appearance/accessibility verification ran. These remain
+required by native-macos-delight's verification workflow and blocked by the
+separate candidate-execution restriction; this source is PREPARED, not a verified
+interface. Next qualification must exercise scope/connection changes during a
+slow reply, refresh failure preserving history, disclosure selection/copy, Esc,
+keyboard traversal and empty/held/historical states in the real window.
+
+### Native observation edge cases corrected
+
+Standing recovery facts now omit as_of when no recovery clock has been observed,
+instead of serializing year-one time that the native timestamp validator correctly
+rejects. Unknown observation time remains unknown. The status sheet resets its
+loading flag as well as request generation on disappearance, allowing a retained
+view instance to refresh after reappearance while still discarding old results.
+Expanded facts now show owner and dependency references alongside evidence.
+
+Installed gofmt for the Go change and diff-check pass. No candidate compilation,
+Swift behavior tests or real-window verification ran. These corrections do not
+establish visual/interaction qualification or complete either issue.
+
+### Native observation request state is shared with fixtures
+
+The sheet now uses OperatorRuntimeReadState for request identity, loading,
+completion, failure and cancellation. Only the active request can change state;
+late completion, failure or deferred cleanup cannot cancel a newer read. A failed
+same-scope refresh retains labeled history. Beginning another scope clears the
+old observation, and completion revalidates the response against the scope
+captured at admission. The view retains task-cancellation checks.
+
+Prepared client fixtures exercise duplicate begin, dismissal/reopen, old response
+and cleanup arriving during a new request, current completion, failed refresh and
+foreign response refusal without retaining another scope's data. Tests are UNRUN;
+diff-check passes. This provides reviewable state coverage, not actual-window or
+behavioral qualification. No native app or candidate executable ran.
+
+### Native history is bound to connection identity
+
+The status sheet now captures both scope and connection when opened, with a new
+presentation UUID each time. Parent selection/connection changes still dismiss
+it, but the live view no longer reads a replacement connection from mutable store
+state. OperatorRuntimeReadState compares the complete OperatorConnection value
+before retaining earlier observations; a different server, device or transport
+configuration clears same-name project history before requesting new evidence.
+
+Prepared client assertions cover identical scope names on two runtimes and a
+failed read after switching, which must stay unavailable rather than display the
+first runtime's history. Fixtures remain UNRUN; diff-check passes. No native
+window or candidate executable ran. Live interaction qualification remains open.
diff --git a/docs/operator-review-reconciliation-719.md b/docs/operator-review-reconciliation-719.md
index 0acdeaae..c4b05924 100644
--- a/docs/operator-review-reconciliation-719.md
+++ b/docs/operator-review-reconciliation-719.md
@@ -28,7 +28,7 @@ identities. Keep the operation ID stable when retrieving or replaying this attem
   "operation_id": "review-reconcile-001",
   "method": "review.reconcile",
   "params": {
-    "scope": {"organization": "ORG", "project": "PROJECT"},
+    "scope": {"organization_id": "ORG", "project_id": "PROJECT"},
     "job_id": "EXACT_JOB_ID",
     "policy_id": "EXACT_POLICY_ID",
     "intent_digest": "sha256:EXACT_OBSERVED_INTENT_DIGEST"
diff --git a/internal/operator/store.go b/internal/operator/store.go
index ea7dd86a..6952ab6b 100644
--- a/internal/operator/store.go
+++ b/internal/operator/store.go
@@ -390,7 +390,7 @@ func (s Store) Handle(deviceID string, r Request, now time.Time, backend Backend
 		if !mutation {
 			var value any
 			var e error
-			if r.Method == "meeting.get" || r.Method == "change.get" || r.Method == "project.list" || r.Method == "project.status" || strings.HasPrefix(r.Method, "money.") {
+			if r.Method == "runtime.observe" || r.Method == "meeting.get" || r.Method == "change.get" || r.Method == "project.list" || r.Method == "project.status" || strings.HasPrefix(r.Method, "money.") {
 				if backend == nil {
 					return ErrDenied
 				}
@@ -514,7 +514,7 @@ func methodCapability(m string) (string, bool) {
 		return "review-reconcile", true
 	case "hello", "operation.get", "work.list", "events.list", "recovery.get":
 		return "read", false
-	case "meeting.get", "change.get", "project.list", "project.status":
+	case "runtime.observe", "meeting.get", "change.get", "project.list", "project.status":
 		return "read", false
 	case "plan.get":
 		return "plan", false
diff --git a/internal/service/operator.go b/internal/service/operator.go
index 1415b3df..205cef69 100644
--- a/internal/service/operator.go
+++ b/internal/service/operator.go
@@ -24,6 +24,9 @@ func (c *Coordinator) handleOperator(ctx context.Context, request RequestEnvelop
 	// Disconnecting stdio or the local forwarding socket does not cancel an
 	// authorized submission. Its own bounded provider call and journal own it.
 	backend := func(d operator.Device, r operator.Request, recovering bool, lookup func(string) (operator.Operation, bool)) (any, error) {
+		if r.Method == "runtime.observe" {
+			return c.operatorRuntimeObservation(d, r)
+		}
 		if r.Method == "review.reconcile" {
 			return c.operatorReviewReconcile(ctx, d, r, recovering)
 		}
diff --git a/internal/service/operator_review_socket_test.go b/internal/service/operator_review_socket_test.go
index eb73ec63..5e1e23b4 100644
--- a/internal/service/operator_review_socket_test.go
+++ b/internal/service/operator_review_socket_test.go
@@ -59,6 +59,16 @@ func TestOperatorReviewSocketAdmissionAndInterruptedReservation(t *testing.T) {
 		callMeetingAPI(t, ctx, server.SocketPath(), "operator.request", operator.GatewayRequest{DeviceID: device, Request: request}, &reply)
 		return reply
 	}
+	observeParams, _ := json.Marshal(map[string]operator.Scope{"scope": scope})
+	observed := invoke("reader", operator.Request{Version: 1, RequestID: "observe", Method: "runtime.observe", Params: observeParams})
+	var runtimeView operatorRuntimeObservation
+	if observed.Error != "" || json.Unmarshal(observed.Result, &runtimeView) != nil || runtimeView.Scope != scope || runtimeView.ObservedAt.IsZero() {
+		t.Fatal("scoped read unavailable through gateway", observed)
+	}
+	foreignParams, _ := json.Marshal(map[string]operator.Scope{"scope": {Organization: "other", Project: scope.Project}})
+	if reply := invoke("reader", operator.Request{Version: 1, RequestID: "foreign-observe", Method: "runtime.observe", Params: foreignParams}); reply.Error != operator.ErrDenied.Error() {
+		t.Fatal("foreign scope observed through gateway", reply)
+	}
 	if reply := invoke("reader", request); reply.Error != operator.ErrDenied.Error() {
 		t.Fatal("ordinary device admitted", reply)
 	}
diff --git a/internal/service/operator_runtime_observation.go b/internal/service/operator_runtime_observation.go
new file mode 100644
index 00000000..f2041b6b
--- /dev/null
+++ b/internal/service/operator_runtime_observation.go
@@ -0,0 +1,52 @@
+package service
+
+import (
+	"errors"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
+	"github.com/zeroemployeeorg/zero-employee/internal/operator"
+)
+
+type operatorRuntimeObservation struct {
+	Scope        operator.Scope           `json:"scope"`
+	ObservedAt   time.Time                `json:"observed_at"`
+	Facts        []lifecycle.OperatorFact `json:"facts"`
+	EvidenceGaps []string                 `json:"evidence_gaps"`
+}
+
+// The enrolled gateway exposes only the requested project's retained facts.
+// Organization-wide seats/bindings and unscoped facts do not cross this surface.
+func (c *Coordinator) operatorRuntimeObservation(device operator.Device, request operator.Request) (any, error) {
+	var params struct {
+		Scope operator.Scope `json:"scope"`
+	}
+	if request.Method != "runtime.observe" || operator.Decode(request.Params, &params) != nil || !params.Scope.Valid() {
+		return nil, operator.ErrInvalid
+	}
+	if !operator.AllowedScope(device.Scopes, params.Scope) {
+		return nil, operator.ErrDenied
+	}
+	observation := lifecycle.OperatorObservation{Organization: params.Scope.Organization, ObservedAt: time.Now().UTC()}
+	if c.lifecycle == nil || c.lifecycle.Store == nil {
+		c.ciObservationFacts(&observation)
+		observation.EvidenceGaps = append(observation.EvidenceGaps, "runtime lifecycle unavailable")
+	} else {
+		c.architectFacts(&observation)
+	}
+	result := operatorRuntimeObservation{Scope: params.Scope, ObservedAt: observation.ObservedAt, Facts: []lifecycle.OperatorFact{}, EvidenceGaps: []string{}}
+	for _, fact := range observation.Facts {
+		if fact.Project == params.Scope.Project {
+			result.Facts = append(result.Facts, fact)
+		}
+	}
+	if len(result.Facts) > 512 {
+		return nil, errors.New("operator.runtime_observation_limit")
+	}
+	// Global gaps can describe another project. State the boundary without
+	// transferring those details into a narrower enrolled scope.
+	if len(observation.EvidenceGaps) != 0 {
+		result.EvidenceGaps = append(result.EvidenceGaps, "Some runtime evidence is unavailable; listed facts are retained observations.")
+	}
+	return result, nil
+}
diff --git a/internal/service/standing_recovery.go b/internal/service/standing_recovery.go
index 29c980a9..64c96505 100644
--- a/internal/service/standing_recovery.go
+++ b/internal/service/standing_recovery.go
@@ -88,6 +88,10 @@ func (c *Coordinator) standingRecoveryFacts(r *lifecycle.OperatorObservation) {
 			continue
 		}
 		state := "EXECUTION_LEASE_VALID"
+		lastClock := ""
+		if !v.LastClock.IsZero() {
+			lastClock = v.LastClock.Format(time.RFC3339Nano)
+		}
 		if !r.ObservedAt.Before(v.Execution.Until) {
 			state = "EXECUTION_LEASE_EXPIRED"
 		}
@@ -99,7 +103,7 @@ func (c *Coordinator) standingRecoveryFacts(r *lifecycle.OperatorObservation) {
 			}
 			r.Facts = append(r.Facts, lifecycle.OperatorFact{Kind: "AUTHORITY", Source: "operator-recovery-policy", Project: v.Policy.Scope, Reference: admission.Reference, Owner: "operator", State: policyState, AsOf: r.ObservedAt.Format(time.RFC3339Nano), Evidence: []string{admission.Approval.PolicyDigest, admission.Approval.ExpiresAt.Format(time.RFC3339Nano)}})
 		}
-		r.Facts = append(r.Facts, lifecycle.OperatorFact{Kind: "RECOVERY", Source: "standing-recovery-canonical-checkpoint", Project: v.Policy.Scope, Reference: id, Owner: v.Policy.Role, State: state, Action: v.Escalation, ActionOwner: "operator", AsOf: v.LastClock.Format(time.RFC3339Nano), Evidence: []string{v.Policy.Assignment, fmt.Sprintf("execution generation %d; supervisor generation %d; lifetime attempts %d; window attempts %d/%d; next attempt %s", v.Execution.Generation, v.Supervisor.Generation, v.Attempts, len(v.RestartTimes), v.Policy.MaxReplacements, v.NextAttempt.Format(time.RFC3339Nano)), "responsiveness: " + v.Observation.ReceivedAt.Format(time.RFC3339Nano), "progress: " + v.Observation.ProgressAt.Format(time.RFC3339Nano), "suspicion: " + v.Observation.Suspicion, "termination: " + v.Observation.Termination, "descendants: " + v.Observation.Descendants, "external effects: " + v.Observation.ExternalEffects}})
+		r.Facts = append(r.Facts, lifecycle.OperatorFact{Kind: "RECOVERY", Source: "standing-recovery-canonical-checkpoint", Project: v.Policy.Scope, Reference: id, Owner: v.Policy.Role, State: state, Action: v.Escalation, ActionOwner: "operator", AsOf: lastClock, Evidence: []string{v.Policy.Assignment, fmt.Sprintf("execution generation %d; supervisor generation %d; lifetime attempts %d; window attempts %d/%d; next attempt %s", v.Execution.Generation, v.Supervisor.Generation, v.Attempts, len(v.RestartTimes), v.Policy.MaxReplacements, v.NextAttempt.Format(time.RFC3339Nano)), "responsiveness: " + v.Observation.ReceivedAt.Format(time.RFC3339Nano), "progress: " + v.Observation.ProgressAt.Format(time.RFC3339Nano), "suspicion: " + v.Observation.Suspicion, "termination: " + v.Observation.Termination, "descendants: " + v.Observation.Descendants, "external effects: " + v.Observation.ExternalEffects}})
 		if v.NativeAttempt != nil {
 			action := ""
 			if v.NativeAttempt.State == "START_RESERVED" || v.NativeAttempt.State == "CLAIM_RESERVED" {
```
