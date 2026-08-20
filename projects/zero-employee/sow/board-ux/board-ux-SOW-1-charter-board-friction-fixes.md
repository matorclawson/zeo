---
sow: board-ux
project: zero-employee
n: 1
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes:
status: DESIGN
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: rodbot
last_head_sow_repo: 69ab8758d0b4dee5f6ba00fc4f8bbfa934f00b80
last_head_work_repo: c9d529d44717988144dde2cc7558bc3909cdc0cd
issue_first: true
requested_by: "Master, live in-session 2026-08-20: the operator looked at `zeo --board`
  output in the org repo and flagged it as 'looks all over the place' -- three concrete,
  real complaints. Master investigated and confirmed all three real; this charter is the
  independently-reverified writeup for an implementing stream to pick up."
resolved_by: null
done_when: |
  Each item below has a real, behavioral fix (not a docs-only note) landed on
  zero-employee main, gated (`make verify` per §6a), and independently
  re-verified against the actual board output before/after -- not inferred
  from a code read alone -- OR an explicit, reasoned decision NOT to fix it
  (item 2's migrate-vs-grandfather tradeoff may legitimately resolve either
  way; this charter does not pre-decide it).
restaufwand: 3   # the three items below, all real, all independently confirmed
  # this session against live bytes, none yet started
next_three_acts:
  - "Item 3 first (--board default filter + --all + legend): highest operator-visible
     value, smallest real design surface (one CLI flag, one filter predicate reusing
     an existing taxonomy, one footer line), touches only cli.py's _board/_triage
     wiring -- no schema change. Land it, verify against the operator's own original
     complaint (the board readable at a glance, nothing silently dropped)."
  - "Item 1 second: (a) the doctor/commit-check gate for missing updated: is the same
     shape as RULING-325's requested_by fix, already proven in this corpus -- follow
     that pattern exactly. Decide (b) (fallback to created: when updated: is absent)
     as part of the same pass, cheap and additive to (a)."
  - "Item 2 last: a design decision, not a build -- read RULING-271, weigh --promote's
     citation-impact dry-run against the real arch-sep/master file counts this charter
     found, and either charter a --promote run or an explicit grandfather ruling. Do
     not build a migration speculatively; this item may resolve as 'leave it alone,'
     which is a valid, complete answer to this charter's own question."
ledger: []
---

# SOW — board-ux, Rev 1 (charter: `zeo --board` operator-flagged friction, three items)

## Why this exists

The operator looked at `zeo --board` output in the `org` repo and flagged it, verbatim,
as "looks all over the place." Master investigated live, this session, and confirmed
three distinct, real defects -- not a vague readability complaint but three separate,
independently reproducible root causes, each traced to file:line in the installed tool
source (`~/.local/share/uv/tools/zero-employee/lib/python3.12/site-packages/zero_employee/`,
confirmed identical to `zero-employee@c9d529d`'s own `src/zero_employee/`, the tip this
charter is filed against). This is a DESIGN charter: it root-causes each item, proposes a
concrete shape, and presents real tradeoffs where a genuine design fork exists. It builds
nothing. `ds-6` (n:26, `SHIPPED`, resting -- see `ds-6-SOW-26-latest-rev-of-n-tie-fix-shipped.md`)
historically owned board mechanics but is a closed chain; per this corpus's own §5
unique-incremental-naming discipline, a new finding gets a fresh stream, not an append
into a resting chain. `board-ux` is that fresh stream.

## Item 1 — `updated:` renders as a bare, unexplained `?` for several rows

**What the operator sees:** some board rows show `updated: ?` with nothing telling them
why -- not a parse error, not a flag, just a bare question mark sitting in a date column.

**Root cause, confirmed by direct read, `zero-employee@c9d529d`,
`src/zero_employee/core.py`, function `board_rows`, line 4876:**

```python
"updated": str(fm.get("updated", "") or "?"),
```

This is a passthrough default inside the row-building dict comprehension at
`core.py:4869-4878` (verified: the installed package's `core.py:4876` carries the
byte-identical line -- repo and installed tool agree, confirmed via
`grep -n 'updated.*fm.get' core.py` against both trees). **It is not a renderer bug.**
The renderer is doing exactly what it's told: if `updated:` is absent from a SOW's own
frontmatter, print `?`. The real cause is upstream, in the corpus: specific SOW files
are missing the `updated:` field entirely.

