# Explicit overnight Operator request — 16 September 2026

The Operator requested an eight-hour work window while sleeping. The installed continuity build 2bb8c21b4468110441ed7a715785d430c9f8b7a2 admits requests for at most 30 minutes, so prompt wording alone cannot express this request.

This incremental extension adds `actor control prepare-outcome --duration 8h` and `execution_window_seconds` on the immutable lifecycle command. The default remains 30 minutes. Explicit durations are whole seconds from one second through eight hours. The service validates the declaration and expiry against the request issue time and current endpoint ownership expiry; preparation caps the expiry to ownership. The entire declaration and resulting deadline are covered by the existing exact-command dispatch resource digest and lease. No endpoint lease is renewed by this package. No changed or extended command can reuse a previously admitted digest.

The extension changes neither effect authorization nor provider permission mode. It does not enable autonomous outcome loops, bypass four-plane isolation admission, admit new actors, add recurring timers or reinject instructions. It permits one explicit longer Operator-directed request. Finishing that provider turn early ends its execution; an eight-hour window is not a guarantee of eight hours of progress. Context exhaustion, provider limits, review dependencies and effect-admission blockers can end useful work earlier. The prompt requires durable checkpoints and a truthful morning report rather than fabricated activity.

The attached overnight assignment prioritizes: reconcile actual main/review/qualification state; complete outstanding main qualification; finish SOW43 host/CLI wiring and live label-semantics verification; prove crash/restart transition invariants in isolated fixtures; obtain real independent review and use the supported signed delivery path; demonstrate the ordinary-PR two-check acceptance; then advance remaining migration/Actions retirement and local inference. Independent tasks can proceed during external waits. Architect/inbox/repository-boundary documentation is fallback work, not authorization for a new restructuring project overnight.

## Installation

`zeo-overnight-window-v1.sh --activate --resume` verifies the installed continuity-gkwks883 binary/manifest and source commit, prepares an isolated worktree, applies only the incremental extension, runs focused tests and builds before using supported coordinator stop/start. It restores the same endpoint/session identities and preserves the recovered relay. It refuses a coordinator restart while any nonterminal Runtime command is recorded. Earlier worktrees and SOW43 changes are not reset or edited.

The installed baseline was gofmt-formatted on the Mac; the installer formats the known baseline bytes with the installed gofmt and compares them to each source file before editing. Its emitted recovery.patch and local commit are the reviewable diff against the installed source. The downloadable source diff is a reference against the supplied source representation; it is not a substitute for the installer’s source checks.

After successful activation, the resume shell prepares one exact eight-hour request, admits its dispatch-only lease and issues it. Its directory is created exclusively; rerunning that shell cannot silently mint another request. The new command ID, actual deadline, instruction, lease, logs and patch are retained in the private repair directory. Use the printed console and /status or /show COMMAND_ID. Do not submit the assignment again via /send or run a resend loop.

The coordinator remains available after the terminal client detaches. This script does not change host sleep settings or prevent power/network/provider failures. The Operator must keep the Mac running for the request to progress.

## Verification

Regression cases cover the unchanged default, rejection of undeclared extension, explicit eight-hour acceptance, rejection beyond eight hours, negative durations, endpoint expiry, declared-window mismatch, expired commands, digest binding and service-level eight-hour admission/retry. Existing continuity tests remain in the Mac gate. Go is unavailable in the preparation environment; syntax and package construction are checked here, but Go compilation and tests must pass on the Mac before activation.

No remote publication, independent approval or signed qualification of this extension is implied by local installation. The overnight assignment requires incorporating the small incremental change into reviewed delivery, without reapplying all of the already-merged PR129 patch. Historical HELD states remain untouched. Autonomous post-rotation continuation remains a separate design/admission obligation.
