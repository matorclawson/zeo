---
sow: guide-sweep
project: ducktyper
rev: a
n: 7
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: GUIDE-SWEEP-SOW-06-selfcorrection-repo-boundary.md
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 4aa65e6
last_head_work_repo: 4aa65e6
issued_by: guide-sweep-archaeology (RULING-241 chain-archaeology program)
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'GUIDE-SWEEP is RELIEVED / CLOSED' projects/ducktyper/ruling/RULING-045-guide-sweep-relieved.md → hit at line 23"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — guide-sweep (Charter + SOW-01..06)

RULING-241 chain-archaeology program. This stream is a full-schema, 6-file SOW chain (plus its
Charter) that is nonetheless simultaneously listed as ruled-with-successors-owed and as DARK. Both
readings are correct on their own terms; the discrepancy is a **tool defect**, not a chain defect,
found and pinned to source below.

## Chain census (7 files, birth order, and the DARK/answered-by-ruling paradox)

**7 files on disk**, all read to EOF this session:
`Charter-GUIDE-SWEEP-comic-scripting-guide.md`, `GUIDE-SWEEP-SOW-01-recon-and-two-forks.md`,
`-02-closeout.md`, `-03-selfcorrection-date.md`, `-04-request-for-relief.md`, `-05-closeout.md`,
`-06-selfcorrection-repo-boundary.md`. Birth order by `created:`/first-add commit (git log
--diff-filter=A collapses to one bulk-move commit `9ea53bc` 2026-08-02 for every file in this dir —
**filenames and commit messages both lie about order here**; per-file first-add commits recovered
individually, and two of them (`1119d1d` for SOW-05, and `--follow`'s guess for SOW-05 landing on an
unrelated `sb SOW-17` message) describe a DIFFERENT stream's work because the operator batched
several streams' files into one commit — `git show --stat 1119d1d` confirms it DID add
`GUIDE-SWEEP-SOW-05-closeout.md` alongside two unrelated files, dated 2026-07-22, matching the
file's own `created:`):
1. Charter — `created: 2026-07-14`, added `a42664e` 2026-07-15
2. SOW-01 — `created: 2026-07-16`, `ddb9cc9` 2026-07-16
3. SOW-02 — frontmatter says `created: 2026-07-16` but SOW-03 proves it was actually authored
   2026-07-17 (see 3a below) — `b8c93ea` 2026-07-17
4. SOW-03 — `created: 2026-07-17`, `649d91b` 2026-07-17
5. SOW-04 — `created: 2026-07-21`, `7e0be54` 2026-07-21
6. SOW-05 — `created: 2026-07-22`, `1119d1d` 2026-07-22 (bundled commit, message is another
   stream's)
7. SOW-06 — `created: 2026-07-23`, `bd26e1c` 2026-07-23

`zeo --inbox guide-sweep`: **8 documents · 6 readable · 2 INVISIBLE (pre-schema)**. The 8 =
Charter (no frontmatter block at all — genre is a work-state-bearing document per RULING-098, but
carries none of the `sow:`/`n:`/`status:` keys) + 6 SOWs (all schema, `schema_rev` 13→16 across the
chain) + `projects/ducktyper/learnings/guide-sweep/2026-07-21-guide-sweep.md` (a YAML **list**, not
a top-level dict — `extract_frontmatter` cannot parse a list as the required mapping, so it too
reads as invisible to the same machinery that reads SOWs). 6 readable = SOW-01..06.

**The paradox, resolved by reading the tool, not guessing at it.** `zeo --triage .` reports
`UNKNOWN-rev ducktyper/guide-sweep` in the DARK bucket, while the same run's NEEDS-A-SUCCESSOR
section shows `guide-sweep SOW-1 -> RULING-065` and `guide-sweep SOW-4 -> RULING-045`. Both come
from the SAME `zeo --triage` invocation over the SAME files, but two DIFFERENT code paths:
- `sow_identity()` (`/Users/rodbot/code/zeroemployeeorg/zero-employee/src/zero_employee/core.py:3607-3616`)
  — used by `awaiting_ruling`/`needs_successor`, feeding NEEDS-A-SUCCESSOR — checks `isinstance(n,
  int)` first, but on failure **falls back to a filename regex** `SOW-(\d+)` (`core.py:3604,3615`).
  This fallback resolves `GUIDE-SWEEP-SOW-01-...md` → `1` and `...-04-...md` → `4` correctly, no
  matter what type `n:` carries in frontmatter.
- `latest_rev_of()` (`core.py:2617-2631`), used by `board_rows()` (`core.py:3552-3601`, called at
  `cli.py:252` and feeding the DARK bucket at `cli.py:266,306`) — checks `isinstance(e.get("n"),
  int)` with **no filename fallback** (`core.py:2628`: `numbered = [e for e in entries if
  isinstance(e.get("n"), int)]`). If `numbered` is empty, it returns `None`
  (`core.py:2629-2630`), and `board_rows` renders the whole stream as `status: "UNKNOWN"`
  (`core.py:3580-3587`), which `cli.py:266` buckets as DARK / `UNKNOWN-rev`.

**The trigger: every SOW in this chain quotes `n:` as a string** (`n: "01"` through `n: "06"` —
confirmed at `GUIDE-SWEEP-SOW-01-recon-and-two-forks.md:5`,
`GUIDE-SWEEP-SOW-06-selfcorrection-repo-boundary.md:4`, and all four files between), per this same
chain's OWN doctrine finding (`GUIDE-SWEEP-SOW-02-closeout.md:178-181`: "Self-lint caught `n: 01` →
int `1` pre-file (quoted to `"01"`)... **Fix: the skill states identity numbers are quoted strings,
always.**" — a finding this stream itself generated and which the org's authoring skill later
adopted). `isinstance("06", int)` is `False` in Python, so `latest_rev_of` never finds a numbered
entry for this stream and always returns `None` — **the very discipline this chain paid to
establish (quote `n:`) is what makes `board_rows`/`--triage`'s DARK bucket blind to it**, while the
filename-regex fallback used by `--inbox`/`--locate`/NEEDS-A-SUCCESSOR sees the chain fine. `zeo
--locate guide-sweep` independently confirms the chain IS fully ordered and schema-current at the
file level: `latest GUIDE-SWEEP-SOW-06-selfcorrection-repo-boundary.md / n:6 rev:a
status:CLOSEOUT` and `YOUR NEXT n: 7 supersedes: 6` — i.e. `zeo --locate` uses yet a third path
(direct filename parse) that also resolves correctly. This is a **DARK-bucket false positive**: not
a pre-schema or ungraded chain, but a fully-graded chain invisible to one specific board query
because of a type mismatch between the schema's own recommended `n:` quoting and one function's
strict-int check. Recorded for Master/DOCS-SORT routing; not fixed here (circle of control — this
seat records chains, it does not patch the triage tool).

**`guide-sweep SOW-1 -> RULING-065`, separately explained:** RULING-065 does NOT substantively
answer SOW-01's two forks — `RULING-003` does that (see 3a). RULING-065 is a later, distinct,
mechanical board-closure ruling (`projects/ducktyper/ruling/RULING-065-open-question-disposal.md`)
that disposes stale-looking open-question board rows by naming the file that actually answered them
in its own `requested_by:` field — line 39: *"guide-sweep SOW-01 (recon-and-two-forks) -
CLOSED-RULED by ducktyper/RULING-003."* So the NEEDS-A-SUCCESSOR row correctly points a reader from
SOW-01 to the ruling that formally closed the open-question ledger entry, one hop removed from the
ruling that substantively resolved the forks.

## 3a — DoD as first stated, and what the last rev claims

**First stated**, `Charter-GUIDE-SWEEP-comic-scripting-guide.md:13-17`: "The guide, updated in
place... such that a model reading it authors against current canon. One SOW records the sweep with
a ledger claim whose check is falsifiable."

**Last rev's claim**, `GUIDE-SWEEP-SOW-06-selfcorrection-repo-boundary.md:68-81` (§3, "The stream is
complete end-to-end"): the guide (`docs/COMIC_SCRIPTING_GUIDE.md`, one file, 789→966 lines across
the whole sweep, +62/-23 in the final reconciliation commit) is merged at `ducktyper@e3287b85` with
RULING-003's second-amendment items 3 and 5 certified in the merge block (citing RULING-058
amendment A1); the stream is RELIEVED by RULING-045, effective at the diary landing `28be20d`; the
chain "rests RESTING per CLAUDE.md Rev 16 s5"; `feat/guide-sweep` is named prunable
(RULING-058 A2), deletion left to the operator.

