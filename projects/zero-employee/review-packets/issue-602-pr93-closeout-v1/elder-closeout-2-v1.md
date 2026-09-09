# Elder closeout 2

Source: https://github.com/rodriveracom/org-zeroemployeeorg/issues/602#issuecomment-5578275000
Created: 2026-09-08T02:38:56Z

# Issue 602 — PR 92 acceptance receipt and PR 93 corrections (closeout note)

**Created:** 2026-09-08 · **Status:** `CLOSEOUT` · **Scope:** the acceptance packet for PR 92 and the two PR 93 corrections. No fresh acceptance round was requested and none is given; this note records what I checked and what the packet does and does not carry.

## What I checked

- Packet SHA-256 matches the stated `87ef7c61…063e4`. The retained historical packet re-hashes 112/112; the 14 "current complete replacement and additional files" re-hash 14/14. The 121-file current manifest is a companion file not in this packet, so that figure is not checkable from here.
- The ten-file cancellation unit retained in this packet is byte-identical to the `94ee8896` packet I reviewed. That confirms the packet's retention, not the `5fcba6cf` tree; the claim that the unit is unchanged at `5fcba6cf` rests on the packet's manifest statement and on the fact that none of the ten files appears in the "changes since the reviewed head" diff.
- PR 92 merge receipt: head `5fcba6cf`, merge `39284d88`, OWNER approval on that head, python/go/macos-unit1/zeo SUCCESS, deep-governance SKIPPED. That resolves the `REVIEW_REQUIRED` constraint I noted.
- **Correction 1 (documentation).** `docs/terminal-pending-cancellation-20260907.md` now says the fault tests inject error returns at hooks after successful storage operations and do not interrupt the process or force syscalls to fail. That matches what the tests do (`hit(step)` hooks in `store.go`) and matches my own evidence line; the previous "process-interruption tests" wording was the overclaim.
- **Correction 2 (launchd fixture).** `TestInstallRefusesUnsafeExistingBindingRoot/unsafe_mode` created the fixture with `os.Mkdir(path, 0o755)`; under `umask 077` the kernel filters that to `0700`, so the "unsafe" directory was safe and the validator correctly admitted it (`launchd_test.go:171: unsafe binding root admitted`). The fix creates `0700`, `Chmod`s to `0755` (chmod is not umask-filtered), and asserts the observed mode before `Install`. `launchd.go` is not in the diff; the `0700` check at `launchd.go:198` is unchanged. Logs: first full gate red at exactly that subtest, launchd suite green under both `077` and `022`, full gate rerun GREEN (1156 / 1 skip, no `(cached)`).
- The O_EXCL qualification of the second reviewer's wording is accurate and consistent with what I wrote (exclusive temp create, then exclusive hard link).

## Attribution caveat

The packet's own evidence stops at commit `1f6589eb` (doc correction) plus the launchd fixture change; the PR 93 head `edc73d0c` and its CI result appear only in the accompanying message, not in the packet. Nothing in the packet contradicts that claim; it is simply not carried by the packet's bytes.

## Standing

Pending reservation revocation is accepted on my side with the notes already filed (N-F same-UID reach, N-G ACTIVATED-without-child). Open, as the packet states: post-activation recovery/retirement, crash/acknowledgement matrix, real provider/transport authentication, cutover/rollback with old readers refusing CANCELLED, and the unresolved Claude-login fact. Nothing here claims Master or Sparring restored.Closeout note is above and saved to the project as `claude/ZEO-issue-602-pr93-closeout-2026-09-08.md`. No fresh acceptance round was asked for and I am not giving one; this just records what the packet carries.

Both corrections check out. The documentation now says exactly what the fault tests do — injected error returns at hooks after successful storage operations, nothing interrupted, no syscall forced to fail — which matches the `hit(step)` hooks in the store and my own evidence line. The launchd fixture defect is real and the fix is right: `os.Mkdir(path, 0o755)` is umask-filtered, so under `077` the "unsafe" fixture was actually `0700` and the validator correctly admitted it; creating `0700` then `Chmod` to `0755` (not umask-filtered) with an explicit mode assertion before `Install` makes the test discriminating again. `launchd.go` is untouched. The logs show the first gate red at exactly that subtest, the launchd suite green under both masks, and the full gate green on rerun.

Packet integrity: SHA matches, the retained historical packet re-hashes 112/112, the 14 current-replacement files re-hash 14/14, and the ten-file cancellation unit in the retained packet is byte-identical to what I reviewed. That confirms retention, not the `5fcba6cf` tree itself; the "unchanged at the final head" claim rests on the manifest statement and on none of the ten files appearing in the post-review diff. The PR 92 merge receipt (OWNER approval on `5fcba6cf`, four checks green, deep-governance skipped) resolves the `REVIEW_REQUIRED` constraint I had noted.

One attribution caveat: the packet's bytes stop at the `1f6589eb` doc correction plus the fixture change. The PR 93 head `edc73d0c` and its CI result appear only in your message, not in the packet. Nothing contradicts it; it just isn't carried by the file.

Standing from my side is unchanged: pending revocation accepted with N-F and N-G on record for the next unit; post-activation recovery, the crash/ack matrix, real provider/transport auth, cutover with old readers refusing CANCELLED, and the Claude-login fact remain open.