**Confirmed real, four independent files, read directly this session:**

- `projects/ducktyper/sow/profrod-site/PROFROD-SITE-SOW-4-outro-and-chrome-charter-held-behind-covers-gate.md`
  -- carries `created: 2026-08-18` but **no `updated:` key at all** in its frontmatter
  block (verified: `head -20` on the file shows `created:` then straight to
  `supersedes:`, no `updated:` line between them).
- `projects/quackverse/sow/zeocore-ffmpeg-integration/zeocore-ffmpeg-integration-SOW-01-ffmpeg-zeo-wrapper.md`,
  `projects/quackverse/sow/zeocore-jupytext-integration/zeocore-jupytext-integration-SOW-01-*.md`,
  `projects/quackverse/sow/zeocore-notion-integration/zeocore-notion-integration-SOW-01-*.md`
  -- all three missing **both** `created:` and `updated:` (verified: `head -20` on each
  shows the frontmatter jumping straight from `schema_rev:`/`project:` to `status:`,
  neither date field present anywhere in the block).
- `projects/ducktyper/sow/master/` -- a long-running chain using pre-`<STREAM>-SOW-NN-slug.md`
  filenames for much of its history. Checked directly: its true chain tail by `n:`
  (`n: 101`, the highest integer `n` in the directory -- confirmed via
  `grep -H '^n:' projects/ducktyper/sow/master/*.md | sort -t: -k3 -n | tail -1`) is
  `Master-Handover-2026-08-18-covers-v3-phase1-stream-died-mid-work.md`. Its frontmatter
  carries `created: 2026-08-18` but **no `updated:` field** -- confirmed by direct read
  of the file's own frontmatter block. This is the SAME defect as the other three files,
  not a separate one; it happens to also intersect item 2 below (the filename is
  legacy-style), but the `updated:`-missing defect is independent of the filename shape.

**Two real, complementary fixes, following an already-proven pattern in this corpus:**

### (a) A doctor/commit-check gate for missing `updated:`, teaching + gating

`RULING-325` (`org/ruling/RULING-325-requested-by-untaught-and-ungated.md`) closed the
exact same shape of defect for `requested_by:` eleven days before this charter: a field
`zeo doctor`'s write-side model required but `sow-authoring-SKILL.md` never taught and
`zeo --commit-check` never gated, so ten real files landed missing it across two
Masters in one evening -- "the signature of an untaught field, not carelessness."
`updated:` is different in one respect: it IS taught (§13 of `CLAUDE.md`, §5's dated
status header, and `sow-authoring-SKILL.md`'s frontmatter block all name it as a
required §13 field) -- so this is not RULING-325's exact "never taught" shape. It IS
the second half of RULING-325's shape: **taught, but not gated at the two checkers that
matter.** Confirmed: `zeo doctor <profrod-site-SOW-4-path>` and `zeo --commit-check` on
the same file are the tools to re-verify this against (the implementing stream should
run both, pre-fix, against the four files named above, as the regression baseline --
this charter did not run `doctor`/`--commit-check` directly against those landed files,
since they are historical and per RULING-004 §5/RULING-325 §6 not retroactively edited;
the implementing stream's own regression check is against a NEW file it deliberately
constructs missing `updated:`, the same way RULING-325 §7 prescribes).

Propose: `zeo doctor`'s `SowWriteFrontmatter` model (or whatever governs `--commit-check`'s
schema-era-gated field checks -- the implementing stream should locate the actual
enforcement point the way RULING-325 did, by reading `sow_authoring.py`'s validation
path directly rather than assuming) gains `updated:` as a required field for any
schema-era file (one declaring `schema_rev:`/`n:` at all), same era-gating RULING-325
used for `requested_by:` -- a genuinely pre-schema file is out of scope, same as every
other schema-era-gated check in this corpus. **Not retroactive**, per RULING-004 §5 /
RULING-325 §6: the four files found above are not edited to add the field after the
fact; only a chain's own NEXT rev, or a new file, carries the requirement going forward.

### (b) Should `?` fall back to `created:` when `updated:` is absent?

