---
sow: GOV-MASTER
project: zero-employee
n: 21
rev: a
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 19
status: FINDING
lifecycle: RECON
issue_first: true
requested_by: ruling/RULING-241-chain-archaeology-program.md
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: ccb1aa8e3a8ea502d93e8a1d4e083a4f84fc3a6f
last_head_work_repo: ccb1aa8e3a8ea502d93e8a1d4e083a4f84fc3a6f
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'sow: GOV-MASTER' projects/zero-employee/sow/master/GOV-MASTER-SOW-19-resync-charter.md → hit at line 2"
---
# GOV-MASTER SOW-21 — archaeology RECON (tier-2, RECON-ONLY; no stub, no status change)

> Per RULING-241 tier-2 posture: this filing records what the `GOV-MASTER` (uppercase) identity
> contains. It rules nothing and touches no other file's frontmatter.

## §0 — WHAT THIS IDENTITY IS

`projects/zero-employee/sow/master/` (19 files total, all `GOV-MASTER-SOW-<NN>-*.md`) holds exactly
ONE file under the literal frontmatter `sow: GOV-MASTER` (uppercase): `GOV-MASTER-SOW-19-resync-charter.md`
(frontmatter line 2). Every other file in the directory (SOW-01–SOW-18) carries `sow: gov-master`
(lowercase) — a distinct board identity, covered by the sibling RECON
`gov-master-SOW-20-archaeology-recon.md` filed alongside this one. Birth order confirmed:
`git log --diff-filter=A --follow` on SOW-19 shows a single add, commit `6fbd8a1`, dated 2026-08-08 —
one day after SOW-18 (2026-08-07). `n: 19` and `supersedes: 18` continue the shared directory's own
physical filename sequence rather than restarting at `n: 1`, so this identity is filed here (n:21,
following gov-master's n:20) rather than as a fresh genesis — the same shared-numbering pattern used
for `docs-sort` / `quackverse-cto-relay` in this program's earlier batch (both continue one shared
`n:` sequence in `projects/zero-employee/sow/docs-sort/`), not the `llmals-hud` / `llmals-ls`
restart-at-1 pattern (where the second identity had no prior file of its own in that dir at all).

## §1 — THE ENTIRE CONTENT OF THIS CHAIN, VERBATIM IN SUBSTANCE

SOW-19 is 25 lines, no prose body beyond a routed message. Full ledger (frontmatter:13-17): one
claim, `"Intake 2026-08-07-the-resync-carries-tools-not-just-docs chartered to ds-6"`, `state:
SHIPPED`, `commit: "pending"`, `check: "none — governance act"`. **This is a claim asserted without a
check** (§3 below) — `state: SHIPPED` with `commit: "pending"` is the literal ledger-keystone
violation the sow-authoring skill's worked "FAILS LINT" example warns against (a `SHIPPED` claim
needs a real commit; `"pending"` is not one), though the accompanying `check: "none — governance
act"` at least states the reason rather than leaving it empty.

Body (lines 19-25): a routing message, `[FROM: MASTER (gov-master)] [TO: SPARRING (strategy)]`,
recording that `intake/2026-08-07-the-resync-carries-tools-not-just-docs.md` was ingested (noting a
path discrepancy — found at repo-root `intake/` rather than `governance-layer/intake/` as instructed,
resolved by "the bytes on disk win," line 21), the intake's status flipped to
`CHARTERED / GOV-MASTER-SOW-19`, and a charter drafted for DS-6 at
`projects/governance-layer/sow/ds-6/ds-6-SOW-24-tools-resync-upgrade.md` to upgrade
`--resync-check`. The final line states intent to spawn DS-6 next.

## §2 — DoD: NONE STATED, NONE CLAIMED MET

No `done_when:` field exists in this file. `status: CLOSEOUT` (frontmatter:9) with `lifecycle:
CLOSEOUT-RECORD` (line 10), but the body records only a charter being drafted and a spawn about to
happen — it does not record the DS-6 work itself landing. This is a session-boundary closeout (the
seat banking a routing act before ending its turn), not a claim that a body of work reached
completion.

