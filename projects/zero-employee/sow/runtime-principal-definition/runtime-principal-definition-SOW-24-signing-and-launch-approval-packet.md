---
sow: runtime-principal-definition
n: 24
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-23-both-fixes-independently-verified-holding-for-final-gate.md
requested_by: "Master zeoruntime-master-g5: hold lifted for bounded, reversible preparation only -- pristine full seat-compatibility gate 22 passed at exactly 12d48b311f8cb4b9746b02349f39f1015864e201 (request 8ddd15d5, source eb7c278f, completed 15:00:55.754Z, log SHA256 1b71ccf64b7f12b7dc2b9db9395cd76e955888651451c35dd8cc93ac9d0ae171); assignment to prepare the exact Darwin binary, signing input/identity/output artifacts, transition artifacts, and a reviewable signing and launch approval packet, with every existing hold explicitly preserved and no step taken that is not reversible"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 5557d539cd7eb3b3b6246068dac1388dfbd25ac2
last_head_work_repo: 12d48b311f8cb4b9746b02349f39f1015864e201
issue_first: true
ledger:
  - claim: exact-darwin-binary-blocked-on-a-missing-clean-isolated-source-not-attempted-around
    state: BLOCKED
    commit: "zero-employee@12d48b311f8cb4b9746b02349f39f1015864e201"
    check: "internal/buildidentity/buildidentity.go read directly: the binary's own self-identification (ExecutableSource.Current()) comes from Go's AUTOMATIC VCS stamping (debug.ReadBuildInfo's vcs.revision/vcs.modified settings), populated by the go toolchain itself from a REAL git checkout's state at build time -- not an ldflags injection, not fakeable without a genuine clean checkout. This stream's only two assigned worktrees are the SOW-repo org checkout (wrong repo) and master-zeoruntime-repo2 (right repo, but git status --short shows real, uncommitted peer-stream edits -- M cmd/zeo/bridge_relay_authority.go, M cmd/zeo/bridge_watcher.go, M internal/unattendedbridge/bound_terminal_driver.go, M internal/unattendedbridge/bridge.go, M src/zero_employee/cli.py, M src/zero_employee/relay.py, plus two untracked files -- none touched, none stashed). A raw `git -C /Users/rodbot/code/zeroemployeeorg/zero-employee worktree add <any new path>` -- tried again this round, target INSIDE the already-proven-writable private scratch area -- was refused identically to the earlier finding: seatprofile.action_directory_unassigned. Root's own dedicated clone (seating-runtime-source-v1) that unblocked the runtime seating allocations is not assigned to this stream either. No stash, no fabricated VCS metadata, no repeated blind retry attempted -- this is reported as a missing precondition, not routed around."
    gate: "n/a -- BLOCKED; the canonical build command is specified below for whoever has (or is granted) a clean isolated source"
  - claim: signing-input-identity-output-artifacts-specified-against-the-existing-sanctioned-script
    state: FINDING
    commit: "zero-employee@12d48b311f8cb4b9746b02349f39f1015864e201"
    check: "scripts/sign-zeo-binary-v2.sh read in full: identifier com.zeroemployeeorg.zero-employee.zeo, expected team 4CY8NU24K8, expected certificate fingerprint 18518F308DBD22D522C9E89E627278C81D5BC754 (Developer ID Application: Rodrigo Rivera). Never mutates its input; copies to a NOT-YET-EXISTING output path first, signs only the copy; refuses a symlink or missing input; refuses if ZEO_SIGNING_IDENTITY is unset, ad-hoc (-), or throwaway-looking; verifies the resulting certificate fingerprint byte-for-byte (not a name match), the TeamIdentifier/Identifier fields exactly, and that the Designated Requirement no longer contains cdhash; records a diffable baseline. Documents its own credential boundary explicitly: a real keychain/Security-Agent prompt is not suppressed, scripted past, or automated -- whoever runs it with the real identity resolves that themselves. Not run by this stream; the codesign hold stays exactly where it was."
    gate: "n/a -- specification only; execution requires the real ZEO_SIGNING_IDENTITY credential, which this stream does not hold and the codesign hold explicitly bars attempting"
  - claim: transition-artifacts-specified-against-the-established-per-operation-transition-discipline
    state: FINDING
    commit: none
    check: "docs/terminal-restoration-transitions-20260907.md read in full: the established shape for a transition record in this org is a per-operation table (prerequisite and authority / durable record before effect / external effect and completion evidence / crash recovery), never a bare instruction. Applied below to the ONE operation this packet could ever authorize (deploy the newly signed build), explicitly NOT authorizing the operations this dispatch's own holds forbid (launch, live binary swap, supervisor install)."
    gate: "n/a -- specification only, no artifact executed"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-24 — signing and launch approval packet: prepared, not performed

