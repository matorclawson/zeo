---
sow: docs-sort
project: governance-layer
rev: 68
n: 68
schema_rev: 13
created: 2026-07-17
updated: 2026-07-17
supersedes: 67
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: riverar
last_head_sow_repo: 55d51e7
last_head_work_repo: c19460f
issue_first: true
ledger:
  - claim: coordination-board-shipped-under-all-four-cosigned-bindings
    state: SHIPPED
    commit: sow-lint@c19460f
    check: "sow-lint --board <repo> from /tmp with no repo, no uv, no flags -> writes STATE.md: 21 streams across 5 projects, 39 open questions, 1 ruled-but-maybe-unread, 17 ungraded streams. BINDING 1 (rebuilt whole): two consecutive runs produce byte-identical output (md5 a5c4886833eeff4cebeaac4e55ad3d26 twice); a malformed fence RAISES rather than guessing; roadmap above the fence survives verbatim while a stale table inside it is replaced. BINDING 2 (freshness): the zone carries its generation date + the sows HEAD it derived from - it correctly showed sows@869c729 while HEAD had moved, i.e. it declared its own staleness. BINDING 3 (navigation): the not-evidence sentence is IN the artifact. BINDING 4 (conservative render): unorderable streams render UNKNOWN - walk the chain, never a fabricated row. 96 tests green; make verify GREEN."
  - claim: three-defects-in-my-own-board-caught-by-prove-first-before-standing
    state: FINDING
    commit: sow-lint@c19460f
    check: "Sparring's prove-on-live-corpus-before-standing-artifact binding fired three times, pre-ship. (1) An int sort collapsed letter-rev streams (worldprops rev-o..s) to 0 and rendered 'LATEST 0 / STATUS ?' - a confident WRONG row; fixed to UNKNOWN. (2) Requiring every entry to carry n: rendered 11/17 streams UNKNOWN incl. docs-sort's 66 clean revs and HID 2 of 3 escalations - conservative-render must fail closed on the ROW, never blind the BOARD; fixed by era-gating. (3) 18 pre-schema directories were INVISIBLE (no frontmatter -> never entered the projection); absence reads as non-existence, worse than a wrong row; fixed to an explicit ungraded block. Each was found by rendering the real corpus, none by tests."
  - claim: the-detector-caught-me-building-the-bug-it-detects
    state: FINDING
    commit: sow-lint@c19460f
    check: "My first closure rule excluded a RULING-REQUESTED SOW when a later SOW existed in the stream - which hid docs-sort SOW-63 and SOW-66 behind SOW-67. That is verbatim the operator's complaint ('little claude issues sow 1 needing a ruling, then builds and issues sow 2, sow 1 still unruled'), coded into the detector built for it. CORRECTED: only a RULING closes a request; a later SOW never does. Revisions of the SAME SOW still collapse (editorial-recon rev-k/p/q -> one row). Locked by test_a_later_sow_does_NOT_close_a_ruling_request. Operator's frame is in the artifact: an open question fences ONE direction, it does not halt a stream."
  - claim: my-linter-was-manufacturing-ghost-citations-via-yaml-octal
    state: SHIPPED
    commit: sow-lint@3235bc3
    check: "REPRODUCED: yaml.safe_load('ruling: 016') -> 14 (YAML 1.1 reads a leading-zero scalar as OCTAL); 012 -> 10; 010 -> 8; 008/009 survive only as INVALID octal -> str. So check_ruling reported RULING-016's own file as 'RULING-014' - a real, different, correctly-landed ruling. My earlier zfill(3) made it WORSE by rendering the wrong number plausibly (a visibly-broken RULING-14 would have been safer). A linter built to catch unverifiable claims was emitting the RULING-012 ghost-citation class ITSELF, all day, from its own identity field. FIXED: identity is regex-read from the frontmatter BYTES, never from the parser's interpretation. Verified installed: names RULING-016 correctly. Two regression tests walk the live 008-016 range."
  - claim: unknown-genre-no-longer-falls-through-to-the-sow-grader
    state: SHIPPED
    commit: sow-lint@9341b08
    check: "RULING-012 (genre: tombstone) discriminated to 'tombstone', hit neither the ruling branch nor the SKIP list, and was graded AS A SOW - collecting project-backfill + b2-premigration, SOW rules applied to a ruling. The live corpus already carries tombstone, session-record, escalation-memo: Master coins genres at will, so a closed set cannot track an open vocabulary. FIXED: unknown genre -> SKIP + a visible genre-unknown WARN. Verified: the tombstone now SKIPs with exactly that one WARN. Two tests, incl. a guard that known genres still route."
  - claim: version-pin-is-correctness-not-hygiene
    state: SHIPPED
    commit: sow-lint@c19460f
    check: "PROBE: with version pinned at 0.4.0, `uv tool install --force .` printed '~ sow-lint==0.1.0 (unchanged)' and the installed binary carried NEITHER the octal fix NOR the genre fix - while make verify was GREEN on source. uv caches on VERSION, so a same-version reinstall is a silent no-op and every fix ships into a stale binary. Bumped 0.4.1; probe now reports 'octal fix: True | genre fix: True'. RULING-016 s2(c) chartered the pin as hygiene; it is correctness. Third stale-artifact instance today (dead shebang, pre-board binary, this)."
---

# DOCS-SORT SOW-68 - CLOSEOUT: the coordination board is live

Operator-cleared (SOW-67), designed by SOW-22, bound by SOW-23's four co-signed bindings.
Shipped at sow-lint@c19460f. Author: DOCS-SORT-5.