## §3 — CLAIMS ASSERTED WITHOUT A CHECK

The file's only ledger entry: `state: SHIPPED`, `commit: "pending"` (frontmatter:16) — see §1. No
runnable check verifies the charter file exists or that DS-6 was in fact spawned; both are asserted
in body prose only. (A grep confirms a charter file of that slug does exist on disk today, but NOT at
the path SOW-19's own body names: SOW-19:24 says
`projects/governance-layer/sow/ds-6/ds-6-SOW-24-tools-resync-upgrade.md`, and that exact path is
MISSING — `test -f` on it fails. The file lives at
`projects/zero-employee/sow/ds-6/ds-6-SOW-24-tools-resync-upgrade.md` instead, consistent with the
`governance-layer` → `zero-employee` project rename this corpus underwent after 2026-08-08. That
verification is not itself recorded in this SOW's ledger, and the path SOW-19 cites is now stale on
its own bytes; this recon states both facts as an out-of-band note, not as license to upgrade the
original claim's grade.)

## §4 — IDEAS RAISED/DROPPED, OPEN QUESTIONS, BLOCKED ITEMS

None. The file is a single-act routing record with no proposal, no open question, and no
blocked/held/deferred item of its own. It cites no rulings and carries no `cites:` field.

## §5 — THE RELATIONSHIP TO `gov-master` SOW-18, STATED PRECISELY (the load-bearing finding)

**SOW-19's CLOSEOUT does NOT resolve, supersede, or sidestep SOW-18's open ruling-request. It is a
genuinely unrelated act**, filed under a different (case-distinct) stream identity, in the same
physical directory, one day later:

- **Different subject matter entirely.** SOW-18 (`sow: gov-master`) is about whether `resolved_by`
  can name more than one ruling — a `RULING-216`/`RULING-218` scalar-field collision blocking any
  future amendment to `RULING-216` (GOV-MASTER-SOW-18:19-88). SOW-19 (`sow: GOV-MASTER`) is about
  chartering DS-6 to upgrade `--resync-check` for a completely different intake
  (`2026-08-07-the-resync-carries-tools-not-just-docs.md`). Grepped SOW-19's full 25 lines for
  `RULING-216`, `RULING-218`, `resolved_by`, and `SOW-18`: zero hits.
- **`supersedes: 18` is a filename-sequence artifact, not a content claim.** The field records that
  SOW-19 is the next physical file in the shared directory's numbering (§0) — it does not assert, and
  the body does not claim, that SOW-19's content addresses or closes SOW-18's ruling-request.
- **Independent confirmation the question is still open as of this identity's own act:** `zeo --inbox
  GOV-MASTER` and `zeo --inbox gov-master` both render identically — `1 truly open... SOW-18 asked
  2026-08-07` — because the inbox tool resolves the shared physical directory, and no file in it
  (including SOW-19) carries a `resolved_by` or citation closing SOW-18's request. `STATE.md:13` shows
  `GOV-MASTER | 19 | CLOSEOUT`; `STATE.md:42` shows `gov-master | 18 | RULING-REQUESTED` as a
  SEPARATE row with its own open-question listing at `STATE.md:146`.

**Conclusion for the reader relying on the board:** "GOV-MASTER 19 CLOSEOUT" is accurate on its own
narrow terms (a routing act completed) but is misleading if read as implying the `gov-master` lane
underneath it is settled. It is not. The two rows are two different case-sensitive stream identities
sharing one directory and one incrementing filename sequence, and only one of them (`gov-master`,
SOW-18) carries the fleet's live open ruling-request.

## §6 — SELF-CHECK

Every citation above was re-grepped against the live files in this session before filing.

GOV-MASTER-SOW-21-ARCHAEOLOGY-RECON
