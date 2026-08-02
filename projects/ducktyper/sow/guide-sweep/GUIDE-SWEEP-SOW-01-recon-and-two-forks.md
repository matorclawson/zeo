---
sow: guide-sweep
project: ducktyper
rev: a
n: "01"
schema_rev: 13
created: 2026-07-16
updated: 2026-07-16
supersedes: none — first SOW of this stream
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-guide-sweep
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 77c98eb296cf27268fa96b521690e26a202f684d
last_head_work_repo: 4a54e67bba65f75003009fee023630adee8ed661
issue_first: true
ledger:
  - claim: guide-format-is-comic-slides-not-comic-episodes
    state: FINDING
    commit: sovereignagents-platform@4a54e67b
    check: "grep -nE '4-slide|1–8 slides|1–5 panels|split-h|trio|quad|feature|1x1|9x16|4x5' docs/COMIC_SCRIPTING_GUIDE.md → multi-panel/social-ratio/slide schema throughout; cross-read against D2 §2 canon definitions (comic slides = multi-panel 2–4 on screen, social-native short; comic episodes = full-surface single scene, 90s→10min) → the guide is COMIC SLIDES. Confirmed independently by RULING-003:19-20 ('the corpus the guide's cinematic prescriptions target … matches the comic-slides husk finding')."
  - claim: protocol-equals-is-a-live-cli-parameter-not-retired-vocabulary
    state: FINDING
    commit: sovereignagents-platform@4a54e67b
    check: "grep -n 'protocol' Makefile → 1282/1287/1292/1297 test -n $(protocol) + --protocol= flags into npm run still/render -w $(COMIC_WS) and packages/comic-slides/src/render/preflight.mjs; 1337 globs content/protocols/*.md. Run `make animated-comic-still` with no args → prints 'Usage: make animated-comic-still protocol=<slug>'. The guide's §16–17 command examples document a LIVE interface."
  - claim: nothing-but-a-model-reads-the-guide-charter-gate-rationale-falsified
    state: FINDING
    commit: sovereignagents-platform@4a54e67b
    check: "grep -rn 'COMIC_SCRIPTING_GUIDE' --include='*.ts' --include='*.mjs' --include='*.json' --include='Makefile' . --exclude-dir=node_modules → EMPTY (0 hits). The charter's 'the guide may be read by build tooling — content-collections — so the gate run is the regression check' is false; make verify cannot regress on guide content."
  - claim: no-music-bed-on-the-slides-path-fork-b-ground
    state: FINDING
    commit: sovereignagents-platform@4a54e67b
    check: "grep -rn 'pickTrack|music-bed|musicBed|bgm' packages/comic-slides/ → exactly ONE hit: packages/comic-slides/src/schemas/index.ts:418 `bgm: BgmTrackSchema.optional()`. No pickTrack, no bed, optional field. Contrast: grep -rn 'pickTrack' packages/episode-materializer/src/materialize.ts → :48 imports pickTrack from @sa/music, :352 invokes it. The automatic bed RULING-003:25-30 cites is EPISODES-ONLY."
  - claim: comic-slides-lane-is-live-despite-dead-corpus-and-empty-barrel
    state: FINDING
    commit: sovereignagents-platform@4a54e67b
    check: "wc -c packages/comic-slides/src/index.ts → 0 (the husk DuckTyper-Engine-Doctrine-v0.1.md:189 names); ls content/protocols/ → 2 files (001-memory-architecture, 999-phase0-test) matching RULING-003:19's census; YET Makefile:1282-1294 targets invoke npm run render -w $(COMIC_WS) + preflight.mjs directly, and D2a §4's router diagram routes COMIC SLIDES → slide-yaml as a live lane. Dead corpus + empty barrel ≠ dead lane."
  - claim: baseline-gate-green-before-any-edit
    state: FINDING
    commit: sovereignagents-platform@4a54e67b
    check: "cd work_worktree && make verify → '✓ verify complete: pre-push gates pass', 52 tests green, no no-unsafe-* flood. Establishes attribution: any later red is mine."
