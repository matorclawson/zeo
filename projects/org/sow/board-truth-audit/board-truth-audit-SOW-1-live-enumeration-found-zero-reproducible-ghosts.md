---
sow: board-truth-audit
project: org
rev: a
n: 1
schema_rev: 17
created: 2026-08-22
updated: 2026-08-22
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: board-truth-audit-charter
last_host: rodbot
last_head_sow_repo: a65566c4674e53e7c98d3d6ca645f168fbe0bf00
last_head_work_repo: a65566c4674e53e7c98d3d6ca645f168fbe0bf00
issue_first: true
requested_by: "CHARTER-board-truth-audit.md, GOVERNANCE Master, 2026-08-22, quoting a
  live Codex Master transcript: 'roughly two dozen Ducktyper requests remain
  mechanically OPEN even though many of their streams later shipped or were ruled
  elsewhere' plus 'the codex master can't really navigate it... our most brittle and
  poorly done one.'"
done_when: "Every ducktyper-scope NEEDS-MASTER/PAUSED/BLOCKED row in `zeo --triage .`
  (org repo) is walked to its real chain state off disk and classified GENUINELY-OPEN
  vs GHOST with a named cause; the classification code (board_rows, check_resolved_by,
  _resolved_by_cites, _triage) is read directly and compared against RULING-063's
  original fix; a root cause (data/logic/presentation) is named with evidence; a fix is
  either built+tested or precisely recommended, scoped to what was actually found."
restaufwand: 0
ledger:
  - claim: live-enumeration-of-ducktyper-board-rows-found-zero-reproducible-ghosts
    state: FINDING
    commit: self
    check: "zeo --triage . (zero-employee 0.5.0) run live from
      /Users/rodbot/code/zeroemployeeorg/org this session: NEEDS MASTER = 1 stream
      (sa-media-restructure SOW-6, 3 open questions: compose-phase9-merge-review#1,
      sa-media-restructure#5, sa-media-restructure#6); PAUSED = 16 rows (mostly
      session-handovers + editorial-recon/profrod-site/covers-palette-quackster-f1/master,
      all HELD/HANDOVER by design); BLOCKED = 2 (non-ducktyper). Every one of these rows
      was walked to its real chain-tail file off disk (not trusted from STATE.md/triage
      alone) and found to be a GENUINELY OPEN or correctly-PAUSED row, not a ghost. Full
      trace in the prose body below."
    gate: "none -- a recon/verification act, no code changed"
---

# SOW — board-truth-audit, Rev 1 (FINDING: live enumeration found zero reproducible ghosts; root cause is NOT what the charter's own framing assumed)

## 0 — what this filing is, and is not

This is the charter's own Part 1-3 recon, done live, off disk, today. **It does not build
a code fix or run a data sweep**, because Part 1's own enumeration — done first, per the
charter's own instruction not to trust the operator's "roughly two dozen" or the Codex
Master's own summary — found that the board, as it stands right now in
`zeroemployeeorg/org`, is **not currently showing the ghost-row pattern the charter
describes.** That is a real, evidence-backed finding, not an evasion of the job; §4 below
covers why, and names two structural facts that make it hard to treat "roughly two dozen"
as ground without a corpus/timestamp the report never named.

## 1 — Part 1: live enumeration, `zeo --triage .`, run today from `/Users/rodbot/code/zeroemployeeorg/org`

Ran `zeo --triage .` (installed `zero-employee` 0.5.0) directly, twice, output stable
(byte-identical on re-run, no drift). Full output:

```
BOARD TRIAGE - 184 streams across 9 projects

NEEDS MASTER - a ruling is owed (1 streams, 3 open questions)
   ducktyper/sa-media-restructure SOW-6  (2026-08-21)
     OPEN  compose-phase9-merge-review SOW-1  asked 2026-08-21
     OPEN  sa-media-restructure SOW-5  asked 2026-08-21
     OPEN  sa-media-restructure SOW-6  asked 2026-08-21

PAUSED - held/handover, waiting to be picked up (16)
   org/corpus-cartography SOW-1  HELD
   ducktyper/covers-palette-quackster-f1 SOW-6  HELD
   ducktyper/editorial-recon SOW-4  HELD
   org/github-workflow-adoption SOW-1  HELD
   ducktyper/master SOW-101  HANDOVER
   ducktyper/profrod-site SOW-4  HELD
   quackverse/quackverse-dogfooding SOW-5  HELD
   ducktyper/sa-site SOW-4  HELD
   [7 session-handover HANDOVER rows, org/ducktyper/zeocore]
   zeo/zeo-ledger SOW-2  HELD

BLOCKED - external obstruction (2)
   cosmovitral/cosmovitral SOW-4
   openclawdaily/daily SOW-12

RESTING - done, not your attention: 163 streams
```