Cheaper, partial, and orthogonal to (a) -- worth doing as well, not instead of. Reasoning:
(a) prevents FUTURE files from landing without `updated:`; it does nothing for the files
that already have (this session found four, and `master`'s chain history likely holds
more, unaudited here -- a full corpus grep for `schema_rev:`-bearing files missing
`updated:` is left to the implementing stream, out of this charter's own scope). A
render showing `?` for a landed, historical file is not wrong, but it gives the operator
zero information -- `board_rows` already has `created:` sitting right next to `updated:`
in every entry it builds (`core.py:4869-4878` reads both `fm.get("n")` and would have
`fm.get("created")` available the same way `fm.get("updated")` is read now, though
`created` is not currently read into the row dict at all -- confirmed by reading the
full dict literal at that line range, `created` is absent from the seven keys built).
Recommend: change the passthrough default from `str(fm.get("updated", "") or "?")` to
try `updated:`, then fall back to `created:`, and only emit a bare `?` when BOTH are
absent -- cheap (one dict key added to the row-build, one `or` chain extended), strictly
additive (a file with `updated:` set renders identically to today), and it turns the
four files this session found from "opaque `?`" into "shows the file's real `created:`
date," which is more information, not a guess. This does not replace (a) -- (a) stops
the bleeding going forward; (b) makes today's corpus more legible without waiting for
every historical file to be individually corrected (which RULING-004/325 both correctly
forbid doing directly). Do both.

## Item 2 — `master`/legacy-named streams use old-style filenames, not `<STREAM>-SOW-NN-slug.md`

**Scope, measured corpus-wide, not assumed from one chain.** An initial literal-string
filename check produced heavy false positives (matching a directory's bare basename
against the filename prefix wrongly flags legitimate short-prefix conventions like
`speechbubble`'s own `sb-SOW-NN-*.md` files, where the real `sow:` field is `sb`, not
`speechbubble` -- and legitimately excludes `*-CHARTER-NN-*.md` files, a different,
correctly-separate genre from SOW). The corrected check reads each file's own `sow:`
and `n:` frontmatter fields and tests whether the filename actually contains
`SOW-<n>-` for that file's own declared `n` -- i.e. does this specific file's name
encode ITS OWN real identity number, regardless of what the stream's short-prefix
convention is. That check, run across the full `projects/*/sow/*/*.md` corpus, found
the pattern is **not confined to `master`.** Two real chains carry it:

- **`projects/ducktyper/sow/master/`** -- the true chain tail (`n: 101`, confirmed
  as described in item 1 above) is `Master-Handover-2026-08-18-covers-v3-phase1-stream-died-mid-work.md`,
  a legacy free-text name. The two revs immediately before it (`n: 99`, `n: 100`,
  `Master-Handover-2026-08-18-covers-v2-and-open-threads.md` and
  `Master-Handover-2026-08-18-covers-v3-chartered.md`) are the same shape. **This is
  the LIVE TAIL of an active chain**, not dead history -- 41 of the directory's 58
  files are non-`master-SOW-NN-slug.md`-named by a strict grep, though most of those
  are legitimate different-genre files (handover docs, doctrine drafts, delta files);
  the genuinely mis-numbered-vs-filename set (files whose own `n:` doesn't appear in
  their own filename as `SOW-<n>-`) is the three `n:99/100/101` Master-Handover files
  plus a scattering of pre-`n:`-era files this charter did not individually audit past
  confirming the live-tail three.
- **`projects/ducktyper/sow/arch-sep/`** -- 42 of 56 files are `SEAM-2-*-RevN.md`
  legacy names, carrying real `n:` values up to `n: 44` (confirmed:
  `SEAM-2-Unit0-Answered-Handover-Rev1.md` carries `n: 44`). Unlike `master`, this is
  **not the live tail**: the chain's 12 most recent files (`n: 45` through `n: 54`) are
  already conformantly named `arch-sep-SOW-NN-slug.md`, and the chain's own last word
  (`arch-sep-SOW-54-layer2-capability-manifest-slice-shipped.md`) is fully conformant.
  arch-sep already migrated its OWN naming forward at some point in its history; the 42
  legacy files are purely historical, already superseded by conformant successors.

**These are two different situations, not one problem twice.** `master`'s legacy names
are its ACTIVE face -- every new session reading the board or the chain tail meets a
free-text filename first. `arch-sep`'s legacy names are DEAD HISTORY already superseded
by a conformant tail -- a reader landing on `arch-sep-SOW-54` never needs to touch a
`SEAM-2-*` file unless they're doing archaeology.

**Does a migration tool already exist?** Yes, and it is the right tool for exactly this,
already built, not something to invent: `zeo --promote <stream-dir>` (confirmed via
`zeo help --all`: `"--promote <dir>: DRY-RUN the rename plan for one stream dir: n in
git birth order, predecessor, corpus. Writes NOTHING; refuses on any collision."`) --
distinct from `--migrate`, which the task worried might be the only option and which
does something different (`--migrate` synthesizes SCHEMA/frontmatter for pre-schema
Class-A files with no frontmatter at all; it never touches a filename). `--promote` is
filename-only, dry-run by default, and per `roles/TOOL-RUNBOOK.md`'s own description
already carries the exact safety properties a retroactive rename of historical files
needs: it renames via `git mv` (`--follow` preserves each file's birth history), it
reports but never resolves collisions, it computes and prints "CITATION IMPACT -- how
many references would go stale" BEFORE any file is touched, and "a file whose name
already grades is left alone -- cosmetic conformance does not justify touching a landed
record." Both `master`'s live-tail three and `arch-sep`'s historical 42 are exactly the
kind of target `--promote` was built for.

**The real tradeoff, presented, not resolved here:**

- **FOR migrating:** a fresh Claude or the operator reading `master`'s board row or
  chain listing meets a free-text filename with no numeric convention at the exact spot
  (the live tail) where it matters most for orientation. `--promote`'s own `legacy_name:`
  bridging (RULING-093 §4, cited in `TOOL-RUNBOOK.md`) is specifically built so citation
  breakage is not a real risk -- old names stay grep-resolvable via the field, and
  `git mv --follow` keeps blame/history intact. The tool exists, is dry-run-first, and
  the citation-impact print happens BEFORE any commit.
- **AGAINST migrating (or at minimum, for treating this cautiously):** `RULING-271`
  ("mint collisions reconcile FORWARD, never renumber" --
  `org/ruling/RULING-271-mint-collisions-reconcile-forward-never-renumber.md`) is
  adjacent doctrine worth weighing even though it is not a perfect match -- RULING-271's
  own subject is `n`-COLLISIONS (two files claiming the same identity number), not
  filename STYLE (one file's name not matching its own already-unique `n`). §5's own
  language, "a file whose name already grades is left alone -- cosmetic conformance
  does not justify touching a landed record," is `--promote`'s own stated design
  restraint and cuts the same direction: renaming 101 (`master`) or dozens (`arch-sep`)
  of historical files for pure cosmetic conformance, when nothing is actually BROKEN
  (the board still renders every row correctly regardless of filename shape -- filename
  legacy-ness is not what causes item 1's `?` defect, item 1 and item 2 are correlated
  in the `master`-n:101 file only by coincidence, not by shared cause) is exactly the
  kind of unforced, retroactive rewrite this corpus's append-don't-revert instinct
  (§5's own naming discipline, RULING-271's forward-reconciliation principle) warns
  against doing without a real, named failure driving it. The operator's own complaint
  ("looks all over the place") does not obviously distinguish "these files have
  differently-styled names" from item 1/3's more concrete, higher-value defects.

**This charter does not decide.** It hands the implementing stream: run `zeo --promote
projects/ducktyper/sow/master --apply` and `--promote projects/ducktyper/sow/arch-sep`
as **dry runs first** (writes nothing, per the tool's own contract), read the real
citation-impact count each prints, and bring that concrete number back for a ruling --
either "citation impact is low, migrate the live-tail three in `master` (leave
`arch-sep`'s already-superseded 42 alone, no reader-facing benefit)" or "citation impact
is real, grandfather both explicitly with a dated ruling naming why, so a future stream
doesn't re-raise this as a fresh finding." Either is a legitimate, complete answer; this
charter's job is presenting the fork with real numbers behind it, not picking a side.

## Item 3 — default `--board` shows every stream, including fully resting ones, with no filter and no legend

**Confirmed real, this session.** `zeo --board --help` and `zeo help --all` were both
checked directly: no filter flag of any kind exists on the board verb. The actual
implementation, `_board` in `src/zero_employee/cli.py:538-593`, builds `rows =
board_rows(files_fm)` (line 544) and prints every row unconditionally in the loop at
`cli.py:588-592` -- no status check, no flag, no truncation. `_cmd_board_alias`
(`cli.py:1431-1438`) parses `argv` for exactly one flag, `--repair`; there is no `--all`,
no `--status`, nothing. The full-corpus board this session read (confirmed via `zeo
--board` output) mixes `DESIGN`/`PROGRESS`/`RULING-REQUESTED` rows (streams that need
attention) in among `SHIPPED`/`CLOSEOUT`/`SUPERSEDED`/`VOIDED`/`STALE` rows (streams that
are fully, permanently done) with nothing distinguishing them visually -- this is the
operator's own "all over the place" complaint, root-caused: the render mixes two
fundamentally different audiences' rows (things needing eyes vs. permanent history) in
one undifferentiated table.

**The right taxonomy already exists in the codebase, twice, slightly differently, and
should be reused, not reinvented:**

1. `src/zero_employee/schemas/common.py:30-31`:
   ```python
   STATUS_WORKING = frozenset({"DRAFT", "DESIGN", "PROGRESS", "RULING-REQUESTED"})
   STATUS_RESTING = STATUS_ENUM - STATUS_WORKING
   ```
   `STATUS_RESTING` (13 total statuses minus the 4 WORKING ones) includes SHIPPED, HELD,
   BLOCKED, FINDING, CLOSEOUT, HANDOVER, SUPERSEDED, VOIDED, STALE -- 9 statuses,
   confirmed by reading the full `STATUS_ENUM` literal at `common.py:12-28`.
2. `src/zero_employee/core.py:3068-3078` independently defines `_RESTING` with the
   **identical 9-member set** (`CLOSEOUT, HANDOVER, HELD, BLOCKED, FINDING, SHIPPED,
   SUPERSEDED, VOIDED, STALE`) -- coincidentally equal, not the same object; a small,
   separately-worth-flagging consolidation opportunity (two hand-maintained sets that
   must be kept in sync by discipline, not by the type system) but not blocking for
   this charter's own scope.

**Neither of these is actually the right split for `--board`'s default, though.** The
crude WORKING/RESTING binary conflates HELD/BLOCKED (a stream paused on sequencing or
stuck on an external obstruction -- both genuinely "someone should look at this soon")
with SHIPPED/CLOSEOUT/SUPERSEDED/VOIDED/STALE (genuinely, permanently done, nothing to
do). This corpus's own `--triage` verb (`_triage`, `cli.py:343-440`) ALREADY draws
exactly this finer line, in production, today -- read directly rather than assumed:

```python
needs_master = [...]                                    # RULING-REQUESTED w/ real open Qs
paused = by_status("HELD", "HANDOVER")                   # cli.py:384
blocked = by_status("BLOCKED")                            # cli.py:385
resting = by_status("CLOSEOUT", "SHIPPED", "SUPERSEDED",
                     "VOIDED", "STALE", "FINDING")         # cli.py:387
working = by_status("DRAFT", "DESIGN", "PROGRESS")         # cli.py:388
```

`--triage`'s own final print line names the exact split needed:
`"RESTING - done, not your attention"` (`cli.py:436-439`) vs. everything above it in the
function, which is explicitly framed as needing eyes. Note `FINDING` sits in
`--triage`'s own `resting` bucket, not `paused`/`blocked` -- a verified observation with
nothing further owed is correctly "done," matching this charter's own item-3 SHIPPED-vs-
CLOSEOUT investigation below. `HANDOVER` sits in `paused`, not `resting`, in `--triage`'s
own taxonomy -- a handover is "waiting to be picked up," not permanently done, which
`STATUS_RESTING`'s cruder set gets wrong (it lumps HANDOVER in with SHIPPED/VOIDED).

**Proposed design for `zeo --board`:**

- **Default** (`zeo --board`, no flag): show `DRAFT | DESIGN | PROGRESS |
  RULING-REQUESTED` (the WORKING four) **plus** `HELD | HANDOVER | BLOCKED` --
  i.e. `--triage`'s own `working + paused + blocked` union, the "still needs eyes"
  set, reusing `--triage`'s own already-proven line rather than STATUS_WORKING/RESTING's
  cruder binary. This directly matches the operator's own implicit ask (an at-a-glance
  view of active work) and reuses taxonomy this corpus already trusts in production,
  rather than inventing a fourth status grouping.
- **`zeo --board --all`** (new flag, mirroring the existing `--repair` flag's own
  parsing shape at `cli.py:1432`): shows every row, unfiltered -- today's current
  behavior, preserved exactly, never removed. This is the "no silent caps" requirement
  this corpus's own doctrine names repeatedly (CLAUDE.md §7's SCOPE-REDUCTION
  PROHIBITION spirit, applied to information rather than scope) -- a default filter is
  only legitimate if the full view stays one flag away, never silently dropped with no
  escape hatch.
- **A one-line footer**, appended after the printed table (same place the existing
  `board written: ...` / stream-count summary lines already print, `cli.py:580-585`),
  distinguishing SHIPPED from CLOSEOUT explicitly, since those are the two RESTING
  statuses most likely to look redundant to a reader at a glance. Confirmed this
  reading against two real, directly-read examples, not asserted: `ds-6-SOW-26`
  (`status: SHIPPED`) records a real code commit
  (`zero-employee@b71d9fc631c39d4ef445af5d5286216f643e9042`), a passing test suite (609
  tests), a `make verify`-scoped gate run, and a live before/after board diff -- the
  WORK landed and was verified. `arch-sep-SOW-50` and `agent-alignment-SOW-6` (both
  `status: CLOSEOUT`) record no code commit in their own `work_repo` at all -- ledger
  claims are `state: FINDING` / `state: DONE` citing a ruling landing in a DIFFERENT
  file (`RULING-053`, `RULING-308`), and both close by returning the STREAM to
  "read-only standby" / winding it down. **Confirmed: SHIPPED means the work/code
  landed and was verified; CLOSEOUT means the STREAM itself wound down, which may
  carry zero shipped code of its own** (a stream can CLOSEOUT having only ever produced
  findings, same as `--triage`'s own placement of `FINDING` inside its `resting`
  bucket rather than treating it as a lesser SHIPPED). Propose the footer read
  approximately: `"SHIPPED = code/work landed & verified · CLOSEOUT = stream wound
  down (may carry no code of its own) · --all shows every status"` -- exact wording is
  the implementing stream's call, but the semantic distinction above is verified, not
  guessed, and should be what the footer teaches.

**What this item does not ask for:** a change to `STATUS_WORKING`/`STATUS_RESTING`'s own
definitions (they may still be the right shape for whatever they currently gate
elsewhere in the codebase -- this charter did not audit every consumer of those two
constants, only `--board`'s own filter design) or a change to `--triage`'s own output,
which already does the right thing and is the precedent, not the target.

## What this charter does NOT ask for

Does not ask the implementing stream to retroactively edit any of the historical files
named in item 1 or item 2 (RULING-004 §5 / RULING-325 §6 both forbid it). Does not
pre-decide item 2's migrate-vs-grandfather fork -- that is an explicit, reasoned
decision for the implementing stream (or a ruling, if it can't be settled without one)
to make with real `--promote` dry-run numbers in hand, not this charter's call. Does not
ask for a redesign of `STATUS_WORKING`/`STATUS_RESTING` or any of their other
consumers beyond `--board`'s own new filter. Does not charter auditing the FULL corpus
for every `updated:`-missing file beyond the four found this session -- that is real,
valuable, separately-scoped follow-up work the implementing stream may choose to do as
part of landing item 1(a)'s gate (which will surface the rest naturally, going forward,
without a manual audit).

## Channel audit

All decisions and findings this session are filed in this SOW; none sit only in chat.
Each item is backed by a direct read of the installed tool AND the repo source (found
byte-identical at the cited line numbers), cross-checked against real, named files in
the corpus rather than asserted from memory or from Master's prior characterization
alone -- the operator's original complaint, Master's investigation, and this charter's
own independent reverification are three separate passes, and this charter is the third.

— board-ux stream, 2026-08-20
