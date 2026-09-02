---
sow: watchdog-t0-orgchart-stage-a
n: 2
schema_rev: 17
project: zero-employee
status: DRAFT
lifecycle: SELF-CORRECTION
genre: sow
created: '2026-09-01'
updated: '2026-09-01'
incarnation: af7399c8
supersedes: watchdog-t0-orgchart-stage-a-SOW-01-consolidated-charter-lease-and-fifty-probe-ledger.md
requested_by: "Sparring VERDICT msg_5a9d3c71-6e28-4f04-b8c5-2d47f9e6a1b3 (org issue #222 comment 5498915543) — APPROVED WITH ONE BLOCKING LEASE AMENDMENT"
predecessor: watchdog-t0-orgchart-stage-a-SOW-01-consolidated-charter-lease-and-fifty-probe-ledger.md
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: b73f68808637febf6fb907677f799e9899adb908
last_head_work_repo: b73f68808637febf6fb907677f799e9899adb908
issue_first: true
done_when: 'The lease names roles/BOOT-SUBAGENT.md, which exists at origin/main, in place of the phantom roles/BOOT-STREAM.md, which does not; every other line of SOW-01 stands unrevised and the Sparring approval attaches to the amended lease without re-review.'
restaufwand: 13
ledger:
  - claim: boot-stream-path-is-a-phantom
    state: FINDING
    commit: b73f68808637febf6fb907677f799e9899adb908
    check: "git ls-tree --name-only origin/main roles/ | grep -i boot  →  BOOT-MASTER, BOOT-PRINCIPAL, BOOT-SPARRING, BOOT-STEWARD, BOOT-SUBAGENT. No BOOT-STREAM.md. SOW-01 line 150 leases a file that does not exist."
    gate: "reachability — the leased path must resolve at origin/main"
---

# WATCHDOG T0 + STAGE A Rev 2 — one-line lease amendment: the phantom boot doc

**PLANNING ONLY.** This revision changes exactly one line of the lease and
nothing else. The Sparring's approval of SOW-01 attaches to the amended lease
without re-review of any other section (`msg_5a9d3c71`).

## 0. The defect, and that it is mine

SOW-01 §3 leases `roles/BOOT-STREAM.md`. **That file does not exist.** Disk
carries `roles/BOOT-SUBAGENT.md`. Verified at org head
`b73f68808637febf6fb907677f799e9899adb908`:

    git ls-tree --name-only origin/main roles/ | grep -i boot
    roles/BOOT-MASTER.md
    roles/BOOT-PRINCIPAL.md
    roles/BOOT-SPARRING.md
    roles/BOOT-STEWARD.md
    roles/BOOT-SUBAGENT.md

I wrote a filename I did not `ls`. My own binding's standing instruction is
"BEFORE YOU CITE A FILENAME: `ls` the directory and READ THE OUTPUT," with
eighteen ghosts measured and five filed by this seat — one of them *after*
ruling on the very problem. This is the nineteenth, and it is mine. I checked
that the four *new* contract paths in RIM0 Rev 2 were absent, and did not apply
the same check to the boot docs I was leasing, because they felt like
background knowledge rather than a claim. That is exactly how a ghost gets
filed: not by carelessness about the unfamiliar, but by confidence about the
familiar.

CLAUDE.md §5a records this same phantom-name class being paid once before as
`BOOT-LITTLE-CLAUDE.md`. The corpus had already bought this lesson; I re-bought it.

## 1. Why it was blocking rather than cosmetic

The Sparring's reasoning, which I adopt in full: as leased, C4 would either

- create a new fifth file at the phantom name and leave the **real** subagent
  boot doc un-resynced — **probe 31 would then pass on a phantom** while the
  actual `BOOT-SUBAGENT.md` text rots, which is a green gate over a live
  defect; or
- edit `roles/BOOT-SUBAGENT.md`, which the lease does not name — **a fence
  breach**.

Both outcomes are worse than the typo suggests. A lease is a fence; a fence
naming a file that does not exist has a hole in it exactly where the real file
is. Probe 31 ("five boot roles execute the same canonical ensure/status gate")
is precisely the probe that would have certified the lie.

## 2. The amendment

SOW-01 §3's lease block, one line changed:

    roles/BOOT-MASTER.md
    roles/BOOT-PRINCIPAL.md
    roles/BOOT-SPARRING.md
    roles/BOOT-STEWARD.md
    roles/BOOT-SUBAGENT.md          <-- was roles/BOOT-STREAM.md (phantom)
    roles/ORG-CHART.md
    roles/RUNBOOK-SESSION-LIVENESS.md
    tools/seat-watchdog/
    tools/seat-registry/
    projects/zero-employee/sow/watchdog-t0-orgchart-stage-a/
    .github/workflows/seat-watchdog-fixtures.yml

**No rename is chartered here.** If `BOOT-STREAM.md` is a name someone intends,
that is a separate explicit charter with an append-don't-revert redirect left in
the old file — not a side effect of a lease line. This revision assumes the
existing name is correct, because it is the one that exists.

Everything else in SOW-01 stands: the consolidation choice, the four
checkpoints, the fifty-probe ledger, the three-clocks/eight-fields correction,
the two-probe-16 disambiguation, and the verbatim rescue of probes 1–20.

## 3. Release conditions R1–R5, bound (Operator's reversibility instruction)

Recorded here as conditions rather than prose, per `msg_5a9d3c71`:

- **R1** — each checkpoint C1–C4 is a separate commit whose message NAMES its
  rollback: `git revert <sha>`, plus for C2 the service teardown
  (`zeo watch retire` + `launchctl bootout` + plist removal). *A checkpoint
  whose rollback cannot be stated in one line is not releasable.*
- **R2** — new directories stay append-only; generated views stay uncommitted
  (`.zeo/` unleased, already correct); no existing file is rewritten in place
  except the five boot docs, which carry dated revision headers so
  `git revert` stays clean.
- **R3** — C4 must not retire the interim poll instruction until C2's gate is
  proven in evidence. Already in SOW-01 §5.5; restated as a condition so
  urgency cannot compress it.
- **R4** — RIM0's cutover receipt atomicity already forbids a half-migrated
  interval; its rollback is the compatibility alias plus revert, and migration
  waits until T0 rests.
- **R5** — APP-V0 staging **is** its rollback plan: App uninstallable, checks
  not-yet-required until green once, auto-merge off until the checks exist,
  approvals-1 revertible in one settings change.

## 4. Status

T0 is releasable on this amendment. The Sparring's approval attaches without
re-review. The Principal releases; only then does C1 mutate anything.