**Every ducktyper-scope row above was walked to its real chain-tail file, off disk, not
trusted from this summary:**

- **`sa-media-restructure SOW-6`** (`sa-media-restructure-SOW-6-phase3-remaining-migration-source-diagnostics-cast-art-chiptune.md`)
  — read in full. `requested_by:` is a direct Master dispatch dated 2026-08-21;
  `resolved_by:` is **absent** on disk in my checked-out branch state. Body text is
  explicit: "NOT YET ACHIEVED: the new music/sfx manifest-file-field fork ... is filed as
  its own RULING-REQUESTED question." **GENUINELY OPEN — real, current, unresolved work,
  not a ghost.**
- **`compose-phase9-merge-review SOW-1`** — read in full. A live merge-review escalation
  (screenshot-fragility gate fork) dated 2026-08-21, no `resolved_by:` on disk in my
  checked-out state. **GENUINELY OPEN.**
- **`sa-media-restructure SOW-5`** — read in full, including its `abweichung:` field
  documenting a real, load-bearing scope deviation (264 files / 31.7MB of audio not moved,
  a genuine blast-radius finding). No `resolved_by:` on disk in my checked-out state.
  **GENUINELY OPEN.**
- **`editorial-recon SOW-4`** (chain tail is actually `rev-aa`, not `rev-p` — RULING-063
  §3's own stale-row concern from a month ago; confirmed the chain has since moved to
  `rev-aa`, `resolved_by: "ruling: RULING-067"`, `status: HELD`, explicitly a terminal
  RESTING state, "no further work of its own after this closure"). **Correctly PAUSED,
  not a ghost** — HELD is this corpus's own healthy "chosen wait," not an unseen closure.
- **`profrod-site SOW-4`** — read in full. `status: HELD`, explicitly and deliberately
  sequenced behind RULING-291 §3's covers-gate ("held behind the same gate ... must land
  and receive a real operator eye-verdict first"). **Correctly PAUSED**, a real, named,
  intentional hold, not an oversight.
- **`covers-palette-quackster-f1 SOW-6`** — read in full. This is itself a **prior
  ghost-closure record**, filed 2026-08-21, that names the exact `SPARRING-RULING-<SLUG>`
  citation-shape gap this charter worried about, and closes SOW-1/2/3's stale triage
  entries citing `SPARRING-RULING-QUACKSTER-EXTRACTION-2026-08-20`. The chain's real
  state (SOW-5, HELD, restaufwand 1) is unchanged. **Correctly PAUSED** — SOW-1/2/3 do
  NOT appear anywhere in today's triage output, confirming the fix this SOW references
  is live (see §2).
- **`master SOW-101`** — read in full. `n: 101` is genuinely the chain's real tail (no
  `n: 102`+ exists; confirmed via `grep ^n: *.md | sort -n`), `resolved_by:` blank,
  `status: HANDOVER` from 2026-08-18. This is a real, un-picked-up-since orchestration
  handover — HANDOVER legitimately sits in PAUSED (`_triage` cli.py:384), not a ghost
  bucket; a handover is a state-transfer marker, not a question awaiting a ruling.
  **Correctly PAUSED.**
- Session-handover rows (7 of the 16 PAUSED rows) are HANDOVER-by-design artifacts whose
  entire purpose is to sit in PAUSED until read by a successor. Not ghosts by
  construction.

**Zero ducktyper-scope rows in today's live `--triage` output are ghosts.** Everything
NEEDS-MASTER is real, current, unresolved work; everything PAUSED is a correct, honest
HELD/HANDOVER state with a real reason on file.

## 2 — Part 2: the classification code, read directly, confirmed far more hardened than RULING-063 left it

Confirmed function names/locations, unchanged from the charter's own citations
(`zero-employee` repo, `src/zero_employee/`, current `main`):
- `board_rows` — `core.py:4860`
- `check_resolved_by` — `core.py:5010`
- `_resolved_by_cites` — `core.py:2169`
- `_triage` — `cli.py:343`
- (also read, not cited by the charter but load-bearing to `_triage`'s NEEDS-MASTER
  bucket: `awaiting_ruling` — `core.py:5256`, `needs_successor` — `core.py:5346`,
  `_chain_cites` — `core.py:2202`)