---

# SOW — GUIDE-SWEEP · Rev A — recon complete; two ruled-source forks escalated before any edit

> **Created:** 2026-07-16 · **Last-updated:** 2026-07-16 · **Status:** `RULING-REQUESTED`
> **Charter:** `sow/guide-sweep/Charter-GUIDE-SWEEP-comic-scripting-guide.md` (Master, 2026-07-14)
> **Target:** `docs/COMIC_SCRIPTING_GUIDE.md` @ `sovereignagents-platform`, 789 lines, read IN FULL this session.

**Zero bytes of the guide have been edited.** Recon is complete, the charter's five items are mapped to
`file:line` ground, three of the charter's own claims are falsified against those bytes, and two items
cannot be executed as written without violating a ruled source. This SOW asks for one ruling on both
forks together (one round-trip, not two), and states my lean on each.

---

## A. What the charter got right, and what the bytes corrected

The charter's method rule — *"the guide's actual current text may differ from every summary of it,
including this charter's: falsify the charter's cause against the bytes"* — paid for itself three times.

**F1 — `protocol=` is a LIVE CLI parameter, not retired vocabulary.** `Makefile:1282-1339` takes
`protocol=<slug>` and passes `--protocol=` into the comic-slides renderer and preflight; `image-covers-all-protocols`
globs `content/protocols/*.md`. The guide's §16–17 command examples (`:717`, `:734`, `:737`, `:740`)
are **accurate documentation of a live interface**. Item 1's purge splits: *prose format-name* "Protocol"
→ purge; *code-facing `protocol=`* → **FENCED** (renaming it is a code change; circle of control).
Purging it from the command examples would make the guide teach commands that do not exist.

**F2 — the charter's gate rationale is false.** Zero references to `COMIC_SCRIPTING_GUIDE` exist in any
`.ts`/`.mjs`/`.json`/`Makefile` in the repo. Nothing reads this guide but a model. `make verify` will still
be run (mandated §6a, cheap, proves I broke nothing else) but the ledger must NOT claim the gate verifies
guide content — that would be a real check proving something narrower than the claim, the Rev 9 ban.
The falsifiable content greps in §D are the actual verification.

**F3 — the guide is COMIC SLIDES, not comic episodes.** D1 §6(a) says *"'Protocol' as format name (interim:
comic episode, pending F5)"*. **D2 §2 supersedes this** (F5 RESOLVED, three canon names, operator-ratified).
Against D2 §2's definitions the guide is unambiguously comic slides: multi-panel layouts (`:110-126`),
1–8 slides / 1–5 panels (`:687-689`), social ratios 1x1/9x16/4x5 (`:745-749`) — vs comic episodes' full-surface
single-scene 90s→10min. **RULING-003:19-20 confirms it independently** ("the corpus the guide's cinematic
prescriptions target … matches the comic-slides husk finding"). The charter's own item 4 agrees ("lands as
the comic-slides registry entry").

> **This is the highest-value catch of the recon.** A stream following D1 §6's interim line would have
> relabeled a comic-slides document as "comic episodes" — miscategorising an entire compiler input into
> the wrong canon format, at daily-cadence propagation. **Rename target: `comic slides`.**

Confirmed as charter-accurate: item 2 (cast roles — and note the guide is already internally inconsistent,
`:213` says "The Alchemist — trickster" while `:630` already says "Teacher–Builder–Trickster loop");
item 3's R-MG1 nuance traces correctly to RULING-003:25-30 *for the episodes path* (see Fork B);
item 4's library framing traces correctly to D2 §1/§6/§11.1-2.

---

## B. FORK A (charter item 5) — "re-target to moments-format reality" collides with the slide-yaml FREEZE

**The ruled sources conflict over this document:**

1. **RULING-003:44-46** (ACTIVE, `572e304`, binds all-streams): the guide sweep *"re-targets its
   cinematic-defaults section **from the dead protocol format to moments-format reality**; the
   per-slide-type camera-default prescription retires with its format (dated valid_to, not deletion)."*
2. **D2a §6 table** (VERIFIED, provisional lifted): `Comic slides | slide-yaml (panel schema) |` **HOLD**
   *— convergence fork priced by Master after EDITORIAL-RECON; **schema frozen to bugfix-only** meanwhile.*
3. **D2a Case D:129-133:** *"whether comic slides migrate onto moments is a fork YOU price after
   EDITORIAL-RECON. Do not decree a rewrite of a working engine casually; **do not let the two schemas
   drift further apart while the fork is open**."*

The guide's §4–§18 **is** the frozen slide-yaml schema: per-slide `camera:`/`bgm:` (`:96-98`), the camera
enum with **no `hold` value** (`:134-140`), the quick-reference card (`:775-776`). "Moments-format reality"
— per-moment camera, `hold` legitimate, engine-defaulted audio — is a **different schema on a different
lane**. Writing it into this guide documents the moments engine inside a frozen comic-slides document:
canon words, wrong schema. A model fed it authors moments syntax onto the slide-yaml path, which the
Zod schema (`:679`) rejects — and that IS the two schemas drifting, the thing Case D forbids.

**My lean (RULE ON THIS):** execute the half of RULING-003 action 3 that does not collide — retire the
*prescriptions* (`:142` cinematic rule; §14's per-slide-type camera/BGM at `:636`, `:646-647`, `:657`,
`:667-668`) with dated `valid_to` markers citing RULING-003's audit (2-file corpus; the format moved out
from under the guide) — and **do NOT import moments schema or `hold` into this guide**. Instead the
`valid_to` note points at D2a Case D's open convergence fork, so the next reader knows the section is
retired-pending-a-ruling rather than replaced. The schema tables (§4–§18) stay as-is: they document the
frozen, live slide-yaml lane accurately.