Every fact below is bound to the exact snapshot `12d48b311f8cb4b9746b02349f39f1015864e201`
by content -- never "current HEAD," never "the tip of the branch." Re-read fresh this
revision, not carried forward from an earlier read: `git cat-file -t
12d48b311f8cb4b9746b02349f39f1015864e201` from `master-zeoruntime-repo2` confirms `commit`,
run again at the top of this task before anything else.

## 1. The exact Darwin binary -- BLOCKED, not attempted around

**Canonical build command** (`Makefile:197`, read directly): `go build -o bin/zeo
./cmd/zeo`, run from a checkout whose working tree is clean AND whose `HEAD` is exactly
`12d48b311f8cb4b9746b02349f39f1015864e201` -- the binary's own self-identification
(`internal/buildidentity.ExecutableSource.Current()`) depends on Go's automatic VCS
stamping populating `vcs.revision`/`vcs.modified` from that real git state at build time;
this cannot be faked with `-ldflags` or a plain, non-git file extraction.

**This stream does not currently have such a checkout, and could not produce one this
round.** Both of this stream's own assigned worktrees fail the requirement: the SOW-repo
org checkout is the wrong repository; `master-zeoruntime-repo2` (right repository) is
genuinely dirty with real, uncommitted peer-stream edits (`git status --short`, this
round: `bridge_relay_authority.go`, `bridge_watcher.go`,
`unattendedbridge/{bound_terminal_driver,bridge}.go`, `cli.py`, `relay.py` modified, two
files untracked) -- none touched, none stashed, since disturbing another stream's
in-flight uncommitted work is exactly the boundary this org holds absolute. A fresh
attempt at a raw `git worktree add` into a brand-new path -- this time inside the private
scratch area this stream has already proven it can write plain files into -- was refused
identically to the earlier finding (`seatprofile.action_directory_unassigned`), confirming
the constraint is structural, not positional. Root's own dedicated clean clone
(`seating-runtime-source-v1`) that unblocked the runtime seating allocations is not
assigned to this stream.

**Named remediation, mirroring the pattern that already worked once:** a second dedicated
clean clone of `zero-employee`, pinned at `12d48b311f8cb4b9746b02349f39f1015864e201`,
created the same way `seating-runtime-source-v1` was -- by whoever holds the directory
permission this stream's profile does not -- would let this stream (or whoever receives
it) run the build command above and hand back the resulting binary's path, size, and
SHA-256 for the packet. Not routed around; named as the precondition it is.

## 2. Signing input, identity, and output artifacts -- specified, not executed

`scripts/sign-zeo-binary-v2.sh` (read in full, this round) is already the sanctioned
mechanism -- not reinvented. Its documented contract, quoted rather than re-derived:

- **Identity:** `Developer ID Application: Rodrigo Rivera (4CY8NU24K8)`, pinned identifier
  `com.zeroemployeeorg.zero-employee.zeo`, expected certificate fingerprint
  `18518F308DBD22D522C9E89E627278C81D5BC754` -- read from `ZEO_SIGNING_IDENTITY` in the
  environment, refused if unset, ad-hoc (`-`), or throwaway-looking. This stream does not
  hold that credential and does not export it.