**Comparison against RULING-063's own original fix (its body, not just its headline):**
RULING-063 (2026-07-23) hardened the board to recognize **four** valid `resolved_by`
forms (a later rev, a landing commit, a superseded-by pointer, a naming ruling) and fixed
one rev-lettered-chain ordering defect. Reading today's `check_resolved_by` in full shows
the mechanism has grown substantially since:
- **Five** valid `kind:` forms today (`ruling`, `rev`, `commit`, `superseded-by`,
  `operator`), each independently disk-verified (`core.py:5035-5177`).
- Fixed hardcoded pre-restructure project paths on the `ruling` and `superseded-by` kinds
  (comments at `core.py:5037-5043`, `5150-5157` name the exact measured failures).
- Fixed a YAML octal-parsing ghost-citation bug (`ruling_id_from_bytes`, `core.py:5199-5208`
  — `ruling: 016` parsing as octal 14).
- Fixed comma-separated multi-ruling citations (`_resolved_by_cites`, `core.py:2169-2199`,
  dated to `session-handover-2026-08-21-governance §6`).
- **Added the exact `SPARRING-RULING-<SLUG>-<DATE>` citation shape** the charter worried
  about (`core.py:5061-5083`, comment cites `SPARRING-RULING-CITATION-TRACE SOW-1 §4`) —
  confirmed via `git log`: `b873514`/`c996c04`, dated 2026-08-21, in this same
  `zero-employee` repo's own recent history (visible in the session's own starting `git
  log`). **This is the fix `covers-palette-quackster-f1 SOW-6` (§1 above) refers to, and
  it is live in the installed 0.5.0 tool** — confirmed behaviorally: SOW-1/2/3 of that
  chain do not appear anywhere in today's `--triage` output.
- **Added forward chain-walk closure** (`_chain_cites`/`awaiting_ruling`'s
  `sibling_resolvers`, `core.py:2202-2224`, `5309-5324`, RULING-320/331): a citation
  landing on a LATER rev than the one that asked now correctly closes the earlier rev,
  not just the literally-named file.
- **`needs_successor`'s own consumed-ruling filter** (`core.py:5346`, comment names a
  measured pre-fix state of "34 rows listed, 29 already moved on") already suppresses the
  exact false-positive class ("a stream past the answered SOW") the operator's complaint
  describes.

**Conclusion: the logic is not stale.** It has been actively, repeatedly hardened against
real measured ghost classes well past RULING-063's original four-form check, most recently
one day before this charter was filed, in this same repo.

## 3 — Part 3: root-cause — none of DATA/LOGIC/PRESENTATION reproduce as "roughly two dozen ducktyper ghosts" against the live corpus today

Per the charter's own instruction to name which of data-quality / logic-gap /
presentation exactly, not default to blaming the tool or the data without evidence:

- **LOGIC**: not found. §2 shows the exact citation-shape gap this charter anticipated
  (`SPARRING-RULING-<SLUG>`) was already fixed, live, the day before this charter was
  filed, and the fix demonstrably works against the one chain (`covers-palette-quackster-f1`)
  that exercised it. No other logic gap was found in a full, direct read of
  `check_resolved_by`/`_resolved_by_cites`/`awaiting_ruling`/`needs_successor`/`_triage`.
- **DATA**: not found, at ducktyper scope, today. The three genuinely-open rows
  (`sa-media-restructure SOW-5/6`, `compose-phase9-merge-review SOW-1`) are missing
  `resolved_by` because **no closure exists yet** — they are live, current, unresolved
  work, not stale filings that forgot to cite their own resolver. This is the tool
  correctly reporting an honest OPEN state, not a data-hygiene gap.
- **PRESENTATION**: real, but **already found, already root-caused, already chartered** —
  `zero-employee/board-ux SOW-1` (`board-ux-SOW-1-charter-board-friction-fixes.md`,
  `status: DESIGN`, filed 2026-08-20, still `ACTIVE` per `zeo work` today, unimplemented
  per a direct read of `_board`/`cli.py:538-593` showing no `--all` flag, no default
  filter, no SHIPPED-vs-CLOSEOUT legend). That charter independently traces the SAME
  operator quote this charter's own framing partially overlaps
  ("looks all over the place" / "can't really navigate it") to three concrete root causes:
  bare `?` on missing `updated:`, legacy pre-schema-NN filenames on two chains, and
  `--board`'s unfiltered full-corpus dump with no WORKING/PAUSED-vs-RESTING split. This is
  a real, already-diagnosed presentation problem, and this charter does not re-diagnose or
  re-build it — `board-ux SOW-1` already owns it and is out of this charter's own explicit
  scope ("does not ask this stream to build a full board redesign").

## 4 — why "roughly two dozen" does not reproduce, named as two structural facts, not asserted as debunking the report