**Why I am not deciding this alone:** RULING-003 binds all-streams and says "re-target to moments-format
reality" in plain words. Reading that as "retire, don't replace" is a narrowing of a ruling — Master's
call, not mine (§7 ESCALATE; no self-authorized scope reduction).

---

## C. FORK B (charter item 3) — R-MG1's "don't fight the bed" is EPISODES doctrine on a SLIDES document

**Charter item 3:** *"R-MG1 never-silent enters with the RULING-003 nuance: on the episode path the ENGINE
satisfies it (automatic music bed in materialize) — the authoring constraint is 'per-moment music:/sfx: are
overrides; do not fight the bed,' not 'you must author bgm.'"*

The charter itself says **"on the episode path."** RULING-003:25-30 names the ground:
`packages/episode-materializer/src/materialize.ts` — verified at `:48` (`import { pickTrack } from "@sa/music"`)
and `:352` (invoked). **That is the episodes path.** This guide is the slides path.

**The slides path has no bed.** `grep -rn 'pickTrack|music-bed|musicBed|bgm' packages/comic-slides/` returns
exactly one hit: `packages/comic-slides/src/schemas/index.ts:418` — `bgm: BgmTrackSchema.optional()`.
An optional field, no track picker, no automatic stage.

**The consequence if item 3 is executed as written:** slide authors are told "bgm is an override; don't
fight the bed" on a path where no bed exists and the field is optional → they stop authoring `bgm:` →
silent slide videos → **R-MG1 (never-silent, a lint failure on any video output) violated by the guide's
own instruction.** The guide would author the failure the rule exists to prevent.

**My lean (RULE ON THIS):** R-MG2 (hook-not-logo) and R-MG3 (stagger-not-simultaneous) fold in as written
— R-MG3 is even already supported by the engine's documented 5-frame auto-stagger (`:337`). **R-MG1 folds
in with the OPPOSITE nuance for this path:** *"every video render must carry audio; on the comic-slides
path there is no automatic bed — `bgm:` is optional in the schema but effectively REQUIRED for any video
render, and the render-output lint (RULING-003 action 1) will fail a silent MP4."* Slide authors must
author `bgm:`; episode authors must not fight the bed. Same rule, opposite instruction, because the two
lanes have different engines.

