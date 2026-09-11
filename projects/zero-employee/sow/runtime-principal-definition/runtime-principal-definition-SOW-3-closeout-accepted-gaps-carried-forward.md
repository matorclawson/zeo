---
sow: runtime-principal-definition
n: 3
schema_rev: 17
project: zero-employee
genre: sow
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 0
binds: [operator-runtime-restoration]
supersedes: runtime-principal-definition-SOW-2-fence-count-was-not-parsing-yaml-fix-and-correction.md
requested_by: "Master zeoruntime-master-g5, relaying Principal's acceptance msg_2e8353c3-5483-4921-928f-4aaf203085df: the bounded Claude Principal definition-and-preparation unit is accepted, file a CLOSEOUT and stand down"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: same-as-sow_repo
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 7277ca533c73ef50dba241037da6bc7d47869ad7
last_head_work_repo: 7277ca533c73ef50dba241037da6bc7d47869ad7
issue_first: true
ledger:
  - claim: principal-definition-and-seating-note-accepted-by-principal
    state: SHIPPED
    commit: b17349f79e01854eed2a2f34590ef84f4fcb26fe
    check: "Principal's acceptance msg_2e8353c3-5483-4921-928f-4aaf203085df names role commit b17349f79e01854eed2a2f34590ef84f4fcb26fe and role sha256 293cbd81e18bbe55adb01d1fc1ed8285120346ae36f9d2ff2ec25e2cc4e6b2ba, parsed with PyYAML 6.0.3, independently on Principal's side (not taken from this stream's report). Independently re-verified here: git show b17349f79e01854eed2a2f34590ef84f4fcb26fe:.claude/agents/zeo-principal.md | shasum -a 256 -> 293cbd81e18bbe55adb01d1fc1ed8285120346ae36f9d2ff2ec25e2cc4e6b2ba, exact match. origin confirmed at 7277ca533c73ef50dba241037da6bc7d47869ad7."
    gate: "Principal acceptance (msg_2e8353c3-5483-4921-928f-4aaf203085df), not make verify — this stream's deliverable is a documentation artifact, its own gate was the real YAML parse in SOW-2"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** CLOSEOUT

# runtime-principal-definition SOW-3 — CLOSEOUT: accepted, gaps carried forward, standing down

## 0 — Stream identity handshake

**Stream:** `runtime-principal-definition` · **SOW:** this file, `n: 3`,
`supersedes: SOW-2` · **DoD:** the chain's last word at this committed pause
carries a RESTING status (`CLOSEOUT`, per CLAUDE.md §5 TERMINAL-STATE RULE),
citing the relieving acceptance by message id and by role commit, and stating
plainly what the acceptance does and does not cover.

## 1 — The acceptance, cited exactly

Principal's decision `msg_2e8353c3-5483-4921-928f-4aaf203085df`: the bounded
Claude Principal **definition and preparation** unit is accepted at role
commit `b17349f79e01854eed2a2f34590ef84f4fcb26fe`, role sha256
`293cbd81e18bbe55adb01d1fc1ed8285120346ae36f9d2ff2ec25e2cc4e6b2ba`. Parsed
with PyYAML 6.0.3; required fields and all three import targets independently
checked by Principal, not taken from this stream's own report, and the
origin blob was independently parsed as well. The Rev2 seating note is
accepted alongside it. `zeo doctor` passes on SOW-2, origin confirmed at
`7277ca533`, and the prior failed-parser result is preserved rather than
overwritten (SOW-1's fence-count claim stands, unedited, as the record of the
mistake; SOW-2 is where the correction lives — append-don't-revert).

This stream independently re-verified the cited hash rather than taking it on
say-so: `git show b17349f79e01854eed2a2f34590ef84f4fcb26fe:.claude/agents/zeo-principal.md
| shasum -a 256` returns `293cbd81e18bbe55adb01d1fc1ed8285120346ae36f9d2ff2ec25e2cc4e6b2ba`
— an exact match against Principal's cited value, computed independently, not
copied from the acceptance message.

## 2 — What this acceptance does NOT cover (stated here, per Principal's own instruction)

Accepted: the definition and the seating note **as preparation for an
explicit handover**. **Not** covered by this acceptance:

- Seating or launching a Claude Principal.
- Any transfer of authority to any running process.
- Any alteration of permissions, grant profiles, or console allocation.
- Implementation of managed Principal provisioning or discovery in the Go
  native runtime.
- Proof of an unattended message bridge for a Principal binding.
- Release of anything else on this branch.

**Source-definition availability and actual runtime occupancy are distinct
facts.** A parseable, house-form, accepted definition file is a necessary
precondition for a Principal binding to exist; it is not evidence that one
does, has been provisioned, or is discoverable. Principal has kept
corrected-role-parsing and future-role-behavior as deliberately separate
acceptance claims, and this closeout states the same distinction rather than
letting "accepted" imply more than it does.

## 3 — The four runtime gaps, carried forward as the next unit's inheritance

These are not this stream's unfinished business — naming them was the
deliverable, and this stream does not pick them up. Carried forward exactly
as found, with gap 2 kept narrow per Master's explicit instruction, since it
is the only one that names a real, testable next step:

1. **The old Python relay's `SeatKind` has no `"principal"` value**
   (`zero_employee/schemas/relay.py:10`, `relay.py:44-48`) — with the
   standing caveat that this must NOT be read as authority over the running
   managed instances it predates; it only means that one registry cannot
   hold or discover a Principal.
2. **The substantive one.** The Go coordinator already declares `"principal"`
   canonical at `internal/organization/organization.go:23`, with admission
   and supervision tests naming a Principal endpoint
   (`internal/lifecycle/admission_effect.go:133`, `admission_test.go`,
   `supervision_test.go`) — but **end-to-end provisioning and discoverability
   remain unverified.** Stated exactly this narrowly, per Master's
   instruction, so a successor does not have to re-derive it from the other
   three: the open question is whether that running surface currently
   provisions a Principal binding end-to-end and makes it discoverable the
   way it already does for Master, answerable only by a direct check against
   the live running instance.
3. **No console or grant-profile allocation found for Principal**, analogous
   to Master/Sparring's permission-mode posture.
4. **`BOOT-PRINCIPAL.md`'s step-1 glob possibly undercounting** its live
   handover directory (a later-dated `PRINCIPAL-SEAT-HANDOVER-*.md` and
   three still-later dated subdirectories exist alongside the
   `PRINCIPAL-SEAT-MEMORY-*.md` family the glob names) — not fixed, since
   that file is a read-only source for this stream; flagged for its owner.

## 4 — Standing down

No launch, no seating, no authority transfer, no gap-closing work was
performed in this chain, and none will be from this stream going forward.
`roles/BOOT-PRINCIPAL.md` and `roles/PRINCIPAL-SEATING-KIT.md` were read, not
edited, at every point in this chain. Channel audit: all decisions this
session are filed in the SOW chain (SOW-1 through this CLOSEOUT); no
decision exists only in chat or transcript. This is the chain's terminal
SOW at this committed pause and carries a RESTING status (`CLOSEOUT`), not a
WORKING one, per CLAUDE.md §5.

## 5 — Done_when

This SOW passes `sow-lint`, is committed by explicit pathspec with
`git diff --cached --name-only` showing only this stream's own file, and is
pushed to `origin/master/zeoruntime-repo1` — all true as of the commit this
file's own ledger cites.