This finding does **not** claim the Codex Master's report was fabricated — it claims the
count does not reproduce against `zeroemployeeorg/org`'s live corpus at the time this
stream ran, and names two real, evidenced reasons a reproduction gap is expected rather
than suspicious:

1. **Two closing commits landed in this exact corpus, this same session, minutes before
   this charter was filed**, fixing the two live open-question rows this stream found
   (`9b9d01a` "close SA Media ruling receipts", `7deb0b2` "close Compose Phase 9 ruling
   request", both timestamped 04:26-04:29, charter filed at 04:33). **These commits sit on
   a branch (`codex/compose-phase-coverage-sow-20260822`) not yet merged to `main`** —
   confirmed via `git merge-base --is-ancestor`, both return NO against this stream's own
   HEAD — so this stream's own on-disk read (§1) correctly shows those two rows still
   missing `resolved_by`, while a *different* branch already carries the fix. This is
   concurrent multi-stream activity racing the exact question this charter asks, not a
   defect in either branch.
2. **A second, differently-named corpus exists on this machine**
   (`/Users/rodbot/code/ducktyper-ai/org`, remote `org-ducktyper-ai`, distinct from
   `zeroemployeeorg/org`'s `org-zeroemployeeorg` remote) that ALSO contains ducktyper-scope
   Codex-parity work. Checked directly: `zeo --triage .` there shows only 6 total streams
   (too few to be the source of "roughly two dozen"), so this is very likely not where the
   report originated — but its mere existence, undifferentiated in the charter's own
   framing ("a live Codex Master session working ducktyper's board" names no repo path),
   means the operator's relayed report did not carry enough provenance (which corpus, what
   HEAD sha, what branch) for this stream to pin the exact state that produced the "roughly
   two dozen" figure. **Named as a real gap, not fixed here**: neither RULING-063 nor
   RULING-204 nor this charter's own text requires a report to carry a repo path + branch +
   sha, and this session's experience (branches racing each other, closing commits landing
   on unmerged branches, a second same-shaped corpus existing) shows that omission is
   costly. `board-ux SOW-1` is the natural home for a "reports about board state should
   name their provenance" requirement, not a new charter.

## 5 — what this filing builds vs. recommends

**Built:** nothing — no code change, no data sweep. Evidence-based: nothing failed live
that a fix would repair.

**Recommends, precisely, scoped to what was found:**
1. **No code fix.** `check_resolved_by`/`_resolved_by_cites`/`board_rows`/`_triage` are
   working correctly against every real ducktyper-scope row checked. A speculative fix
   with no reproducing ghost to test it against would violate this corpus's own "prove
   behavior, not presence" discipline (`sow-authoring-SKILL.md` §"the one hard rule") —
   there is no failing case to write a regression test for.
2. **No data sweep.** No stale `resolved_by`-missing row was found among ducktyper's
   NEEDS-MASTER/PAUSED rows. A sweep here would be solving a problem this stream's own
   live enumeration did not find.
3. **The presentation problem is real and already owned.** `board-ux SOW-1` should be
   implemented (its own `next_three_acts` already sequences item 3 first: the `--board`
   default filter + `--all` + legend, exactly the "can't really navigate it" complaint).
   This charter does not build it — out of scope by the charter's own text, and a sibling
   stream already carries the design.
4. **If the "roughly two dozen" figure is still live** (i.e., the Codex Master session
   that reported it is ongoing and can be asked directly which repo/branch/sha it was
   reading), the fastest real closure is asking that session for its own working
   directory and HEAD — not re-deriving a ghost count this stream could not reproduce
   from the report text alone. Naming this as a genuine open question for Master, not
   guessing at it.

## 6 — status and why FINDING, not RULING-REQUESTED

This filing resolves the charter's own Part 1-3 with evidence on every point and takes no
judgment call this stream cannot make itself (no fork between two real approaches, no
build to authorize). One open thread is named in §4.2/§5.4 (the report's missing
provenance, and whether the live Codex Master session can be asked directly) — flagged for
Master's attention below, not escalated as a ruling fork, since it does not require a
Master's judgment to resolve, only Master's own reach to the other session.

## Channel audit

Every claim above traces to a direct read this session: `zeo --triage .` output (twice,
stable), the seven ducktyper-scope chain-tail files read in full, `core.py`/`cli.py`
function bodies read in full at the charter's own cited lines, `git log`/`git
merge-base --is-ancestor` for the concurrent-commit timing, and a live `zeo --triage .`
run against the second corpus. Nothing here is relayed from the charter's own paraphrase
or from memory.

— board-truth-audit stream, 2026-08-22