**Secondary finding, flagged not fixed (circle of control):** RULING-003 action 1 charters the render-output
lint to cover *"ALL render paths"*, and its Sparring amendment (`:59`) sequences the gate flip for the HUD
path only. **The comic-slides path is not named in either.** With no bed and an optional field, slides are a
silent-render risk the lint charter has not priced. Routed to Master; I do not touch it.

---

## D. The sweep design, if both forks rule my way (ready to execute; nothing pre-applied)

| # | Item | Edit | Falsifiable check |
|---|---|---|---|
| 1 | Vocabulary | "Protocol"/"protocols" as *format name* → **comic slides**; "Sovereign Agent Architectures" (`:10`) → cut, `valid_to` per D2 §2. `protocol=` in `:717`,`:734-740` **untouched + footnoted** as the live CLI param (F1). | `grep -c 'Protocol' → 0 outside valid_to markers and outside §16–17 command examples`; `grep -c 'Sovereign Agent Architectures' → 0 outside valid_to` |
| 2 | Cast | `:213` Alchemist → **Trickster** (asks the awkward questions everyone is thinking; his questions drive episodes), `valid_to`. `:211` The Automator → **The Builder** (literal execution; every edge case begins with him doing exactly what he was told). `:212` Teacher → carries the theorist lineage. Resolves the `:213`↔`:630` inconsistency. | `grep -c 'Alchemist' → 0 outside valid_to`; `grep -c 'Automator' → 0 outside valid_to`; `grep -n 'Trickster'` present at §9 |
| 3 | Lexicon rules | New authoring-constraints section: R-MG2, R-MG3, R-MG1-per-Fork-B. | `grep -n 'R-MG1\|R-MG2\|R-MG3'` → all three present with citations |
| 4 | Structure library | §14 reframed: the five-beat question arc is the ARGUMENT SPINE for **comic episodes** (D2 §6, publicly promised, not the model's to vary); comic slides are keyed by the **Format Registry** (D2 §6 first bullet); the 4-slide arc ↔ five-beat mapping table lands as **the comic-slides registry entry** — one entry in a library (D2 §1 demotes F3 to library-entry). | mapping table present at §14; `grep -n 'library\|registry entry'` present; §14's "Every protocol should follow this arc" (`:630`) gone |
| 5 | Cinematic defaults | Per Fork A ruling. | `grep -n 'valid_to'` on `:142` + §14 camera/BGM prescriptions |

**Item 4 is NOT a genuine fork** (charter escalation trigger 2 does not fire): D2 §1/§11.1 demote F3 to a
library entry and D2 §6 keys slides by content-type registry; the charter's item 4 and D2a Case D:127 both
already say "your F3 entry" / "the comic-slides registry entry". Settled — I execute it, I don't ask.

**Method locked:** guide read in full this session (789/789, `wc`-asserted) → full-file rewrite is licensed
by §4, but I will use anchored count-checked edits per section anyway (smaller blast radius, better diff);
truncation guard `wc -l` before/after in the closeout; every retirement dated `valid_to` with its ruled
citation; revision history in the guide's own header block (§5 fixed-path index exception).

---

## E. Discipline ledger (every gap a gate caught — including my own)

- **Two instrument-errors of mine, retracted.** In Message-1 I flagged (a) the SOW-authoring skill as
  STALE-at-Rev-11 and (b) the charter's "Rev 13 Fold 1" citation as forward-dated. **Both wrong.** The skill's
  header reads *"Teaches CLAUDE.md Rev 13 · synced 2026-07-14"* and canonical CLAUDE.md is Rev 13
  (DOC-DATE 2026-07-14). I misread the skill's *internal* §14 note (which still says "this skill teaches
  Rev 11, so `schema_rev: 11`") as its version header. `schema_rev: 13` is correct here. Suspecting the
  instrument is doctrine; I suspected it in the wrong direction and said so in public — recording it rather
  than burying it (SELF-CORRECTION is first-class).
- **Real finding from that error, routed to DOCS-SORT:** the skill's header (Rev 13) and its §14 body
  ("this skill teaches Rev 11") **disagree inside one fixed-name governance doc** — the §13 currency disease
  in the currency-enforcer's own output, third instance. Flagged, not fixed (not my repo, not my scope).
- **`.env` dup probe fired 4 keys** (`DATABASE_URL`, `DIRECT_URL`, `NEXT_PUBLIC_APP_URL`,
  `NEXT_PUBLIC_SUPABASE_URL`). **Not the epoch's shadow bug** — operator ruled it working-as-intended: hosted
  block (`:92-125`) + local-Supabase block (`:160-181`), last-wins means local wins in dev, by design. No edit.
  The §10 ritual's dedup rule targets *empty* shadows; all 8 values are nonzero. Recorded so the next stream
  does not "fix" it.
- **Self-lint: GREEN, with provenance.** `sow-lint@1dcebff7` (clean tree, content-addressed at run time;
  contains v1 `d4b22c8`) → `1 passed · 0 failed`, two expected pre-migration WARNs (§F-bis.3).
  Caveat recorded: `1dcebff7` was unpushed at run time (DOCS-SORT's durability tripwire, flagged §F-bis.4),
  so a fresh Claude may need it pushed before reproducing this verdict.
- **Env trap paid despite being doctrine-listed.** Block GS-SOW-24 was mangled by an unescaped `!` inside a
  double-quoted `echo` — zsh history-expanded a prior command into the string, voiding the block. §2 lists
  this trap explicitly; I read it and walked into it anyway. **FIX (friction, not resolve-harder): no `!` in
  any pasted string, including prose asides in banners** — prompt decorations were never load-bearing output.
- **Analysis-paralysis guard:** 8 read-only blocks, guard did not trip — each produced a decision or a
  falsification (F1/F2/F3, both forks, the numbering convention). This SOW is the produced artifact.
- **Numbering convention derived from bytes, not assumed:** `sow/docs-sort/` runs SOW-01→SOW-63 within its
  own dir → per-stream increment. `sow/guide-sweep/` held only the charter → **`n: 01`**. (Rulings are the
  flat repo-wide counter; SOWs are not.)
- **Second desktop.** Filed from `ENG-UK-0006`; the charter and the ruling corpus were authored on
  `rodrivera`. One-active-location rule is live for this stream from here.
- **Channel audit:** all decisions, findings, and both ruling-requests from this session are in this SOW.
  Exceptions: none. (The two retracted flags above originated in chat and are hereby durable.)

---

## F. Carry-forward (flagged, not fixed — for Master's routing)

1. **The render-output lint charter (RULING-003 action 1) does not name the comic-slides path.** No bed +
   optional `bgm:` = silent-render risk on a live lane. Its Sparring amendment sequences HUD only.
2. **`packages/comic-slides/src/index.ts` is 0 bytes** — the husk named in `DuckTyper-Engine-Doctrine-v0.1.md:189`
   and Rev-31's debt ledger. The lane runs via workspace scripts and `preflight.mjs`, bypassing the barrel.
   Recorded (dead-husk precedent: record, don't touch).
3. **`content/protocols/` naming** vs canon "comic slides" — a content-dir rename is a code/CLI change
   touching `Makefile:1337`'s glob. Out of fence; noted for whoever prices Case D's convergence fork.
4. **SOW-authoring skill's internal Rev-11/Rev-13 inconsistency** → DOCS-SORT.

### F-bis. Governance-pointer drift (four instances, one pattern — routed to DOCS-SORT + the next CLAUDE.md reviser)

The gate Rev 12 made binding on every stream cost this stream FOUR blocks to locate. None of the
failures were discipline failures; all four were **pointer** failures in the governance corpus itself.
Per Rev 13's meta-finding (an adherence failure gets a GATE or a FRICTION-FIX, never a re-statement),
each is filed with its fix, not with a resolution to try harder:

1. **`sow-lint` lives in a THIRD repo** — `/Users/riverar/repos/profrodai/sovereignagents/sow-lint` —
   named nowhere in the skill, CLAUDE.md §5's SELF-LINT rule, or the sows repo a stream files from.
   Only `RULING-007:42` ("across sows/platform/sow-lint") hints at it, in prose about push hygiene.
   **FIX:** the skill's "Before you file" section names the repo + the exact command
   (`cd ../sow-lint && uv run sow-lint --claude-md <canonical> <your-sow>`), or the sows repo carries a
   one-line pointer. Every future stream otherwise pays the same hunt.
2. **CLAUDE.md Rev 12 cites `sow-lint@9529b0f` — an unresolvable SHA.** `git cat-file -t 9529b0f` FAILS
   in both sows and platform (the repos a stream would look in), and it names the superseded Impl-B seed,
   not v1. **FIX:** dated correction to `d4b22c8` (v1) with the repo named. §SHARED-MAIN's own lesson,
   paid by the doc that teaches it.
3. **The linter enforces a field the skill does not teach.** `project:` produces
   `[project-backfill]` + `[b2-premigration]` WARNs on every new flat SOW, but `project:` appears in
   neither the skill's required-field list nor its worked example (skill teaches Rev 13). RULING-002:80-82
   confirms the field is real and its backfill routed to DOCS-SORT migration-design. This SOW files
   without it rather than inventing a value in a vocabulary never documented — WARN-to-backfill by design.
   **FIX:** skill documents `project:` when the migration lands; until then the WARN is correct and expected.
4. **`sow-lint` is a shared live repo with no one-active-location protection, and it mutated mid-verification.**
   A first lint run (GS-SOW-25) returned green from `d4b22c8` + an uncommitted `core.py` delta; three
   blocks later that delta had been committed by DOCS-SORT as `1dcebff7` and the green's provenance no
   longer existed. §9's one-active-location rule covers repos a stream WORKS; nobody wrote it for repos a
   stream merely RUNS a tool in. **FIX (proposed doctrine, adopted here unilaterally as it only tightens
   my own claim):** a lint verdict is cited as `sow-lint@<sha> + clean-tree`, both content-addressed at
   run time. A green whose instrument has no SHA is unreproducible by a fresh Claude — the SEAM failure
   wearing a tool's costume.

**The pattern, stated for Master:** three of these four sit in the artifacts that ENFORCE currency (the
skill, CLAUDE.md's own citation, the linter's field set). That is precisely the disease Rev 12's
governance-docs-FIRST fold exists to kill, recurring in the fold's own corpus. Not proposing new doctrine —
proposing that the existing fold's first sweep target its own pointers.

**Recurrence worth a rule (two actors, one session, same bug class):** this stream's self-lint caught
`n: 01` parsing to the integer `1` (quoted to `"01"` pre-file); independently, `sow-lint@1dcebff7`'s commit
message records DOCS-SORT hitting the same coercion on ruling ids ("nnn zero-padded because yaml reads 001
as int"). **FIX:** the skill states identity numbers are quoted strings in frontmatter, always.


---

## G. Resume pointer (for a fresh Claude)

**State:** recon complete, nothing edited, `status: RULING-REQUESTED` on Forks A and B.
**Your first check:** does `origin/main` on sow_repo contain `77c98eb2`? If not, this SOW never pushed.
**Worktree:** `sovereignagents-guide-sweep` @ `feat/guide-sweep`, base `4a54e67b`, provisioned through all
6 §10 steps, `make verify` **green** (baseline established pre-edit — any later red is attributable).
**On a ruling:** execute §D's table; `wc -l` before/after; `make verify`; file Rev B as a
`lifecycle: CLOSEOUT-RECORD` with the §D greps as `SHIPPED` checks — and note F2: the gate does not verify
guide content, the greps do. Do not let a green `make verify` stand in for the content checks.
**Do not:** import moments schema into this guide without Fork A ruling; write "don't fight the bed" into it
without Fork B ruling; touch `protocol=` anywhere it is a CLI parameter; touch the root `.env`.
