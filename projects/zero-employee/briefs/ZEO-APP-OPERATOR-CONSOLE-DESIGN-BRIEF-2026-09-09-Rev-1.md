# A designed console inside Rod's work

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD FOR OPERATOR MOCK VERDICT

Design owner: **Principal (zeo-app)**. Operator: **Rod**. Governing feedback: issue614 comments 5594254644, 5594320410 and 5594340681, reproduced in the one-file review packet. The reviewer-authored draft is recorded as reviewer advice endorsed for action by Rod's current direction, not impersonated as a new signed Operator ruling.

## The disposition

Engineering acceptance stands. Visual acceptance is **rejected**, not merely pending. Rev3's actual captures are the negative product evidence. I own the sequencing failure: presenting only a diagnostic console made it the product Rod had to judge. Another polish list does not correct that.

PR100 was already merged at 4c7654f when I checked. Its source and receipts remain the mechanics record. The next native edit must label that feasibility window “Zeo Console — Diagnostic build”; the exact title change is queued behind the elders' explicit “before any further console UI code” mock gate. No production SwiftUI, terminal renderer or runtime resize behavior changes in this design submission. The diagnostic is not the app home and receives no further styling programme.

The next product work is one coherent Operator shell composition. The design-system file is **app/DesignStudies/OperatorConsole/Operator-Design-System-2026-09-09-Rev-1.md** in the application repository. It contains the actual first tokens, symbol set, materials, spacing, type, motion and accessibility rules now, before implementation. The current mock is **app/DesignStudies/OperatorConsole/operator-console-mock-v4.html**. It is an HTML design artifact rendered through WebKit, not a native SwiftUI screen. Platform controls, SF Symbols and Liquid Glass remain implementation targets; simulated toolbar styling is not proof of native quality.

## What Rod sees

Open a work item. Its artifact is the default content, with the work identity and source preserved. Choose Show details to inspect a seat inside that work. The mock opens at this already-expanded console state so the requested component is visible. Back to Change restores the artifact; the companion artifact frame demonstrates the same surrounding composition, not a second app. A small selection strip exposes Principal, Master, Sparring and Steward when those associations actually exist. For a seat without an active work association, open its explicit seat context; never manufacture a work item to give it a console.

On a laptop, show one readable terminal and quick seat switching. Do not inherit the external tmux window's four-way pixel layout as the app navigation. Mapping uses pane/session identity. A deliberate multi-console split may follow measured need; it is not part of this mock. The narrow layout collapses navigation instead of reducing terminal font size. On narrow native windows, a toolbar project/work picker keeps the hidden destinations reachable.

Quiet Authority supplies the authored glyph, warm opaque work paper, Carbon ink and selective Oxblood. Icons distinguish navigation purposes; one small state indicator replaces prose status walls. Pause observation, Reconnect, Choose runtime and Details sit in the native toolbar. Evidence, credentials, entitlement and expiry are disclosed on demand, with urgent actionable state surfaced when true. This is an advanced work surface for Rod; it is not the entry experience forced on a client business operator.

All mock text is illustrative. In particular the terminal's checkmarks, seat name, work association, path and “Attached” label are **not live results**. HTML seat buttons change a label only, the artifact is a sample, and no mock button performs an external effect. The screenshot itself carries that evidence label. Production must retain an actual terminal surface; the mock does not authorize translating agent output into bespoke chat bubbles.

## Resolve the geometry fork explicitly

**Managed geometry is the everyday target.** The runtime grants one authenticated client a scoped geometry lease for an exact actor/session generation, pane and containing window. “Runtime launched it” alone is insufficient if another client can resize the same window. Initially qualify a dedicated single-pane managed window; refuse shared-layout geometry mutation until its ownership rules are proven. Do not repartition, migrate, kill or relaunch Rod's existing four-pane sessions merely to fit the UI.