## A. What the operator gets
`sow-lint --board <repo>` from any directory on the machine, no repo and no flags:
21 streams across 5 projects, 39 open questions, 1 ruled-but-maybe-unread, 17 ungraded streams.
STATE.md at the sows root: ROADMAP zone above the fence (Master's, never touched), STATE zone
below (regenerated whole every run - staleness AND corruption structurally impossible).

## B. The bidirectional handshake, DERIVED (the operator's ask, answered without a new field)
An `acked_by:` field would be a kanban card - a separate act from the work, so heads-down Claudes
would not do it and it would rot. That is SOW-22's whole diagnosis. So both directions are derived
from acts that ALREADY happen:
- **little Claude -> Master**: a ruling whose `requested_by:` NAMES the SOW file. Master cannot
  rule without filing; **the filing IS the receipt.** -> the ANSWERED row.
- **Master -> little Claude**: a SOW citing RULING-NNN after the ruling's date. A stream cannot act
  on a ruling without citing it; **the citation IS the receipt.** -> probe built, see D.2.
Nothing to maintain. Nothing to remember. Both are greppable from artifacts everyone already writes.

## C. The decree-in-the-ether fear, MEASURED
The operator's fear: Masters issue rulings into the void, like decrees without implementation.
The probe falsifies the worst reading: EVERY landed ruling is cited by 2-12 SOW files, and
RULING-016 (hours old) already has one. **The rulings ARE trickling down.** The failure is not
adherence - it is that nobody could SEE the citation without grepping, so the worst was assumed.
A visibility gap, and the cheaper of the two to fix.

## D. Findings filed, not fixed (each mechanical, each Master's or a charter's)
1. **`requested_by:` prose is not proof.** RULING-016 names "SOW-63 SOW-64 SOW-61 SOW-66" with no
   filenames -> four of MY OWN ruled escalations render OPEN. Exact-match is the only safe rule (a
   false ANSWERED tells a stream to proceed on a ruling nobody made), so prose costs the loop.
   PROPOSED: WARN when `requested_by` names no resolvable filename stem. ~10 lines. **This is the
   single highest-leverage remaining fix for the operator's oversight.**
2. **RULING-014 cites `DOCS-SORT-SOW-65-v2-lint-design.md` - a file that has never existed** (65's
   number welded to 63's slug). A chimera citation: RULING-012's ghost class, one level down.
3. **The `project:` backfill: 200 files** (ducktyper 146, quackverse 54), armed exactly as B1
   specced ("backfill before migration"). Mechanical. quackverse's 54 are another project's records
   - scope is Master's, not mine to self-authorize.
4. **11 `project-mismatch` are a DOCTRINE GAP, not 11 lapses**: editorial-recon x9, sfx-vault x2 -
   two independent streams, filing the same day, both put their STREAM id in `project:`. Nothing
   tells an author that `project:` = the repo-level product and `sow:` = the stream. Recurrence bar
   cleared. Fix belongs in the authoring skill, not in eleven corrections.
5. **~Half the 39 OPEN questions are answered in SOW PROSE, not in `ruling/`.** SOW-22 itself renders
   OPEN while SOW-23 records it CO-SIGNED - the board cannot see its own approval. The ruling record
   is split between files and chains; the chain half is unfindable by construction. Same class as
   RULING-012 and D.2. **39 is the ceiling, not the truth.**

## E. The pattern this session, stated plainly
Every defect I shipped today was the same shape: **an instrument trusted where bytes were
available.** An exact-match enum (RULING-014's marker), a parser's octal reading (RULING-016 named
as 014), a closed genre set against an open vocabulary, a cached binary reported as reinstalled.
Four times the tool built to catch unverifiable claims made them. Each was caught by reading bytes,
never by a green gate - and three of the four were caught by rendering the REAL corpus, which is
precisely why Sparring bound the board to prove-first before standing.

## F. Channel audit (SOW-58 s3a)
All decisions/ruling-requests this session are filed in the SOW chain: YES.

## Resume pointer
Cursor DS-68 (SHIPPED / CLOSEOUT-RECORD). BOARD LIVE: `sow-lint --board <repo>` at sow-lint@c19460f
(v0.4.1, installed; bump the version on EVERY fix or uv serves a stale binary). STATE.md committed
at sows@55d51e7. Four bindings honored and proven. 96 tests.
NEXT, in order: (1) `requested_by` must name a resolvable file - ~10 lines, the last mechanical gap
in the Master<->stream loop (D.1); (2) the 200-file `project:` backfill - needs a scope ruling on
quackverse's 54 (D.3); (3) `project:` vs `sow:` into the authoring skills (D.4); (4) the historic
snapshot+verify program - the 17 ungraded streams are its worklist, computed by the board, and the
two-Claude split (snapshotter claims, verifier checks) is doctrine, not preference: a snapshot is a
pile of claims about someone else's chain and its honest state is FINDING/RECON with
`check: "none - reconstructed from a pre-schema chain"`, never SHIPPED; (5) migration-design +
the RULING-014 s1 pointer artifact + the ruling-gap check.
WITH MASTER: the part-4 pre-commit hook (RULING-016 s1, after the pointer artifact); D.2's chimera
citation; the org-scope seam - RULING-016 is `scope: org` and now lives in `ducktyper/ruling/`,
so under <project>/<category>/ an org ruling has no home.
Chain 30->68 contiguous, dated, every rev self-linted.

DS5-SOW-68-BOARD-SHIPPED-FILE-80
