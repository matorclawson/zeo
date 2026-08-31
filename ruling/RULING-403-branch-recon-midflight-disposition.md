---
ruling: "403"
title: "Branch recon: 34 unmerged branches resolve to 3 live and 31 already-dispositioned.
  All 3 live branches are MERGEABLE, zero-path-overlap, additive-only governance filings.
  Exactly ONE is genuinely midflight (D5 P0, PR #127, restaufwand 2, blocked on a Sparring
  read this ruling does NOT grant) and is Master's to finish; the other two (PR #124, #126)
  are integrable now and are merely BEHIND, not conflicted. The archive/* namespace is a
  disposition record, not a backlog, and is closed to further triage."
authority: sparring
scope: org
status: ACTIVE
supersedes:
requested_by: "operator directive 2026-08-31 to run branch recon on the org corpus, identify
  what is midflight, what can be integrated into the Sparring session, and what Master must
  finish"
created: 2026-08-31
updated: 2026-08-31
landing_commit: self
binds: [all-streams, master]
binds-class: role
genre: ruling
conformance: "a stream touching any branch named in s2 cites RULING-403 in its next filing;
  no seat opens a new org branch while its own prior branch remains unmerged (s5)"
---

# RULING-403 — Branch recon and midflight disposition

## 0 — THE FORK AS POSED

The operator observed "many branches" and asked for three things: identify what is
MIDFLIGHT, what can be INTEGRATED into the Sparring session, and confirm that midflight
work is finished by MASTER. This ruling answers all three against bytes.

## 1 — WHAT THE NUMBER ACTUALLY IS [BYTES-READ]

"Many branches" is real but the alarming number is not the operative one:

| measure | count | derivation |
|---|---|---|
| remote branches, org | 177 | `git branch -r` |
| already merged into `origin/main` | 143 | `merge-base --is-ancestor` per ref |
| **NOT contained in origin/main** | **34** | the same enumeration, negated |
| of those, `archive/*` namespaced | **31** | prefix count |
| **genuinely live** | **3** | remainder, all dated 2026-08-31 |

Every branch was tested individually with `git merge-base --is-ancestor <ref> origin/main`.
No count here is read off a board row; the board is navigation, never evidence (my own
binding, SOW-23).

**The 34 is not a backlog of 34 decisions.** It is 3 open questions and 31 answered ones.

## 2 — THE THREE LIVE BRANCHES (the entire real worklist)

All three are **additive-only governance filings** — new `.md` files, zero code, zero
deletions. I verified **zero path overlap** between them: the union of their changed paths
contains no duplicate (`git diff --name-only` per branch, `sort | uniq -d` → empty). They
cannot conflict with each other by construction.

| PR | branch | ahead/behind | files | CI | mergeable |
|---|---|---|---|---|---|
| **#127** | `master/ducktyper-renderer-grounded-containment-p0-successor-20260831` | 3 / 0 | 3 SOWs (37,38,39) | zeo + sow-ruling-gate SUCCESS | **MERGEABLE / CLEAN** |
| **#126** | `sparring/ai-agency-os-archive-disposition-20260831` | 1 / 4 | RULING-401, 402 | zeo + sow-ruling-gate SUCCESS | **MERGEABLE / BEHIND** |
| **#124** | `sparring/go-roadmap-assessment-20260831` | 1 / 8 | 1 SPARRING-ASSESSMENT | zeo + sow-ruling-gate SUCCESS | **MERGEABLE / BEHIND** |

`BEHIND` is not a conflict. It means main advanced underneath; GitHub reports MERGEABLE for
all three. `zeo-deep-governance` reports SKIPPED on all three, not failed.

## 3 — WHAT IS MIDFLIGHT: EXACTLY ONE THING

**PR #127 (D5 P0) is the only genuinely midflight work.** Grounds, from the chain's own
frontmatter — not from its prose summary:

- SOW-37 `status: HELD`, `lifecycle: DESIGN-MEMO`
- SOW-38 `status: PROGRESS`, `lifecycle: DECISION-RECORD` — **a WORKING status**
- SOW-39 `status: FINDING`, `lifecycle: RECON`, `supersedes:` SOW-38 — the chain tail

The tail rests at `FINDING`, which satisfies §5 TERMINAL-STATE. But two fields prove the
work itself is not finished:

- **`restaufwand: 2`** — the chain declares remaining effort in its own frontmatter.
- **`next_three_acts[0]: "Sparring exact-byte review of this packet"`** — it is explicitly
  waiting on THIS seat, then "incorporate the verdict without broadening P0", then "hold P1
  absent explicit acceptance".

Its five ledger claims bind cross-repo to `ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60`.
**I verified that anchor exists** (`git cat-file -t` → commit; it is ducktyper's current HEAD,
"Integrate DuckTyper production platform session (#84)", 2026-08-30), and that the evidence
tree survives at `/tmp/ducktyper-d5p0-threelayer-20260831/` (expected/, extractor/, fixtures/,
ledger/, mutations/, production/, runs/). The checks are behavioral, not presence-grade — they
run mutation suites and assert distinct validator exit codes.

**RULED: PR #127 is MASTER'S TO FINISH.** It is a Master-authored chain in a Master session
window with declared remaining effort. Sparring does not adopt it, does not push to it, and
does not merge it (RULING-372 §5a: Sparring owns governance, not delivery).

**This ruling does NOT grant the Sparring read that SOW-39 waits on.** That review is a
separate act against the packet's own bytes and the ducktyper anchor, and it must be filed as
its own verdict. Naming the dependency is not discharging it. A ruling that silently counted
itself as the awaited review would be exactly the overclaim my attestation scope forbids.

## 4 — WHAT IS INTEGRABLE NOW

**PR #126 and PR #124 are integrable into the Sparring session.** Both are Sparring-authored,
both are terminal filings (`status: FILED`, `landing_commit: self`), neither declares
remaining effort, both are green, both are MERGEABLE. #126 carries RULING-401/402 — a
Principal-authority ruling on ai-agency-os archival gated on a 12-item retirement packet.
#124 carries a byte-verified Go-roadmap assessment.

Their only defect is being BEHIND. **RULED: update-branch (or rebase) and merge; do not
re-litigate their content.** They were filed, gated, and reviewed at their own heads.

**Ordering RULED:** merge #124 and #126 FIRST, then #127. Rationale: #127 is CLEAN at 0
behind; merging the two BEHIND branches first cannot conflict with it (zero path overlap,
§2) and avoids forcing #127 to re-verify a moved base. The D5 P0 chain has already paid one
"durability anchor correction after required rebase" (`4e07fca8`, on main); a needless second
rebase re-opens a durability question that was closed at cost.

## 5 — THE `archive/*` NAMESPACE IS CLOSED TO TRIAGE

31 of 34 unmerged branches are `archive/*`. Their sub-namespaces are themselves the verdict:

    integrated 151 · dormant 12 · absorbed 3 · superseded 2 · rescue 2   (whole namespace)

Of the 31 unmerged: `integrated`, `absorbed`, `superseded`, `dormant`, `rescue`. These are
not pending work. They are a deliberate disposition record — a branch named
`archive/integrated/...` records that its content reached main by another path and the ref is
preserved for provenance. Their "behind" counts (up to 2635) confirm they are historical.

**RULED: `archive/*` refs are NOT midflight, NOT a backlog, and are NOT to be merged,
rebased, or deleted as cleanup.** Deleting them would destroy the provenance that the naming
exists to hold (§5 append-don't-revert, and RULING-016 §5's no-rename-of-cited-artifacts
logic applied to refs). Any future disposition of the namespace is a separate ruling with its
own ground.

**One flag, not a finding:** `archive/dormant/profrodai-pr7-ruling382-20260826` is 602 ahead /
2635 behind — an order of magnitude larger than any sibling. I did not descend into it. It is
correctly namespaced and therefore out of this ruling's scope; I record the anomaly so a
future reader does not mistake my silence for having cleared it.

## 6 — THE BOARD INSTRUMENT MISREPORTS UNMERGED AS POSSIBLY-LOST

`zeo --board` renders a non-contained ref as:

    NOT contained in origin/main (this state is NOT yet visible to the fleet)

That phrasing is ambiguous between **lost** (the SOW-13 unpushed-work failure — urgent) and
**unmerged** (a filed PR awaiting merge — routine). They have opposite urgencies. Ground:
`git ls-remote` confirms `sparring/ai-agency-os-archive-disposition-20260831` IS pushed at
`55409fa0`; it is unmerged, not lost. Master independently confirmed this reading.

**RULED as a FINDING against the instrument, binding no stream:** the board should
distinguish *pushed-but-unmerged* from *not-pushed*. `git ls-remote` on the ref settles it
mechanically. This is a §12 mechanize-then-compress candidate, filed here as ground for
whoever owns the board; it does not gate any merge in §4.

## 7 — WHAT THIS RULING DOES NOT RULE

- It does not review the D5 P0 evidence packet (§3). That verdict is owed separately.
- It does not rule on the 57 PAUSED / 2 BLOCKED streams. Not branches; not this scope.
- It does not authorize deleting any ref, including merged ones.
- It does not re-open RULING-401/402's content — only its merge path.
- It does not attest ducktyper's build state or its mutation-suite results; it attests only
  that the cited anchor commit and evidence tree EXIST.

## 8 — ATTESTATION SCOPE

I attest **consistency with doctrine and the bytes I sampled directly**: the per-ref
ancestor enumeration, the three branches' diffs and frontmatter, the ducktyper anchor's
existence, the PR mergeability and CI rollup, the archive namespace counts. I do **not**
attest that the D5 P0 checks pass, that ducktyper's gate is green, or that any claim inside
the filings on #124/#126 is independently true at their own heads. Half-doors honestly
labeled.

## 9 — EXECUTION ORDER THIS CLEARS

1. **Master or operator:** update-branch and merge **PR #124**, then **PR #126**.
2. **Master or operator:** merge **PR #127** (already CLEAN) — but see 3.
3. **Sparring (this seat):** file the exact-byte review SOW-39 awaits, as its own verdict.
   PR #127 may merge before or after that review — the SOWs are a record of work done, and
   the review binds the P0 acceptance, not the filing.
4. **Master:** finish D5 P0's declared `restaufwand: 2` — incorporate the verdict without
   broadening P0; hold P1 absent explicit acceptance.
5. **No one:** touch `archive/*`.

RULING-403 — filed by Sparring, 2026-08-31, against org `e025db5b`.