The client derives columns/rows from the available viewport and stable readable cell metrics, coalesces resize events, and submits a monotonic sequence under that lease. The runtime validates identity, lease generation, bounds and actual window topology before applying a size; it returns the applied geometry and sequence. Stale, duplicate, out-of-order, revoked and wrong-owner requests cannot displace newer geometry. No ordinary horizontal panning; preserve real vertical history rather than interpreting “zero scrollbars” as removing scrollback. TUI redraw comes from the resized terminal, never client-side rewrapping of captured cells.

**External-client coexistence must be demonstrated.** An external observer can be admitted without sizing authority; an existing ordinary iTerm client must not silently have its mode changed or be detached. An unknown competing client causes explicit ownership refusal or loss, not a resize tug-of-war. Reconnect obtains a fresh lease only after exact-session revalidation and keeps the actor running. Closing the app releases ownership without killing execution or arbitrarily shrinking the window. Runtime restart invalidates old leases and preserves a safe last size until ownership is re-established. These are proposed protocol requirements, not existing API claims.

Geometry and input permissions remain distinct. A geometry-enabled observation does not imply writable input. The mock cursor shows the eventual interactive composition only; native implementation must suppress an input affordance when input is not admitted. The existing READ_ONLY_SNAPSHOT admission and its unchanged-source-geometry tests remain intact for mirror mode.

**Mirror is compatibility inspection.** The default overview can fit the fixed grid, explicitly labelled as an overview that is not at reading size. The primary readable choices are 1:1 inspection and Open in terminal. This reconciles Reviewer A's fit-to-width overview with Reviewer B's rejection of shrunken text as normal work. It does not present shrinking as the responsive solution. State the source as iTerm only when runtime evidence establishes it; otherwise say Mirrored terminal. Do not disguise a cropped excerpt as the whole pane. Full 1:1 reachability, keyboard panning and external handoff must be demonstrated later.

## Ground in source, not analogy

At emdash a5a8379518017f5ddf5a79a7c74ca6b4f1203baa, packages/core/src/runtimes/terminals/node/runtime/runtime.ts:257 delegates terminal resize to the registry. services/pty/api/pty-session.ts:53 calls the process resize, and services/pty/api/node/node-pty-spawner.ts:90 forwards bounded integer dimensions to node-pty. This is concrete process geometry, not snapshot wrapping. These inspected methods do not establish a ZEO-compatible multi-client ownership lease; that is our proposed contract, not a feature attributed to Emdash.

At zeo-app's merged source, app/ConsoleRenderer/Sources/ZEOConsoleRenderer/ConsoleScreen.swift:62 explicitly keeps source columns/rows and sizes the local document to natural cell size. internal/consoleview/view.go:203 advertises READ_ONLY_SNAPSHOT. The scrolling is therefore a designed limitation of that compatibility mechanism, not a missed fit-to-window call.

The tmux manual distinguishes clients that affect sizing from ignore-size observers, and its control-mode documentation describes client dimensions. Those primitives inform the experiment but do not enforce ZEO identity, tenancy or ownership. Reference: https://man.openbsd.org/tmux.1 and https://github.com/tmux/tmux/wiki/Control-Mode . No tmux flags, external client settings or real sessions were changed during this mock work.

## The next demonstration, after this mock is judged

Implement one native composition from the accepted mock, with real project/work/seat mappings, native toolbar and on-demand inspector, safe responsive geometry, and a related artifact. Capture a short original recording on Rod's laptop: narrow/normal/wide resizing at constant readable font; switching seats; disconnect/reconnect with the same actor; opening the artifact and returning. Include light/dark, Reduce Motion/Transparency and keyboard focus. Separately prove competing-owner rejection, external-client coexistence, lease loss/restart, a shared four-pane mirror, and continued actor life after closing the app. Required records are implementation evidence; the current mocks satisfy none of them.

This proposal preserves the original goal of Rod operating through ZEO. It does not declare the UI finished, promise an award, reopen accepted mechanics or substitute another strategic document for the one working composition. The immediate Operator gate is concrete: **Is this composition the direction to implement, or which visible part still misses Zeo's character and your working needs?**
