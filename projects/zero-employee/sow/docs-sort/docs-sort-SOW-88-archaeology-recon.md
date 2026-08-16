---
sow: docs-sort
project: zero-employee
n: 88
rev: a
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 80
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
last_head_sow_repo: c245a51
last_head_work_repo: c245a51
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    gate: "none — recon record, not a code landing"
    check: "grep -n 'THE ONE RULE' DOCS-SORT-SOW-02-classification-Rev1.md → hit at line 12"
---

# docs-sort-SOW-88 — chain archaeology: what the `docs-sort` chain contains (SOW-01 through SOW-80 + the DS-6 charter)

Tier-2 archaeology pass (RULING-241): `docs-sort` is already board-visible, so this is
RECON-ONLY — no stub, no status change to any existing file, ever. This SOW records what the
chain contains; it does not judge or rule on any of it.

## FORENSIC PRE-STEP — the shared directory, and why this recon covers only SOW-01–80 + the charter

The dir holds 87 files. Per-file `sow:` frontmatter (grepped, not assumed) proves it hosts
**two distinct stream identities**, physically interleaved by a later bulk move (`0c516ef`,
"moved all the docs-sort sows to a dedicated stream directory," 2026-07-19):

- **`sow: docs-sort`** — every `DOCS-SORT-SOW-01`…`DOCS-SORT-SOW-80` file, both `docs-sort-SOW-12…`
  and `docs-sort-SOW-13…` (lowercase, still `sow: docs-sort` per frontmatter), and
  `DOCS-SORT-CHARTER-DS6-corpus-engine.md` (`stream: docs-sort`, no `n:`, a charter not a SOW).
  **This is the scope of this recon: 84 files.**
- **`sow: quackverse-cto-relay`** — exactly one file, `docs-sort-SOW-87-qv-relay-to-docs-sort.md`
  (`sow: quackverse-cto-relay`, `n: 87`, `predecessor: docs-sort-SOW-12-sowsystem-landed.md`).
  Its birth name was `QV-RELAY-to-docs-sort-Rev1.md` (git-log-confirmed, commit `668559d`,
  2026-07-10) — a handoff message FROM the quackverse-cto-relay identity TO docs-sort, later
  renumbered `n:87` and refiled under this dir's flat naming scheme during the `0c516ef` move.
  It is **not a docs-sort SOW** despite living in this directory and despite `docs-sort`'s own
  `DOCS-SORT-SOW-13-relay-to-python-cto.md:12` naming it as `predecessor:`. **Out of scope for
  this recon; the boundary is exact, not fuzzy** — it needs its own fact-finder spawn.
- Also present, correctly out of scope: `docs-sort-add-v1.sh` (a script, no frontmatter) and
  `MASTER-to-DS5-ruling-structure-design-input-Rev1.md` (relay input FROM Master, no `sow:`
  field, genre: design-input — read as context, cited where it shaped a docs-sort decision, never
  counted as a docs-sort-authored rev).

**Numbering consequence, recorded not silently absorbed:** `zeo --locate docs-sort` computes
`YOUR NEXT n: 88` from the physical directory (87 files, highest existing `n:` = 87, which belongs
to `quackverse-cto-relay`). This recon files at the physical slot `n: 88` to avoid a filename
collision, but its `supersedes:` field is set to **80** — the real prior rev in docs-sort's own
logical chain — not 87. The dir-level `n:` counter and each stream's own logical chain diverge
here because two identities share one directory; a future migration (or `quackverse-cto-relay`'s
own fact-finder) should re-home SOW-87 so the counter stops lying about adjacency.

## 0 — ORIENT: birth order, read to EOF

84 files (83 numbered SOW revs across `DOCS-SORT-SOW-01`…`80`, some numbers carrying multiple
files — `02`×2, `03`×2, `10`×2 — plus one unnumbered charter). Birth order established per-file
via `git log --diff-filter=A --format='%h %ad %s' --date=short -- '*/sow/docs-sort/*'` (91
matching add-commits across path-rewrite history; de-duplicated to the 84 real, dated, uniquely-
hashed adds — the `governance-layer/sow/docs-sort/…` path variant is the SAME `0c516ef` move
commit re-adding already-existing content under a new path, not a second birth). Filenames
**do** lie about order here, confirmed directly: `DOCS-SORT-SOW-37-fold1-targeting.md`
(`73eabe3`, 2026-07-11) was **committed before** `DOCS-SORT-SOW-36-push-and-skill-stale.md`
(`c254ea9`, 2026-07-12) — SOW-37 is older than SOW-36 despite the number. Similarly
`DOCS-SORT-SOW-10-schema-artifacts-status-Rev1.md` (`142aaf3`) was added **before**
`DOCS-SORT-SOW-10-schema-artifacts-Rev1.md` (`960b201`) on the same day, despite the alphabetic
sort placing "status" second. All 84 read to EOF, oldest first (numbers only, full birth-order
table with hashes/dates is reproducible via the git-log command above):
01(Rev1)→02(Rev1)→02(Rev2)→03(Rev1)→03(Rev2)→04→05→06→07→08→09→10(status)→10(artifacts)→11→
12→13→14→…→35→**37→36**→38→39→…→80→CHARTER-DS6.

