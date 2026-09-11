---
sow: operator-runtime-restoration
n: 63
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: RECON
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
restaufwand: 5
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator renewed continued recovery 2026-09-10
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

Continues SOW62 at 667d234d, committed and pushed. Principal continues the operator-authorized restoration under judge-dredd oversight.

The full repository gate now PASSED at 50d28c501cba6d462797796259ab9178c6908128. Request 6b5fce18e841e2a73444ed89a7ec0b8c4c09693a02dde3985b1ceb46bc1fe5b3, plan runtime-principal-boot-v17, completed 2026-09-10T11:51:55.235167Z. Whole 22706-byte log read and verified against accepted35 receipt, SHA256 7e82b9e464ba7b6bd888f6cf28604d426f6aaed4c65b75a302e576bec395fdf7. Python 1274 passed with one known sibling-org-hook skip; format, lint, release-fragment, wheel/sdist isolation, installed entrypoint and project registry passed. All 31 Go packages passed the format/vet/race gate. No candidate tests ran on the host.

The preceding full v16 at 7df88a0728315c06df85ad85a1c6fd5cb6562e62 had one obsolete fixture precondition: test_principal_resolve_corrects_a_stale_row_via_projection tried to establish RAW corruption through the now-effective public load_instance and expected workspace-write. Correct behavior returned none. Root read the test and reported the fixture error, explicitly requiring production projection remain unchanged. Commit 50d28c5 changes only tests/test_relay.py: raw accessor establishes corruption; public load now positively asserts none; resolve checks remain. V16 request 5c79f7bf6fbe3db3985592338586162ccf7772d26d67f57e305aef1b6c15c504, whole 8812-byte log SHA256 abbdd73da5453a46cff628247a8ce1e38e6d92b199c1b01fb370114bb26fe4e7, records 1273 pass, one fail and one known skip, Go not reached.

All ten independent authority checks PASSED at the production implementation 7df88a0, unchanged by the test-only 50d28c5. Recovery v5 request 28eeb1e189b8c37f0de6a8c6c1d5cdcde18e2c0f5c2f3b50599dec8920b038eb completed 11:43:09.525426Z; whole 25876-byte log SHA256 05883ce6a1de967d60374ea5753b97d7a7e4e13ad4f5b1c6b085f76341056ad2 verified. Tests use actual processes for bootstrap/promotion races, heartbeat versus retirement and SIGKILL after canonical commit; they also cover missing and stale projections, binding redirection, canonical and projection write faults, and role consistency across public readers. The same role fixture requires Principal resolution to return the owner and Master resolution to exclude it.

Recovery v4 at edc6e95976e10a026786c68d69ef831cf4d18ebf first proved that second side failed: Principal load/list/resolve repaired the role but Master resolve also returned the owner. Request f64f4e1a3361485a26de69de1f6128b2404e9fda4c3932a2589d12023eb25abe, whole 26198-byte log SHA256 91bac8a29b9a276fa7f3d1a1d8a5757cb178d1d135b0bdb476cbf37e6f8107ba. Commit 7df88a0 then unified candidate projection before filtering for every seat. The canonical record settles the Principal owner's identity; it does not invent canonical knowledge of arbitrary Master/Sparring occupancy. That broader nonprincipal-corruption gap remains a separate finding.

Master cleared exact publication of 50d28c5 after the full gate, conditional on ancestry. Root reverified the existing trusted publisher binary SHA256 8d6290cf2067483b32c612073f2a881ce058411c593bc1d95ef06cb4a5c095d0, read prior remote b9dc5788bef2ddb61cd556bc52795ee62a1f5750, proved it an ancestor of 50d28c5 in the clean candidate, and invoked the already-tested receipt-gated publisher with exact plan, digest, request, SHA, ref, repository and destination URL. It returned PUBLISHED and receipt digest sha256:11df852c01a593ba665b988cefd727f5ab8963efd9307737486df567eeefc861. Remote readback matched exact 50d28c5. Evidence includes invocation-v2, ancestry-v2 and result-v2. PR109 comment https://github.com/rodriveracom/zero-employee/pull/109#issuecomment-5618312680 records verification and limits. Publication is review durability, not trunk merge, live binary replacement, seat restoration or production bridge acceptance.

