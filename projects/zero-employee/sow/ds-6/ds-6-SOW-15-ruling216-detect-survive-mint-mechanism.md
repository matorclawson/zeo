---
sow: ds-6
n: 15
rev: a
schema_rev: 17
project: governance-layer
seat: TOOLSMITH
status: SHIPPED
lifecycle: DECISION-RECORD
created: 2026-08-07
updated: 2026-08-07
supersedes: 14
issue_first: true
requested_by: ruling/RULING-216-detect-and-survive-the-collision.md
done_when: "the RULING-216 s3 round trip is demonstrated, not asserted, through the real CLI: --mint ruling reads a live next-free integer; a same-integer collision staged on disk is caught by --commit-check-corpus and NOT by the per-file --commit-check loop (files_fm has one entry there, by construction); the loser is renumbered with an appended minted_as field (a legal RULING-004 append, never a rewrite); --ruling-index regenerates ruling-index.md and the OLD integer resolves to BOTH the owner and a dated tombstone. All four steps proven end to end in test_ruling216_survive_mint.py::test_full_demonstrated_round_trip_mint_collide_survive_citation_resolves against a disposable fixture, plus behaviorally against the real org corpus (mint, commit-check-corpus, ruling-index all run live and their output read, not assumed)"
restaufwand: "RULING-200 s4 Check A (a bare, unscoped ruling citation with multiple landed occupants should WARN, naming both candidates) is commissioned but NOT built this pass - it is adjacent to Check B (built here) but was not named by RULING-216 itself, and scoping it correctly needs the same care Check B's below-band scoping needed (an unscoped version would likely flood on the ~80 grandfathered sub-200 org rulings the same way the first DETECT cut flooded on RULING-200 s2 reuse). Recorded for whoever picks up RULING-200 s4's remaining half, not built unilaterally under this charter. Everything RULING-216 s3 items 1-3 actually name is SHIPPED"
sow_repo: org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: sow-lint
work_worktree: /Users/rodbot/code/sovereignagents/sow-lint
branch: main
last_host: matormini-01
last_head_sow_repo: 7e07e1c
last_head_work_repo: dc8375d
ledger:
  - claim: check-ruling-corpus-reachable-and-key-shape-fixed
    state: SHIPPED
    commit: "sow-lint@d9341d2"
    check: "uv run pytest -q tests/test_ruling216_detect.py -> 4 passed, including test_a_full_corpus_run_catches_a_real_collision_end_to_end which is the EXACT regression the coordinator named: before both fixes (unreachable from any real invocation, then reachable-but-silently-dropped via a bare-filename vs full-path key mismatch) this scenario printed '2 passed - 0 failed'. It now prints the collision and fails."
  - claim: collision-detection-scoped-to-org-scope-only-zero-false-positives
    state: SHIPPED
    commit: "sow-lint@d9341d2"
    check: "uv run sow-lint --commit-check-corpus /Users/rodbot/code/sovereignagents/org -> 'COMMIT-CHECK-CORPUS: 0 ruling-number collisions across 137 ruling file(s)', proving the fix against the REAL corpus after grounding the scope decision in RULING-035/047/200 (an earlier unscoped cut had flooded 28 false positives here, all of them RULING-200 s2 legal per-scope reuse). uv run pytest -q tests/test_v2_genre_ruling.py -> 8 passed including test_same_nnn_across_project_scopes_is_LEGAL_not_a_collision, the exact 93/95/96/97-shaped paradigm case RULING-200 s2 names as its own worked example"
  - claim: ruling200-s4-check-b-below-org-band-error-at-commit-only
    state: SHIPPED
    commit: "sow-lint@d9341d2"
    check: "synthetic RULING-050 (scope: org): silent under an ordinary corpus lint run, ERRORs with [ruling-below-org-band] under --commit-check. Deliberately scoped to commit_mode only and never a WARN in ordinary runs — ~80 historical org-scope rulings numbered 1-199 are permanently grandfathered per RULING-200 s1, so a WARN on all of them would be pure noise, unlike every other WARN convention in this codebase. Full suite: uv run pytest -q -> 353 passed"
  - claim: survive-build-ruling-index-render-ruling-index-and-cli-verb
    state: SHIPPED
    commit: "sow-lint@d9341d2"
    check: "uv run pytest -q tests/test_ruling216_survive_mint.py -> 11 passed, including test_build_ruling_index_tombstone_from_minted_as and test_render_ruling_index_has_fence_and_tombstone_note. Behaviorally against the real corpus: uv run sow-lint --ruling-index /Users/rodbot/code/sovereignagents/org -> 'ruling-index written: .../ruling-index.md  119 integer(s) tracked · 14 with multiple occupants · 0 tombstone(s)' — an HONEST zero (no real renumber has ever landed), not a hidden gap. The generated file is committed at org@653b9b2 (ds-6-SOW-16, the org-side artifact)."
  - claim: mint-cli-verb-ruling-and-sow-with-mandatory-race-note
    state: SHIPPED
    commit: "sow-lint@d9341d2"
    check: "uv run pytest -q -> covers test_mint_race_note_prints_every_invocation_never_suppressed and 5 sibling --mint tests, all passing. Behaviorally against the real corpus: 'sow-lint --mint ruling org/' read 217 as the next free integer at the moment I read it — and RULING-217 landed for real, from a DIFFERENT concurrent seat, before this SOW was filed (see org log 7e07e1c). The race the ruling warned about was not hypothetical during this very session; the mandatory caveat is why that number was never treated as reserved."
  - claim: full-round-trip-mint-collide-survive-citation-resolves-demonstrated
    state: SHIPPED
    commit: "sow-lint@d9341d2"
    check: "uv run pytest -q tests/test_ruling216_survive_mint.py::test_full_demonstrated_round_trip_mint_collide_survive_citation_resolves -> 1 passed. Run against a disposable fixture, deliberately NOT against a real landed ruling: RULING-215 was read and carries no minted_as / no record of an actual renumber, and fabricating one onto a cosigned landed document to manufacture a tidy demo would be exactly the kind of invented history this org's doctrine forbids. A reproducible, CI-checked round trip is stronger evidence than a one-off manual demo on real data would have been."
  - claim: precommit-corpus-pass-wired-and-proven-both-directions
    state: SHIPPED
    commit: "org@653b9b2"
    check: "tools/hooks/pre-commit's real, unmodified script run end to end in a scratch git repo against the branch's own dev build (via uv run --project, cwd preserved so relative staged paths resolve correctly): staging two colliding scope:org RULING-777 files -> hook exits 1, prints the collision, blocks; removing the collision -> hook exits 0, clean. Both directions run through the ACTUAL hook file that will execute at commit time, not a stand-in."