**What `docs-sort` is** (verified from SOW-01/02, not the name): chartered to relocate
"story-of-the-work" documents from the DuckTyper code repo to the sows repo
(`DOCS-SORT-SOW-02-classification-Rev1.md:12-13`). By SOW-06/07 (2026-07-10) it pivoted into
building the org's entire SOW-governance stack — schema, linter, distiller, board, ruling
system — under the name "SOW-SYSTEM." `work_repo` is **not constant**: `same-as-sow_repo` for
doctrine/schema SOWs, `sow-lint` (a real sibling repo) for linter-code SOWs,
`sovereignagents-platform` for the two skill-sync SOWs (25, 61 — later `authoring/` moved
in-repo). `sow_worktree`/host also migrate mid-chain (`riverar`@`/Users/riverar/repos/...` →
`ENG-UK-0006` from SOW-70 onward) — a live cross-desktop handoff, not an error.

## A — DoD as first stated vs. what the last rev claims

**First stated**, `DOCS-SORT-SOW-02-classification-Rev1.md:12-13` (THE ONE RULE): *"Artifact-
of-the-code STAYS in docs/; story-of-the-work MOVES to sovereignagents-sows/... genuinely-mixed
-> ruled not guessed."* A file-relocation task, scoped to one code repo and one sows repo.

**What the last rev claims**, `DOCS-SORT-SOW-80-corpus-engine-promotion.md:27-30` (ledger,
`state: FINDING`): *"Nothing built this session was ducktyper content: resolved_by, inbox
coverage line, migrate_check, CANNOT-GRADE, the pre-commit gate — all fleet-wide governance
every project files against. docs-sort under ducktyper/sow/ is the org chart LYING about what
this is."* SOW-80 recommends (and the outgoing/incoming Master pairing accepts, per the DS-6
charter that follows it) **promoting docs-sort to a top-level project with a dedicated Master**,
and separately recommends rebranding both the stream name and the sows-repo name because
*"docs-sort: I sorted documents once, dozens of SOWs ago... CHANGE."*
(`DOCS-SORT-SOW-80-corpus-engine-promotion.md:95-99`).

