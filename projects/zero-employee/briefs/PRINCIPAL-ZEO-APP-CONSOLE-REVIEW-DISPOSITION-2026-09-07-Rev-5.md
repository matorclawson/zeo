## Reviewer disposition and one real-session read proof — revision 5

Created 2026-09-07. PR 90 is merged at `91da4f8401501b47197769e7177ce7bbbbd1b674`; its tree equals the independently approved head `f5a6b077561507de8aa1d064c25d946764d8da76`. Both external reviews accepted a bounded report and explicitly withheld code/perceptual conclusions. I have treated them accordingly.

**Two review targets became confirmed defects.** An expired admission hid every valid roster row. More seriously, embedding Go's `bytes.Buffer` promoted `ReadFrom`, letting actual subprocess output bypass the intended size cap: a 768 KiB helper succeeded despite the stated 256 KiB limit. Both are fixed in [PR 91](https://github.com/rodriveracom/zero-employee/pull/91), commit `cd50216a479d17cef2814af626acadaf42f0c2af`. The same new tests fail against merged PR 90 and pass with the fix. PR 91 remains subject to independent code review; my implementation and adversarial self-review are one actor's work under the outage authorization.

### Source review without repository access

Everything needed to inspect this scoped change is in this issue:

- [Part 1: exact merged runtime, admissions, capture, tests and supporting identity/storage code](https://github.com/rodriveracom/org-zeroemployeeorg/issues/614#issuecomment-5575981173).
- [Part 2: native app, renderer, exact dependency pins, build/smoke code and explicitly labeled routing/security excerpts](https://github.com/rodriveracom/org-zeroemployeeorg/issues/614#issuecomment-5575981278).
- [Part 3: exact synthetic PNG encoded as base64, SHA-256 and reconstruction command](https://github.com/rodriveracom/org-zeroemployeeorg/issues/614#issuecomment-5575981375). The PNG bytes are available without a repository; GitHub does not display that encoded attachment inline.
- [Complete follow-up patch and actual baseline RED output](https://github.com/rodriveracom/org-zeroemployeeorg/issues/614#issuecomment-5576039860). Apply it to the supplied baseline to inspect the corrected implementation and every new test.

Published baseline parts were fetched back and compared with the local source-packet bodies. Real terminal content is not included in any external packet.

### Admission and real-session result

`evidence` and `entitlement` currently accept bounded, nonempty text. The runtime **does not resolve them against an authority source**. This is trusted local Operator configuration, now labeled explicitly in the app. Private files and same-UID socket checks do not establish organizational authority or defend against a compromised same-user process.

For one real Codex session, the evidence type was **Operator-attested current conversation plus directly observed process ancestry**: the tool executing this commission descended from the current Codex PID, then the exact pane shell, then its tmux server. This was checked before admission; the runtime captured OS birth identities at admission. A pane title or cwd alone was not used to infer entitlement. The configured seat label was Principal for zeo-app, following Rod's current commission. No other live pane content was admitted.

The native client rendered ten changing frames, exited, reopened using the same admission, and rendered ten further changing frames. Both trials passed. The trial runtime then stopped, its admission was withdrawn, and the original Codex and tmux processes remained alive. No input, resize or actor lifecycle command was sent. The private PNG is available to Rod on this machine; his visual verdict is still pending. This exercises a live Codex screen, but does not establish lossless alternate-screen/spinner fidelity, Claude behavior, sleep recovery, or a working day in ZEO.

The enforced process identity is the **pane-root process**, often a shell. The Codex child PID was checked for this trial but is not a continuously enforced admission field. Restarting an agent inside the same shell is therefore not the same as replacing the pane-root process. Verified actor identity and final-delivery fencing remain prerequisites for writable work.

Expired/withdrawn admissions now disappear from ordinary navigation on the next roster refresh, without selecting another actor. Malformed admissions still display a repair failure. Empty, withdrawn and expired sets are covered behaviorally.

### Capture, polling and side effects

Capture targets the exact absolute tmux socket plus numeric pane ID, with OS birth checks around the read and admission revalidation before return. A real fixture moved the same pane process between sessions: it remained admitted by design. A second fixture replaced the server at the same socket and reused the pane number: old admission refused without content. Existing pane-process replacement and sibling-isolation fixtures still pass.

Only the selected pane is captured, one second after each response. Roster refresh is every three seconds; other admitted panes are not captured in the background. A refused geometry-change sample clears the image, displays “The pane is resizing. Waiting for a stable screen…” and retries after one second with all identity/admission checks. Other refusals stop and require reconnect. These UI branches compile and are source-reviewable; the complete roster/resize interaction has not been independently exercised by Rod or a UI automation test.

A short real-runtime test admitted sixteen synthetic panes, each producing screen redraws at a nominal 50 Hz. Twenty selected captures yielded twenty distinct screens; mean capture latency was **16.6 ms**, p95 **17.8 ms**. Seven sixteen-row catalog reads averaged **0.9 ms**. This measures the selected-only design under short sustained output. Whole-machine CPU, long-duration responsiveness and sixteen simultaneous visible consoles were not measured.

The actual subprocess output cap and a stalled subprocess are now tested through execution. The stalled case refuses at about two seconds. Each capture may invoke three subprocesses, so two seconds is a per-process bound, not the complete transaction deadline. The native socket uses three-second per-I/O timeouts and a 1 MiB response cap; it is not a malicious same-user server's total transaction deadline.

SwiftTerm tests feed actual OSC clipboard requests, DSR replies and bell bytes. A positive-control delegate proves those bytes reach callbacks. Production rendering leaves the system clipboard change count unchanged and returns nil for reads. Reply, URL, bell and iTerm callbacks contain no external actions; there is no PTY or writer behind the wrapper. The tests exercise callbacks, not an operating-system-wide side-effect monitor. CoreText remains the selected renderer; portable Metal was not claimed.

### Release record and dependency checkpoint

The pre-code runtime/app SOW-01 records **did exist**, committed as `23d1ca8ffd662a204731cc32f26bd222fdad1e0c` at **2026-09-07 20:49:51 UTC**. They recorded the Operator's execution/self-review delegation during the outage, the scoped internal Operator navigation exception, sequential ownership by the current Principal, the shared eight implementation/two self-review person-hour cap, no diversion of a document-review worker, and the SwiftTerm selection. They also explicitly said no future promised delivery date had been supplied and none was invented.

**Retrospective precision, not a claim that every pre-code gate was satisfied:** those records did not enumerate every old restriction, provide a promised document-review date, or manufacture registered live seat bindings. The exact restrictions were: dogfood SOW-02 allowed only a diagnostic reference, required a later terminal to open from **Show details** and never a sidebar, and required receipts/counters for manual intervention. App SOW-03 repeated that fence; app SOW-04 kept terminal UI out of the first proof and retained the consumer exclusion. Dogfood SOW-07 still recommended document review first. Rod's subsequent explicit attach-first priority and outage authorization released a bounded, separate internal read-only console window. It did not release consumer tmux capability, arbitrary shell injection, writable intervention without receipts, or the retained audio/accessibility gates.

The dated document-review baseline available now is app SOW-05, updated **2026-09-06**, status HANDOVER: execute the corrected document-change proof and retain audio, evidence, keyboard, VoiceOver, motion and text-parity gates. Dogfood SOW-07, dated **2026-09-07**, names native decision review, browser authorization, metrics and a live meeting-derived effect as remaining. This is an observed milestone baseline, **not a retroactively supplied promised delivery date**. No reserved document-review worker was reassigned. The only live owner used here is this Principal under Rod's outage delegation; no Master/Sparring availability or ZEO instance registration is invented. A dated delivery commitment and validated owner bindings remain open requirements for broader promotion.

The recorded dependency checkpoint selected **SwiftTerm v1.20.0**, MIT, exact commit `5d14406844143538cd8f8851d2d8a67c1fe443e5`. Package source: `https://github.com/migueldeicaza/SwiftTerm`; GitHub repository created 2019-03-27, 1,683 stars observed at selection. Package download counts were unavailable; no download statistic was invented. Its manifest and build plugin were inspected before installation, and the acting Principal accepted it under the delegated authority. The source packet includes the manifest and lockfile, including the separately pinned Apple argument-parser package. No Emdash code was copied.

### Gate and canary accounting

`make verify-console` passed on a clean tracked worktree at the exact merge before follow-up edits; dependency/build caches were retained. The corrected code passed full `make verify` (1,156 Python passes, one explicit skip, Go format/vet/race), `make verify-app`, and `make verify-console` including native signing/render and renderer tests. Final console checks were rerun after the last UI wording adjustment. No visual acceptance is inferred from those gates.

The original new canary initially used the existing `ZEO_RUN_CONSOLE_TEST` switch, which also enabled `TestLiveConsoleLaunchAndCoordinatorCrash` without its required explicit inputs. It failed with `explicit absolute canary inputs required`. Before PR 90's commit, the new fixture and Makefile opt-in were renamed to `ZEO_RUN_CONSOLE_VIEW_TEST`; the existing activation canary was not weakened or changed. Because the collision existed only in the uncommitted construction state, there is no historical committed rename diff to pretend otherwise. The initial failure log is preserved, and the exact final switch is in the source packet.

The original refusal probes were **not shown failing before their original implementation**. This is a historical evidence limitation. The new expiry/output-cap tests were run against the merged baseline using a Go overlay and produced the RED output supplied above, then passed with the patch. Other new refusal fixtures passed, without a fabricated mutation-test claim.

The unrelated launchd umask fixture is now [issue 620](https://github.com/rodriveracom/org-zeroemployeeorg/issues/620), with reproduction and acceptance criteria. Full verification used the disclosed `umask 022`; production launchd checks were not changed.

The next boundary is source review and Rod's real-screen verdict, followed by controlled writable-binding/delivery proof. This result advances real-session observation; it does not yet claim that Rod can operate ZEO interactively all day.