---

# ds-6-SOW-15 — RULING-216: DETECT reaches the corpus, SURVIVE ships a tombstone index, MINT prints its own limit

## 0 — THE CENTRAL FINDING, VERIFIED BEFORE BUILDING ON IT

The coordinator's charter said: *`check_ruling_corpus` (core.py:1370) already exists and already
fires correctly... it did not fire in real life because `tools/hooks/pre-commit:35` runs
`--commit-check "$f"` ONE FILE AT A TIME... Do not build a new detector.*

Verified directly, not trusted: `check_ruling_corpus` existed, was unit-tested, and had **zero call
sites** anywhere in `cli.py` — grepped, confirmed absent. Wiring it into the corpus-level merge
pass (alongside the existing `check_corpus` call) surfaced a **second**, independent bug: its
return dict was keyed by `pathlib.Path(path).name` (a bare filename) while `per_file` — the merge
target, and every sibling check's own contract — is keyed by the **full path**. The naive wire-in
silently dropped every finding into a disconnected key nothing ever reads. A synthetic two-file
collision fixture still printed `2 passed · 0 failed` even after the "fix." Both bugs are now
closed: reachability (a new `--commit-check-corpus` verb calls it) and the key-shape mismatch
(the function now keys its own output by full path, matching `check_corpus`).

**This is the fourth mechanism-exists-nothing-runs-it finding in this program** (per the
coordinator's own count) — and building RULING-200 s4's Check B (below) surfaced a **fifth**: that
ruling's own s4 commissioned two checks against the ruling namespace and neither had ever been
built. One (below-band) is shipped here; the other (bare-citation ambiguity) is named as
restaufwand, not built unilaterally under a charter that never asked for it.

## 1 — DETECT: scoped to ORG, not to "same NNN"

RULING-216's own framing ("same NNN = collision") is a **simplification** its own worked example
overshoots. Wiring the naive unscoped version and running it against the real org corpus produced
**28 false positives** — every one of them RULING-200 s2's already-ratified legal per-project
reuse, including the exact `93/95/96/97` quartet RULING-200 names as *its own paradigm case* for
why per-project counters are legal. Grounded the fix by reading RULING-035, RULING-047, and
RULING-200 in full (not just RULING-216): a collision is only real when **both** files declare
`scope: org`, because org-scope is the one namespace RULING-200 s1/s2 actually flattened to one
counter. Re-verified against the real corpus after the fix: `0 collisions across 137 ruling files`,
and the synthetic same-scope collision still fires.

**The bound, stated in the code and here**: `--commit-check-corpus` catches a same-tree collision
at the **first commit after both colliding files exist on disk together** — typically minutes
after a two-seat race, not weeks. It does **not** catch the race at either individual seat's own
commit; the peer's file isn't on disk yet at that moment, and no per-commit gate on either side of
a two-seat race can see the other seat's uncommitted work. §7's open call — corpus-aware
`--commit-check` in general, or one corpus-level pass beside it — is answered as the latter: a
**separate** `--commit-check-corpus` verb, run once per commit by the hook (not once per staged
file), because folding a corpus-wide scan into the per-file gate would be O(files-staged ×
corpus-size) for zero benefit — the per-file gate's own contract (ruling-genre / requested_by
shape) is unrelated to a cross-file collision.

## 2 — SURVIVE: `minted_as:` + a tombstone index