**One DoD-adjacent claim is explicitly, honestly unverified** —
`GUIDE-SWEEP-SOW-02-closeout.md:55-58`, ledger claim `a-model-reading-this-guide-authors-current-canon`,
`state: SHIPPED`, `check: "none — whether a model fed this guide actually authors conformant comic
slides is a BEHAVIORAL verdict no grep can make... First real proof: the next comic-slides script
authored against it. Flagged for operator eyes, not self-graded."` No later file in this chain
records that first script being authored or that verdict landing.

## 3b — Ideas raised and later dropped

Four items were raised, restated once, then vanish from every subsequent rev with zero later hits
(confirmed by grep across SOW-03 through SOW-06 — see checks below):

1. **The "one-active-location rule extended to repos merely RUN, not worked" proposed doctrine.**
   Raised `GUIDE-SWEEP-SOW-01-recon-and-two-forks.md:258-265` (F-bis.4, after `sow-lint` mutated
   mid-verification), restated and "adopted unilaterally" at
   `GUIDE-SWEEP-SOW-02-closeout.md:173-177` ("a lint verdict is cited as `sow-lint@<sha> +
   clean-tree`, content-addressed at run time"). **Absent** from SOW-03/04/05/06:
   `grep -n "one-active-location\|shared live repo\|mutated mid-verification"
   GUIDE-SWEEP-SOW-0[3-6]*.md` → no hits. The citation FORM (`sow-lint@sha`) continues to be used in
   this chain's own ledgers, but the doctrine proposal itself is never mentioned or routed again.
2. **`packages/comic-slides/src/index.ts` is 0 bytes (the husk).** Raised
   `GUIDE-SWEEP-SOW-01-recon-and-two-forks.md:228-230` (F.2), restated
   `GUIDE-SWEEP-SOW-02-closeout.md:204-205` ("Recorded, untouched"). **Absent** from SOW-03/04/05/06:
   `grep -n "index.ts is 0 bytes\|husk" GUIDE-SWEEP-SOW-0[3-6]*.md` → no hits.
3. **`content/protocols/` naming vs. canon "comic slides."** Raised
   `GUIDE-SWEEP-SOW-01-recon-and-two-forks.md:231-232` (F.3), restated
   `GUIDE-SWEEP-SOW-02-closeout.md:206-207` ("For whoever prices Case D's convergence fork").
   **Absent** from SOW-03/04/05/06: `grep -n "content/protocols.*naming\|Makefile:1337"
   GUIDE-SWEEP-SOW-0[3-6]*.md` → no hits.
4. **Governance-pointer-drift items 2-4** (the unresolvable `9529b0f` SHA citation in CLAUDE.md;
   `project:` undocumented in the skill; the shared-repo-mutation doctrine already counted as item
   1 above). Raised `GUIDE-SWEEP-SOW-01-recon-and-two-forks.md:248-266` (F-bis.2-4), status given
   at `GUIDE-SWEEP-SOW-02-closeout.md:198-203` ("one item now RESOLVED, three stand"). **Absent**
   from SOW-03/04/05/06: `grep -n "F-bis\|9529b0f\|d4b22c8" GUIDE-SWEEP-SOW-0[3-6]*.md` → no hits
   (SOW-06's own new `sow-lint` mechanization proposal at `:64-66` is unrelated — a fresh finding
   about `work_repo` validation, not a carry of these four).

**Not dropped — resolved, for contrast:** the render-output-lint-for-slides concern (Rev A §F.1) is
explicitly closed, not silently dropped:
`GUIDE-SWEEP-SOW-02-closeout.md:208-209`, "Rev A §F.1 is CLOSED by the second amendment: no slides
lint coverage needed unless the held video variant revives, priced then." Likewise SOW-03's
date-gate proposal is tracked to acceptance: `GUIDE-SWEEP-SOW-04-request-for-relief.md:75`, "the
date-gate, endorsed MASTER-SOW-04 s2."

## 3c — Claims asserted without a check

- `GUIDE-SWEEP-SOW-02-closeout.md:55-58` — see 3a: the compiler-input-works claim, SHIPPED with an
  explicit `check: "none"` admission. Honestly flagged per the schema's own escape hatch, not a
  silent gap — recorded here because it is the chain's one behavioral claim still standing
  unverified at the terminal rev.
- `GUIDE-SWEEP-SOW-05-closeout.md:66-75` — the "finding" that a Master relay cited
  `RULING-050-terminal-state.md` as the authority for this closeout's own shape. SOW-05 itself
  checked this (`ls` → no such file; `ls-tree origin/main` → empty) and refused to cite it — an
  honestly-flagged absence, not an unchecked claim, but **this recon independently re-verified it**:
  `find projects/ducktyper/ruling -iname 'RULING-050*'` → `RULING-050-font-fork-heavy-is-700.md`,
  an unrelated font ruling. No `RULING-050-terminal-state` has ever existed under that name in this
  repo; SOW-05's refusal to cite it was correct and remains correct today.

## 3d — Open questions answered in prose

**None found.** `grep -n '?' GUIDE-SWEEP-SOW-0*.md` returns only rhetorical/labelling uses (a
"which format is this?" guide box, "did this push land?" resume-pointer checks) — no case of the
chain posing a substantive open question and then answering it itself in prose without a ruling.
The two genuine forks this chain raised (Fork A: moments-schema retarget vs. slide-yaml freeze;
Fork B: R-MG1's "don't fight the bed" on a slides document with no bed) were both correctly
escalated (`GUIDE-SWEEP-SOW-01-recon-and-two-forks.md:126-128` and `:159-162`) and both answered by a
landed ruling, not self-resolved — `RULING-003:117` ("GUIDE-SWEEP ITEM 3, UPDATED... valid_to")
plus its second amendment (RULING-015), confirmed executed at
`GUIDE-SWEEP-SOW-02-closeout.md:31-38`.

## 3e — Blocked / held / deferred to a ruling, and disposition

- **Fork A** (moments-schema retarget collides with the D2a slide-yaml freeze) — deferred to a
  ruling at `GUIDE-SWEEP-SOW-01-recon-and-two-forks.md:126-128`. **Landed:** `RULING-003` (Forks
  A+B, `aca5a2e`), executed `GUIDE-SWEEP-SOW-02-closeout.md:31-34`.
- **Fork B** (R-MG1 nuance is episodes-only doctrine misapplied to a slides document) — deferred at
  `:159-162`. **Landed:** `RULING-003` + its second amendment (RULING-015, ratifying the
  stills-carousel finding), executed `GUIDE-SWEEP-SOW-02-closeout.md:35-38`.
- **The stop/relief decision** — SOW-04 explicitly refuses to self-declare closure and escalates
  ("I do not get to declare myself done," `GUIDE-SWEEP-SOW-04-request-for-relief.md:39-42`).
  **Landed:** `RULING-045` (`projects/ducktyper/ruling/RULING-045-guide-sweep-relieved.md:22-23`,
  "RELIEVED, effective upon the diary landing").
- **The `feat/guide-sweep` branch merge**, carrying the items-3-and-5 re-certification — ruled to
  the merging Master, not this stream, at `RULING-031` step 3
  (`projects/ducktyper/ruling/RULING-031-merge-queue-live-serialization.md:57`, "feat/guide-sweep.
  Two commits. Content note, not a merge gate: the stream's next..."). **Landed:** merged at
  `ducktyper@e3287b85`, certified in `RULING-058` Amendment A1
  (`projects/ducktyper/ruling/RULING-058-merge-session-opens.md:18,29,83` — "e3287b85 guide-sweep
  certified" in the final six-commit queue).
- **RULING-058 A3's "every merged stream re-bases and re-proves" freshen directive** — this stream's
  disposition, self-recorded at `GUIDE-SWEEP-SOW-06-selfcorrection-repo-boundary.md:78-81`:
  worktreeless (branch already merged, no worktree exists to re-verify in) and closed, states so and
  skips per A3's own clause. Confirmed against `RULING-058-merge-session-opens.md:67`
  ("post-merge, every stream re-bases and re-proves").

All five deferrals in this chain landed a ruling; none is still open.