- **Input:** the built binary from step 1 (once it exists) -- must be an existing,
  regular, non-symlink file. Never mutated in place.
- **Output:** a path that must NOT already exist -- the script copies the input to this
  path FIRST, unsigned, and signs only the copy, so the input's own bytes and digest are
  preserved and recorded untouched. Proposed output path, for review:
  `bin/zeo-12d48b31-signed` (adjacent to the unsigned `bin/zeo`, named by the exact
  commit it was built from, never a generation counter that could be reused).
- **Verification, machine-checked by the script itself, not a name match:** the extracted
  certificate's SHA-1 fingerprint compared byte-for-byte against the pinned value; the
  TeamIdentifier/Identifier fields checked exactly; the Designated Requirement checked to
  no longer contain `cdhash`; a diffable baseline recorded (input SHA-256, output SHA-256,
  source commit, fingerprint, TeamIdentifier, Identifier, full DR text).
- **The credential boundary is explicit in the script's own header, not glossed over
  here:** a real keychain/Security-Agent prompt during signing is not suppressed,
  scripted past, or automated by this script, and this stream does not attempt to.

**Not run.** The codesign denial named in this dispatch stays exactly where it was --
this section specifies what the script would do, for whoever holds the real identity to
review and, if they choose, run.

## 3. Transition artifacts -- specified against the established discipline

`docs/terminal-restoration-transitions-20260907.md` establishes the shape this org already
uses for a transition record: prerequisite-and-authority / durable-record-before-effect /
external-effect-and-completion-evidence / crash-recovery, per operation -- never a bare
instruction. Applied to the one operation this packet could ever authorize, and
explicitly NOT to the operations this dispatch's own holds forbid:

| Operation | Prerequisite and authority | Durable record before effect | External effect and completion evidence | Crash recovery |
| --- | --- | --- | --- | --- |
| Deploy signed build (candidate only -- NOT swap, NOT launch, NOT supervisor install) | Signed binary passes the v2 script's own machine verification (fingerprint, TeamID, DR no longer cdhash); reviewed and released by root/Operator, never this stream | This SOW plus the script's own diffable baseline, filed before any deployment step runs | A deployment location and activation mechanism named explicitly by whoever performs it -- NOT specified here, since specifying it would imply this stream is proposing the swap itself | Ambiguity about whether a partial deployment landed preserves the CURRENT accepted-35 binary untouched; no automatic retry, no inference from absence |

**Explicitly out of scope for this packet, restating the dispatch's own holds as this
table's boundary, not as a separate reminder:** no live binary swap, no supervisor
installed with this release, no launch of either seat, no authority granted to standby
Principal, the existing 31 consoles and the original Master (`93826`) untouched, no
codesign retry or reroute, no Sparring terminal-launch classifier retry or reroute, no
permission-mode change, no consent automation.

## The packet, assembled

1. **Binary:** not yet producible by this stream -- blocked on a missing clean source,
   remediation named in s1.
2. **Signing:** fully specified against the existing, sanctioned `sign-zeo-binary-v2.sh`,
   identity/fingerprint/output path named, not executed.
3. **Transition:** one operation specified (deploy-signed-build-only) against the
   established per-operation-transition discipline, everything else this dispatch holds
   explicitly named as out of scope in the same table.
4. **This document** is the reviewable packet -- incomplete on the one item this stream
   could not produce, complete and precise on the two it could.

## Every hold restated, in force, unchanged

The prior codesign denial and the Sparring terminal-launch classifier denial: HELD, not
retried, not rerouted through another provider, mode, or identity. No launch. No live
binary swap. No supervisor installed with this release. No authority granted to the
standby Principal. The existing 31 consoles and the original Master (`93826`) untouched --
not rotated, not relaunched, not disturbed. No permission-mode change, no consent
automation. `24803` and the retired `dryrun-principal` row untouched throughout.

## Location and commit record

No code, role-text, or allocation change this revision -- specification and one blocked
attempt only, reported as such. Local commit, nothing pushed, per RULING-437.