Native Claude discovery succeeded through the corrected ordinary-controls invocation. Actual phase-a-attempt2 stream JSON records session 7613f712-141f-4428-8375-2863c800aed5, permissionMode default, tools=[ListAgents], exactly one real ListAgents tool call and its matching result containing 31 peers. Existing Master appears as master-zeoruntime-repo1-d5 [e2c2ff], tmux zeoruntime-master:@0.%0. Final event succeeded in two turns, cost0.3337705, no permission denials; stderr was empty. Whole 22769-byte output SHA256 ea484a0790174a768923e76df31791191aed327ffa78c2ff767472cf0d263649 is preserved with guard/settings and manifest. This proves independent provider-native discovery without bypassPermissions. It does not prove SendMessage, hook execution, receiver acknowledgement or unattended restart.

Root and Master approved the PhaseB target and exact 279-character canary payload proposed in bridge SOW5, under the same ordinary controls. Before launch, root read guard-phase-b.py and found wrong-type JSON paths could throw and exit1 rather than explicitly refuse with exit2. Top-level [] and message=null are actual examples. Root's initial tool_input=[] example was wrong because or{} normalizes the empty list; a nonempty list [1] is the corresponding exception case. The correction was relayed explicitly. New versioned guard/settings must validate object/string shapes and return exit2 on unexpected validation failures; Master owns byte-review and release of the same already-authorized canary after that narrow correction. The exact-pair send has not yet been observed.

Official source https://code.claude.com/docs/en/hooks#other-exit-codes confirms exit1 with no decision output is non-blocking, and PreToolUse timeout may also continue the tool. Therefore corrected script logic and a green canary cannot be presented as a production fail-closed boundary against hook startup/timeout failures. The production bridge must explicitly disposition what remains enforced when the hook does not execute. The canary's sender result, actual hook trace and receiver-side observation are separate proofs. Master must bind its acknowledgement to the payload digest and real native sender/event, not only the generic word RECEIVED.

Master explicitly released relay.py and cli.py to the existing bridge owner. Canonical resolver wiring and receiver-bound durable acknowledgement are now in that allocation. Raw accessors are not acceptable for effective authority or identity. Poll/receipt and unattended end-to-end validation remain unfinished; the published bridge code is not production acceptance.

Master initially called registry commands a final seating disposition. Root challenged that: registration alone neither starts a provider nor makes a seat functional. Root requested actual Claude startup with exact executable/profile/worktree/session binding, orientation packet, ResumeReceipt, native discovery and readiness, followed by registration of the actual session. Standby Principal begins with authority none; Sparring with ruling-only, runtime=claude. Original Master93826 and root24803 remain protected. A pinned Python entrypoint must adopt the published candidate explicitly, not depend on the operator's PATH. The now-stale Principal role GAP text must be updated before boot so it does not demand manual confirmation for an already-authorized standby launch.

A cross-language finding affects seating: Go project_relay.go reconciles runtime=zeo-console rows and writes authority none. Principal's canonical projection corrects its own fields, but Sparring has no such record. Master therefore requires actual runtime=claude for Sparring, avoiding silent later demotion. Registration itself can use the Python side without changing the daemon; actual provider startup/topology still requires a concrete disposition. No live successor is yet seated. Separate signing and native VM custody holds remain. The accepted35 daemon and all existing sessions are unchanged.

Next: finish native send/receiver proof; execute reviewed real standby Principal and Sparring startups; complete canonical bridge/ack/wakeup integration; run full and end-to-end validation on the final bridge revision. Root remains active.