**The DoD moved from "relocate files" to "govern the org's SOW machinery" to "the org chart is
lying — split me out."** No single SOW marks the second pivot as ruled; it is visible only by
comparing SOW-02's rule to SOW-06's reframe (`DOCS-SORT-SOW-06-reconcile-scope-escalation-
Rev1.md`, "RECONCILE EXPANDS into the SOW-SYSTEM program") three days later. The chain's own
tail (`DOCS-SORT-CHARTER-DS6-corpus-engine.md`) confirms the promotion happened in substance —
the charter spawns `DOCS-SORT-6` as a dedicated toolsmith seat, citing `RULING-027-topology-
ratification-and-seat.md` — but the numbered `docs-sort` chain in this directory **stops at
SOW-80**; no `DOCS-SORT-SOW-81`+ exists anywhere in the repo (`find . -iname
"*DOCS-SORT-SOW-8[1-6]*"` returns nothing repo-wide). The successor incarnation continued under
a **different stream id, `ds-6`**, in `projects/zero-employee/sow/ds-6/` — itself already
archaeologized (`projects/zero-employee/sow/ds-6/ds-6-SOW-25-archaeology-recon.md`). Whether
`docs-sort`→`ds-6` was a rename, a fork, or a supersession is not stated by any file in *this*
directory; it is asserted only by the charter's own line `stream: docs-sort` / `spawns:
DOCS-SORT-6` coexisting with a completely different directory-naming choice made outside this
chain's own bytes.

## B — Ideas raised then dropped (the chain never carries them forward)

For each: where it last appears, where it goes silent, confirmed by grep against every later rev.

1. **The distiller** (collapse a SOW rev-chain to its canonical current state, losing no
   stranded idea). Proposed as program item D at
   `DOCS-SORT-SOW-07-sowsystem-phase0-Rev1.md`, proven HYBRID (deterministic ledger-diff +
   machine-narrowed semantic read) at `DOCS-SORT-SOW-08-distiller-proof-Rev1.md`, carried as
   "owed, unbuilt" through nine later revs (12, 20, 22, 23, 24, 30, 35, 48, 54, 56), **last
   named at `DOCS-SORT-SOW-59-ruling-structure-feedback.md:45,65`** ("feeds the distiller via
   the two-doors gate"). `grep -l distiller DOCS-SORT-SOW-6[0-9]*.md DOCS-SORT-SOW-7*.md
   DOCS-SORT-SOW-80*.md DOCS-SORT-CHARTER*.md` → **no hits**. Never built in this chain, never
   ruled dead, never mentioned again across the last 21 revs including the handoff charter. The
   learnings-diary (SOW-54/57/58/60) was explicitly designed as the distiller's future input
   corpus — built; its consumer never was.

2. **"Closeout hygiene"** — `docs/README.md` arbiter rule + `sows/.gitignore`
   (`.DS_Store`/`._*`/`Thumbs.db`) + untracking 3 stray `.DS_Store` files. First deferred
   `DOCS-SORT-SOW-04-checkpoint-Rev1.md:193`, restated `DOCS-SORT-SOW-05-…:216-220`, **last
   named `DOCS-SORT-SOW-15-rev8-landed.md:59`** ("closeout hygiene (docs/README arbiter, sows
   .gitignore + .DS_Store)"). `grep -l "README.md arbiter\|sows \.gitignore"
   DOCS-SORT-SOW-1[6-9]*.md DOCS-SORT-SOW-[2-8]*.md DOCS-SORT-CHARTER*.md` → **no hits**. A
   minor item, but it is never picked up, never explicitly cut — it simply stops being carried
   in the "Still open" lists from SOW-16 onward.

3. **PyPI packaging + a Makefile for `sow-lint`** — raised as *"my highest-leverage
   recommendation"* at `DOCS-SORT-SOW-64-v2-lint-shipped.md` §D (the friction argument: a
   stream cannot self-lint a tool it cannot find without repo archaeology). Carried forward
   explicitly at `DOCS-SORT-SOW-65-q5-mutable-field-collision.md` ("FIVE ITEMS NOW WITH
   MASTER... (2) PyPI + Makefile friction-fix") and **last at
   `DOCS-SORT-SOW-66-keystone-hole-and-missing-ruling.md:106`** ("PyPI + Makefile (SOW-64 D) —
   my highest-leverage recommendation, awaiting charter"). `grep -l "PyPI\|pypi"
   DOCS-SORT-SOW-67*.md DOCS-SORT-SOW-[7-8]*.md DOCS-SORT-CHARTER*.md` → **no hits**. Not in
   the DS-6 charter's build queue either (`grep -n "PyPI" DOCS-SORT-CHARTER-DS6-…` → no hit).
   The stream's own self-declared "highest-leverage" item is the one that never resurfaces.

4. **Part 4 of the v2 lint increment (append-only / mutable-field enforcement on landed
   rulings)** — SPLIT RECOMMENDED at `DOCS-SORT-SOW-63-v2-lint-design.md` §B (it requires a
   NEW capability, git-blind-to-git-aware, unlike every other v1/v2 check), reaffirmed unbuilt
   at `DOCS-SORT-SOW-64-…` §F.1, **last at `DOCS-SORT-SOW-66-keystone-hole-and-missing-
   ruling.md:104-105`** ("Part 4 split (SOW-63 B) — awaiting. NOTE: RULING-013:41 cites
   RULING-012 as already sequencing parts 1-3 first, so part 4 may already be ruled in the file
   nobody can read"). `grep -l "Part 4\b" DOCS-SORT-SOW-67*.md DOCS-SORT-SOW-[7-8]*.md
   DOCS-SORT-CHARTER*.md` → **no hits**. The chain's own last word on it is a shrug at a
   missing ruling (RULING-012, itself later voided/tombstoned per SOW-73's disposition table —
   so even its blocking condition resolved without Part 4 itself ever being re-raised).

5. **SOW-72's org-chart board (mnemonic-stable ID scheme, `PROJECT.md` ownership claims, three
   zoom levels).** Fully RULED (`RULING-020`, per `DOCS-SORT-SOW-75-receipt-and-build-
   queue.md` §A), explicitly confirmed **"RULED, NOT BUILT"** at
   `DOCS-SORT-SOW-76-cosign-eof-self-correction.md:50`. `grep -ln "SOW-72\b"
   DOCS-SORT-SOW-77*.md DOCS-SORT-SOW-78*.md DOCS-SORT-SOW-79*.md DOCS-SORT-SOW-80*.md
   DOCS-SORT-CHARTER*.md` → **no hits**, and the DS-6 charter's five-item build queue
   (`DOCS-SORT-CHARTER-DS6-corpus-engine.md` §3) contains no ID-scheme, no `PROJECT.md`, no
   zoom-level item. A ruling landed and the build was never queued to the successor — distinct
   from items 1-4 (never ruled at all): this one was ratified, then orphaned at the handoff.

## C — Claims asserted without a check

The chain is unusually rigorous — nearly every `state: SHIPPED` ledger entry carries a runnable
`check:` with real command output, and the stream repeatedly self-corrects when it catches its
own overclaim (see below). Two concrete instances of the founding failure it exists to prevent:

- **The original SOW-13 never existed as a durable artifact.** Recorded by its own recovery,
  `docs-sort-SOW-13-relay-to-python-cto.md:33`: *"the original SOW-13 was written last turn but
  its commit was LOST... Under this schema, the original SOW-13 was itself an overclaim —
  `commit: this-commit` named a commit that never existed."* Content reached its recipient
  (the Python CTO acted on it); the record did not. Self-caught and honestly re-filed as a
  recovery, not silently patched.

- **The chain's own enforcement instrument had a hole that let bad `status:` values pass
  silently for roughly 50 revs.** `DOCS-SORT-SOW-79-self-lint-hole-finding.md:26` (ledger,
  proven): *"sow-lint <file> graded status:NONSENSE-NOT-IN-ENUM as 1-passed EXIT-0. lint_file
  never checked status-in-enum (only migrate_check did) — the self-lint EVERY stream runs
  before filing was blind to the schema's most basic field."* This is not one SOW's overclaim —
  it is a standing gap in the tool every docs-sort SOW from `DOCS-SORT-SOW-17-linter-v0-
  shipped.md` (v0, 2026-07-10) through `DOCS-SORT-SOW-78-ruling-023-receipt.md` (2026-07-18)
  ran against itself and trusted. "Self-lint before you file" (Rev 12, `DOCS-SORT-SOW-35-
  rev12-shipped.md`) was followed procedurally the entire time; the instrument it was followed
  against was under-grading. SOW-79 also found a second, compounding defect the same session:
  single-file lint runs silently downgraded project-gated ERRORs to WARNs
  (`DOCS-SORT-SOW-79-…:45-48`) — an instrument that, when uncertain, degraded and passed rather
  than failing loud. SOW-79 §B poses this exact question to Master/Sparring as unruled doctrine
  ("should the linter FAIL-CLOSED when IT is uncertain?") and the chain (ending at SOW-80, two
  revs later) does not record an answer.

## D — Open questions answered in prose

1. **Question** (implicit, `DOCS-SORT-SOW-46-b2-arming-escalation.md`, `DOCS-SORT-SOW-52-
   ncollision-arming-escalation.md`, `DOCS-SORT-SOW-53-revchain-collision-refinement.md`):
   should canonical-shape/name/collision strictness in the linter fire against a project that
   has not migrated to canonical form yet? **Answered in SOW body prose, not a filed ruling
   document** — `DOCS-SORT-SOW-33-push-record.md:41`: *"F-1 canonical case → case-insensitive-
   accept, RULED canonical... no code change."* The ruling/ directory and the `RULING-NNN`
   convention did not exist yet at this point in the chain (it appears first around
   `RULING-001`–`006`, discovered by `DOCS-SORT-SOW-62-ruling-skill-and-drift.md`, weeks
   later) — so several load-bearing decisions this chain treats as binding (F-1 case rule; the
   B2/n-pattern/n-collision/rev-chain "per-project arming" doctrine that SOW-49/55 ship against)
   exist only as Master's prose relayed into a docs-sort SOW's own body, never as a separately
   citable, re-readable ruling artifact.

2. **Question**, `DOCS-SORT-SOW-66-keystone-hole-and-missing-ruling.md` §D: *"RULING-012 is
   cited as binding by RULING-013... and is NOT ON DISK — Master's to resolve, not mine:
   locate and file it..., or declare the NNN void."* **Answered**, confirmed by
   `DOCS-SORT-SOW-73-open-question-audit.md`'s disposition table (row for SOW-66): *"ANSWERED-
   ruling | RULING-016 + RULING-012-tombstone."* RULING-012 was voided/tombstoned rather than
   located — resolved, but the resolution mechanism (a tombstone) is recorded only as a
   two-word table cell in a later SOW's audit, not narrated anywhere as its own decision.

## E — Blocked / held / deferred, and whether a ruling landed

- **`DOCS-SORT-SOW-11-claudemd-landing-BLOCKED-Rev1.md`** (§14 schema cannot land — canonical
  `CLAUDE.md` was stale vs. an uploaded Rev6 snapshot). Resolved next rev:
  `docs-sort-SOW-12-sowsystem-landed.md` ledger, `rev6-promoted-into-canonical-claude-md,
  SHIPPED`. Clean, fast resolution — a genuine BLOCKED→SHIPPED cycle within two revs.

- **`DOCS-SORT-SOW-71-claude-md-routing-deltas.md`** (three CLAUDE.md deltas: identity line,
  roles/ pointer, routing table) — RULING-REQUESTED. Landed as `RULING-020` →
  CLAUDE.md Rev 14, verified byte-present at `DOCS-SORT-SOW-76-cosign-eof-self-correction.md:14-
  18` ("SOW-71 -> CLAUDE.md Rev 14: DONE and byte-verified"). Resolved and confirmed, not
  merely claimed.

- **`DOCS-SORT-SOW-77-corpus-migration-program.md`** (the `--migrate` generator + local-model
  loop) — RULING-REQUESTED, org-scope, needing Sparring co-sign per `RULING-021`'s cosign gate.
  Landed as `RULING-023`, cosigned-with-modify (the first full ruling lifecycle:
  filed→cosigned→amended→in-force per `DOCS-SORT-SOW-78-ruling-023-receipt.md`). The verifier
  half (`migrate_check`) shipped and measured 543/553 fleet SOWs non-conformant; the generator
  half (the actual `--migrate` loop wired to a model) is chartered but its build is **not
  recorded as shipped anywhere in this chain** — the last two revs (79, 80) pivot to the
  self-lint hole and the promotion question before the generator build is confirmed done.

- **`DOCS-SORT-SOW-72-orgchart-board-design.md`** — see item B.5 above: ruled (`RULING-020`),
  never built, never re-queued to the successor charter. The one item in this section that was
  answered by a ruling and then dropped anyway.

- **`DOCS-SORT-SOW-79-self-lint-hole-finding.md` §B** ("should the linter fail-closed when
  uncertain?") and §C (sequencing: pre-commit hook vs. fleet-status view vs. resuming the
  migration) — both explicitly posed to Master + Sparring for guidance, both still open at the
  chain's own last numbered rev (`SOW-80`, filed the next day). SOW-80 does not answer either
  question; it reframes the whole stream instead (promotion + rebrand). Whether B/C were ever
  ruled is not established by any file in this directory.

## F — A structural note this stream's own history is unusually well-placed to receive

`DOCS-SORT-SOW-69-archaeology-charter.md` (2026-07-17) is **not** a prior, unrelated
archaeology effort — it is the direct, named ancestor of the program this very recon is filed
under. SOW-69 proposed a two-Claude author/verifier split for reading the pre-schema historic
corpus (`master/`'s 40 files), lineage-based reading (newest-of-a-lineage subsumes its
ancestors, read-to-EOF per lineage, never edit the historic bytes, honest `status: FINDING` /
`lifecycle: RECON` output with `check: "none — reconstructed... unverified"` rather than
laundering old prose into `SHIPPED`). Master ruled it as `RULING-017-archive-archaeology-
program.md` (`projects/ducktyper/ruling/RULING-017-…`, `requested_by: ...DOCS-SORT-SOW-69-
archaeology-charter.md`) on nearly identical terms. `ruling/RULING-241-chain-archaeology-
program.md:19,98,103,117,119` cites `RULING-017` explicitly and by name as its own precedent
and reuses its scope/method language almost verbatim (proving-run-first, snapshot+pointer,
never-edit-the-bytes, honest-unverified-FINDING). The FACT-FINDER role this recon is filed
under — and its instruction to write `check: "none — reconstructed from a pre-schema chain"`
rather than a laundered `SHIPPED` — is doctrine `docs-sort` itself proposed and Master ratified,
five weeks before this program existed under its current name.

docs-sort-SOW-88-ARCHAEOLOGY-RECON-01
