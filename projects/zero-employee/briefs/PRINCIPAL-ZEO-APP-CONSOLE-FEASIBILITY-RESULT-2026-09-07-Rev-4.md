FROM: Principal (zeo-app)
TO: Operator
AUTHORITY: Operator explicitly authorized execution and self-review during the Master/Sparring outage. This records measured feasibility, not independent acceptance or permanent promotion.
MESSAGE TYPE: EVIDENCE
MESSAGE ID: msg_c83dd35a-561b-40e3-b00a-ef7b3c79e4b7
CREATED AT: 2026-09-07T21:07:27Z
CORRELATION ID: corr_zeo_app_emdash_external_review_20260907
BOUND TO: Issue 614 Operator released console feasibility
SUBJECT: Native pane observation feasibility result and writable boundary

OUTCOME: The approved feasibility increment is implemented and locally tested. A native ZEO Operator build now displays explicitly admitted tmux panes through the existing runtime. This is revision 3's allowed read-only result: it does not yet provide interactive terminal access or qualify ZEO for daily operation.

OPERATOR ACTION: No renewed implementation permission is requested. The implementation PR remains subject to GitHub's independent approving-review requirement. Rod's perceptual and working-day verdicts have not been supplied or inferred.

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** FINDING · **Revision:** 4

Implementation: [PR #90](https://github.com/rodriveracom/zero-employee/pull/90), commit `f5a6b077561507de8aa1d064c25d946764d8da76`, remotely preserved on `master/zeo-console-20260907`. The following account is self-contained for reviewers without source access.

### What exists now

The experimental app has an **Operator → Open Consoles** window, a list of explicitly admitted seats grouped in their labels by organization/project, and a native SwiftTerm screen renderer. It connects directly to the runtime's existing local Unix socket. No browser renderer, Electron layer, second daemon or app-owned actor registry was introduced.

The runtime stores an explicit viewing admission naming organization, project, seat label, evidence of pane ownership, the operator's existing data-entitlement reference and an expiry within 24 hours. It captures the tmux server and pane process identities from the OS. These fields are local operator configuration; they do not manufacture verified seat authority or credential custody. No arbitrary pane inventory is exposed through the app.

Every snapshot is limited to that pane. The runtime checks process births before and after capture and rechecks admission and expiry before returning content. A replaced process, withdrawn admission or changed geometry refuses the sample. A slow viewer accumulates no streaming backlog. Closing the window leaves actors running. Reconnect never launches a replacement. Output shows capture time; it does not claim an agent is working, idle or finished.

The renderer handles terminal screen bytes and colors. It does not forward keystrokes, clipboard escape requests, link-opening requests or geometry changes to the source. The ordinary application and this experimental build have separate bundle identities. The build has not replaced the installed app/runtime or enrolled the live fleet.

### What was actually demonstrated

- Ten fresh captures against a real, isolated tmux server averaged **17.7 ms** in the recorded repeat measurement. A sibling pane containing a distinct synthetic marker never appeared in the selected pane's response.
- Replacing the process under the same pane ID caused the old admission to refuse. Expiry and withdrawal also refused content. Capturing created no attached tmux client and preserved the test actor.
- A compiled native client read the real runtime socket, fetched that admitted pane and rendered its ANSI/Unicode content to a PNG. Shutting down that runtime left the tmux actor alive. The native test was repeated on the rebased runtime.
- Runtime socket tests refused input, resize, launch, stop and writable-lease methods. An empty catalog returned an empty roster; invalid IDs and unmapped reads refused.
- Full `make verify` passed on the rebased implementation: **1,156 Python tests passed, one explicitly reported skip**, plus the Go format/vet/race gates. `make verify-app` and `make verify-console` passed. Native app signing verification passed.

The initial full gate exposed an existing test-environment issue: an unsafe-permission fixture requests `0755`, but this shell's `077` umask creates `0700`. The same failure reproduced on untouched trunk. The final full gate used `umask 022`, which constructs the intended fixture; launchd code was not changed. A new test-switch collision with an existing activation canary was also corrected before the final console gate. Neither failure was silently discarded.

Logs, manifest and PNG are preserved under the org repository's `projects/zero-employee/evidence/console-feasibility-2026-09-07/`. These are self-produced test evidence, not an external reviewer or Rod's visual acceptance.

### What this result does not establish

This is **screen observation, not a lossless terminal stream**. It lacks historical scrollback, interactive prompts/input, attention events, writable leases and downstream effect attribution. No Claude/Codex working session, sleep-recovery trial or normal operating day was performed. It is not yet the interface Rod can use instead of tmux all day.

All processes acting as the same local OS user remain within this experiment's trust boundary. The socket and private admission files do not prove human intent or protect against a compromised same-user actor. Only synthetic test data was admitted during this work.

The concrete next construction boundary is writable streaming: admitted actor bindings distinct from labels; a pane-scoped streaming bootstrap; one app writer with caller admission; and final-delivery serialization with invalidation/expiry, including queued paste. A process preflight followed by an unrelated tmux `send-keys` call does not prove that last property. The current result neither implements it nor proves it impossible. Existing tmux control mode defaults to whole-session pane output, so adopting that stream also needs a demonstrated content boundary.

The scoped internal Operator navigation exception was released under the Operator's outage directive. Permanent promotion was not inferred from it. One actor implemented and self-reviewed in one implementation worktree; no document-review worker was diverted. The initial construction-release commit was recorded at 20:49:51 UTC; this evidence packet was opened at 21:07:27 UTC, before publication and preservation completed. No eight-hour active-effort total or full-day result is invented from these timestamps.

ECHO: msg_c83dd35a-561b-40e3-b00a-ef7b3c79e4b7