`build_ruling_index`/`render_ruling_index` (core.py) and `--ruling-index` (cli.py) regenerate
`ruling-index.md` **whole** at the corpus root — the same pattern `stream-index.md` already
established. Every ruling integer maps to its current owner; any file carrying `minted_as:
<old-integer>` (a plain-string field, a legal RULING-004 append, never a rewrite of a landed
ruling's identity) adds a **tombstone** row under that old integer, dated and named. A stale
citation to a renumbered integer now resolves to *something real* — the current owner AND the
renumbered file — never to silence and never to a confident wrong document.

**Why the demonstration is synthetic, not real**: I checked whether RULING-215 (the historical
214→215 case the coordinator's own worked example echoes) actually carries a renumber history.
It does not — `RULING-215-the-new-baseline-and-what-cap-is-not.md`'s frontmatter has no
`minted_as:` field, and its own body gives no indication it was ever minted as 214. Inventing one
to manufacture a tidy demo on a real, cosigned, landed ruling would be fabricated history — exactly
what this org's doctrine forbids. Instead, `test_full_demonstrated_round_trip_...` performs the
full mint→collide→renumber→resolve cycle against a disposable fixture, through the real CLI, and
is re-run on every future `pytest` invocation — stronger, reproducible evidence a one-off manual
demonstration on real data would not have been.

## 3 — MINT: cannot prevent the race, so it names it every time

`next_ruling_id` / `--mint ruling|sow <stream>` reads the next free integer live off disk. It
floors org-scope minting at 200 (RULING-200 s1) and gives project-scope minting its own
independent counter with no floor (RULING-200 s2). It **cannot** prevent the race that motivated
RULING-216 — so the limitation prints on **every single invocation**, never suppressed, never
just in `--help`: *"this is the next free {kind} id AS OF THIS DISK READ... NOT reserved or
locked. A peer minting concurrently can claim the same integer."* This is deliberate: a bare
integer with no caveat is the sixth instance of the convenient-signal-standing-in-for-a-true-one
defect this codebase has already named five times.

**An unplanned, perfect live proof**: `--mint ruling` against the real org corpus read `217` as
the next free integer mid-session. By the time this SOW was filed, `org@7e07e1c` shows **RULING-217
had already landed for real, from a different concurrent seat** (archive-arch, withdrawing
RULING-203's abstention floor) — landed in exactly the interval between my read and this filing.
The race the ruling warned about was not hypothetical during this very session.

## 4 — §5: the deeper root cause behind the one-word deletions

RULING-216 §5 diagnosed `cc-session-start.sh` passing a literal `.` to `--triage`/`--progress`/
`--restaufwand` as the whole bug. Verified directly from `/tmp` before trusting that diagnosis: the
**zero-argument** form of `--restaufwand`/`--progress` **already** failed open, identically to the
dotted form — because `cli.py` itself hardcoded a `"."` fallback for five verbs (`--restaufwand`,
`--kosten`, `--soll-ist`, `--progress`, `--locate`), independent of what any caller passed. Removing
a hook's own `.` argument alone would have fixed **nothing**. Fixed the actual fallback in `cli.py`
(all five sites, `"."` → `None`, matching the one sibling verb — `--triage` — that was already
correct), *and* made the three one-word deletions RULING-216 named (ds-6-SOW-16, org-side).
`test_ruling216_root_discovery.py` pins both the old bug and the fix, run from a real nested-subdir
fixture matching the exact failure shape RULING-216 measured.

## 5 — what shipped, where

- `sow-lint@d9341d2` (branch `ds-6/ruling-216-detect-survive-mint`, unmerged — **ONE-MASTER-PER-TRUNK
  holds until the operator merges it**): `core.py` gains `check_ruling` `commit_mode` param +
  below-band Check B, the fixed `check_ruling_corpus`, `ruling_homes`, `build_ruling_index`,
  `render_ruling_index`, `next_ruling_id`, `_MINT_RACE_NOTE`. `cli.py` gains `--commit-check-corpus`,
  `--ruling-index`, `--mint ruling|sow`, and the five-site root-discovery fallback fix. 353 tests
  pass (up from 342), `make verify` green.
- `org@653b9b2` (ds-6-SOW-16, filed alongside this one): the two hook edits and the first generated
  `ruling-index.md`.
- **These hook edits are inert on this machine right now** — the installed `sow-lint` binary
  predates this branch (`sow-lint --help` shows none of the new flags). They activate once the
  branch is merged and reinstalled; noted so a reader doesn't mistake "landed" for "live."

## 6 — explicitly not done here

- RULING-200 s4 Check A (bare-citation ambiguity WARN) — restaufwand, see frontmatter.
- The stale `$HOME/.local/share/uv/tools/sow-lint/bin/sow-lint` fallback candidate in both hook
  scripts (same pinned-name defect class fixed elsewhere in this codebase today, per the org log) —
  noted, not fixed: outside RULING-216's charter, circle-of-control applies, low risk (dead code
  today since earlier PATH candidates already resolve).
- `run-eval-composition.py:21`'s wrong-target citation and the classifier/model question — both
  explicitly named as archive-arch's lane, untouched.
