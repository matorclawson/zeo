---
sow: research
project: quackresearch
rev: a
n: 13
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: none
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: 9de6329
last_head_work_repo: 9de6329
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'standalone has no attribute' projects/quackresearch/sow/research/research-SOW-6-findings-lane-1-llms.md → hit at line 52"
    gate: "none — RECON finding, not a code gate; verified by direct citation re-grep, not make verify"
---

# RECON — research (quackresearch) chain archaeology (RULING-241)

**Chain read: 12 files, all to EOF this session.** No frontmatter anywhere — pre-schema
throughout. Genre-first (RULING-098): every body records work-state (a build/investigation SOW
across two revs, five lane-findings docs, a synthesis, a topology memo, a guardrail brief, a
questions doc, and a nine-interview evidence base with banked rulings) — all 12 ARE SOWs, cited
like schema-era files.

**Birth order — filenames lie, git birth-commit lies harder.** 11 of the 12 files share the
identical `git log --diff-filter=A` result — commit `10b3292` ("adding sows for the quackverse"),
a single bulk-add with zero file-level ordering signal. Only `research-SOW-11-...md` has a distinct
add commit (`97a36e9`, 2026-07-10). Filenames are equally unreliable: `research-SOW-5-...` is the
document `research-SOW-4-...-rev2-...` explicitly supersedes (SOW-4:3 "Rev 2 (supersedes the prior
QuackResearch build/investigation SOW)"), so the numerically-higher file is the numerically-lower
file's ancestor. True order, established by content cross-reference:

1. `research-SOW-5-quackresearch-build-and-investigation.md` — origin document, Act 1 (five
   investigation lanes) + Act 2 (build spec), status "🟡 PROPOSED" (SOW-5:3).
2. `research-SOW-4-...-rev2-with-operating-protocol.md` — "Rev 2 (supersedes the prior
   QuackResearch build/investigation SOW)... added PART 0" (SOW-4:3).
3. `research-SOW-10-findings-lane-5-install-packaging-config.md` — reports first; SOW-1 (next)
   presupposes it already landed.
4. `research-SOW-1-act1-execution-topology.md` — "Lane 5 (install/packaging/config) has already
   run and reported GREEN" (SOW-1:3), gives Lanes 1-4 their worktree ritual.
5. `research-SOW-6-findings-lane-1-llms.md` (Lane 1, llms)
6. `research-SOW-7-findings-lane-2-gmail.md` (Lane 2, gmail)
7. `research-SOW-8-findings-lane-3-pandoc.md` (Lane 3, pandoc)
8. `research-SOW-9-findings-lane-4-tool-authoring-and-runner.md` (Lane 4, tools+runner) —
   5,6,7,8 run in parallel per SOW-1; relative order among them is not independently
   establishable from content and is not asserted here.
9. `research-SOW-2-act1-findings-synthesis-and-unblock-path.md` — "Consolidates the five lane
   findings ... This is the artifact that turns five recons into an ordered build plan" (SOW-2:3).
10. `research-SOW-12-quack_core-fs-vision-invariants-brief.md` — restates the synthesis's Blocker 1
    and Blocker 4 as "stranded callers — proven by execution... five Claudes running the code"
    (SOW-12:56-60) and opens "THE OPEN QUESTION — sandbox shape... needs a ruling" (SOW-12:77).
11. `research-SOW-3-questions-for-chad-fs-refactor-intent.md` — Section C's three sandbox
    questions (SOW-3:25-27) are the open question from SOW-12 turned into interview questions
    ("we'll get a ruling, but want your reasoning", SOW-3:21).
12. `research-SOW-11-fs-refactor-intent-chad-interviews-rev1.md` — "Answers:
    Questions-for-Chad-fs-Refactor-Intent.md ... Informs: quack_core-fs-Vision-Invariants-Brief.md"
    (SOW-11:5-6), dated 2026-07-09, the only file with a distinct (later) add commit.

So the true sequence is **5, 4, 10, 1, 6, 7, 8, 9, 2, 12, 3, 11** — the highest-numbered file
(SOW-12) is the 10th of 12 written, and the file git dates latest (SOW-11) is also the true
chronological last, the one case where git's single differentiated signal happens to agree with
content order.

**Inbox / diary.** `zeo --inbox research`: 12 documents, 0 readable / 12 INVISIBLE (pre-schema,
not counted), 0 open / 0 answered-by-ruling / 0 resolved / 0 by-supersession. No `RULING-NNN`
string appears anywhere in any of the 12 files (grepped). `learnings/research/` does not exist on
disk (checked, absent).

## 3a. DoD as first stated, and what the last rev claims

- First stated in the origin doc: "**Goal:** build QuackResearch — the QuackTool that composes
  QuackVerse's Gmail + pandoc + LLM integrations to turn a day's AI newsletters into the JSON the
  HUD consumes" (SOW-5:3), restated identically in the superseding Rev 2 (SOW-4:5). The Act 2
  governance note sharpens the near-term DoD further: "the first HUD needs only §3's contract + one
  hand-authored `DailyHudContent` instance... define the contract and hand-author one instance in
  parallel with Act 1" (SOW-5:104, restated SOW-4:249).
- The chain's true last document, `research-SOW-11-...md`, **never mentions QuackResearch, the HUD,
  Act 2, or the hand-authored instance at all.** Grepped: `grep -n "QuackResearch\|HUD\|Act 2\|
  DailyHudContent" research-SOW-11-fs-refactor-intent-chad-interviews-rev1.md` → the only hit is an
  unrelated use of the word "shipped" inside a testing-doctrine answer (SOW-11:378, "No
  `pytest`/`inspect.stack()` in shipped code"). The DoD is not claimed met, not claimed missed —
  simply never revisited once the chain pivots (from SOW-2 onward) into the `core/fs` refactor
  sub-problem.
- No file in this stream's directory ever states the hand-authored `DailyHudContent` instance was
  produced, that Act 2 (the tool build) started, or that a first HUD shipped. Repo-wide grep outside
  this dir for `QuackResearch|quack-research|DailyHudContent` finds no continuation stream anywhere
  under `projects/` — the tool itself is unbuilt as far as any artifact in this repo shows.

## 3b. Ideas raised then dropped (grepped absent from every later rev)

- **The Path A / Path B acquire-shape decision.** Lane 2 finds `download_email` returns a file path,
  not HTML, and names two viable shapes: "Path A (default, public API)... Path B (optimization):
  call `process_message_parts` directly... reaches past the service into an ops-level function"
  (SOW-7:39-41). The synthesis carries it forward as an open choice: "§4 chooses once Blocker 4 is
  decided" (SOW-2:54). Grepped `grep -n "Path B\|process_message_parts"
  research-SOW-3-questions-for-chad-fs-refactor-intent.md research-SOW-11-fs-refactor-intent-chad-
  interviews-rev1.md research-SOW-12-quack_core-fs-vision-invariants-brief.md` → **zero hits in all
  three later documents.** The decision is never made anywhere in this chain.
- **Provisioning `ANTHROPIC_API_KEY`.** Flagged as the one remaining precondition for a live LLM
  completion at three points: "Provision `ANTHROPIC_API_KEY` via the `.env` mechanism (out of every
  lane's scope so far; needed for the first real completion)" (SOW-2:74), and Lane 1's verdict
  repeats it as a "minimal thing needed" (SOW-6:92). Grepped `grep -n "ANTHROPIC_API_KEY"
  research-SOW-3-questions-for-chad-fs-refactor-intent.md research-SOW-11-fs-refactor-intent-chad-
  interviews-rev1.md research-SOW-12-quack_core-fs-vision-invariants-brief.md` → **zero hits.** No
  later document confirms the key was ever provisioned or a live completion ever run.
- **The hand-authored first-HUD path itself** (see 3a) — raised in SOW-5/SOW-4/SOW-2/SOW-9 as the
  thing that should proceed *independent of and in parallel with* the whole fs-migration
  investigation, precisely so shipping wouldn't wait on engineering. Absent from SOW-3/SOW-11/SOW-12
  (grepped above, 3a). The chain's own stated reason this path exists — "do not let building the
  tool displace shipping the first HUD by hand" (SOW-2:83) — is exactly what appears to have
  happened: the engineering thread (fs refactor intent) is what the chain spent its last three
  documents on, and the parallel hand-authored path is never mentioned again.

## 3c. Claims asserted without a check

- **`research-SOW-11-...md`'s three "MASTER RULING" labels (R-1, R-2, R-3) are not routed
  `RULING-NNN` documents.** The text states "R-1/R-2/R-3 CLOSE the Rev1 'ruling gate' — A does not
  pause to ask; it executes these" (SOW-11:60), and each is headed literally "MASTER RULING R-1 —
  result contract." / "MASTER RULING R-2 — sandbox." / "MASTER RULING R-3 — landmines & cleanup."
  (SOW-11:50,53,56). `find . -iname "*RULING*" -path "*quackresearch*"` returns nothing, and no
  `ruling/` directory exists under `projects/quackresearch/`. These are informal in-document
  decision labels, not verified rulings from the actual ruling system — the identical pattern
  RULING-241 archaeology has already found in `projects/openclawdaily/sow/daily/` ("Master Ruling 3"
  there resolves to nothing either).
- **The banked rulings' own evidentiary ground is nine AI reconstructions, not Chad's actual
  answers.** SOW-11's provenance section states plainly: "Nine independent reconstructions of the
  December `core/fs` refactor intent, gathered by operator interview on 2026-07-09. EVERY respondent
  stated they had no original PR notes or December working memory, and reconstructed intent from
  visible code signals. Their convergence is evidence that the design is legible in the code — NOT
  proof of a remembered plan" (SOW-11:9). The document names this limitation itself, which is why it
  is not flagged as a fabrication — but the resulting "MASTER RULING" labels (3c above) rest on
  ~70-95%-confidence consensus among nine reconstructions of what a person *might* have intended, not
  on Chad's own confirmed word. SOW-3's closing meta-ask — "if there's a design note... that's worth
  more than answers to any single question above... If it exists, send it" (SOW-3:47) — is never
  confirmed answered; no design note or PR history is referenced anywhere in SOW-11.
- **Lane 3's `html_to_md` correctness claim is explicitly left UNKNOWN**, not asserted — recorded
  here only because the verdict states it plainly rather than papering over it: "the run-to-observe
  cannot be completed with artifacts kept out of the repo, so end-to-end correctness of the markdown
  output remains **UNKNOWN**" (SOW-8:77). This is the chain being honest about a gap, not a hidden
  unchecked claim — noted for completeness per 3c's instruction to record claims made without a
  check, and this is the one place the chain names its own gap outright.

## 3d. Open questions answered in prose

- **SOW-12's sandbox open question** — "Does the fs service already accept a constructor `base_dir`?
  ... implement an allowed-roots model" (SOW-12:84-85) — becomes SOW-3's Section C questions 7-9
  verbatim in spirit (SOW-3:25-27, "we'll get a ruling, but want your reasoning", SOW-3:21), and is
  answered not by a ruling but by consensus interview prose: "C7 resolve-before-check deliberate? ...
  High ~90%... Ruling: R-2" / "C8 multiple allowed-roots? ... Medium ~70-75%... Ruling: R-2" / "C9
  per-instance base_dir? ... Intended... Ruling: R-2" (SOW-11:26-28), rolled up into "MASTER RULING
  R-2 — sandbox... The model is an allowed-roots LIST (repo base + one designated external root),
  never `allow_absolute=True`... base_dir/roots are PER-INSTANCE" (SOW-11:53-54). As 3c notes, this
  is prose synthesis of reconstructed answers, not a verified Master ruling routed through the
  ruling system.
- **SOW-3's meta-ask** ("if there's a design note... send it", SOW-3:47) is answered negatively in
  prose by SOW-11's provenance line itself: "EVERY respondent stated they had no original PR notes or
  December working memory" (SOW-11:9) — i.e., no such document exists or was found; the meta-ask's
  implicit question ("is there a source of ground truth beyond code?") is answered "no" without ever
  stating that conclusion as its own line.
- **Lane 3's escalation question** — "UNKNOWN (flag for Lane 5): whether the fs service exposes a way
  to set `base_dir`... If the service already accepts a constructor `base_dir`, the cleanest fix
  needs no core change" (SOW-8:61) — is the same question SOW-12 later frames as its formal "OPEN
  QUESTION" (SOW-12:77,84), i.e. it propagates from a lane finding into the guardrail brief's headline
  unresolved item, and from there into the Chad interview (3d above) rather than ever being answered
  by directly reading the `FileSystemService` constructor.

## 3e. Blocked / held / deferred to a ruling, and whether a ruling landed

- **Blocker 1 (`core/fs` migration, shared root cause of three of four blockers)** — the synthesis's
  headline: "roughly one repair effort (finish the `core/fs` migration) unblocks LLM init, Gmail
  init, pandoc, and the runner simultaneously" (SOW-2:26), with an "ordered unblock path" naming
  `core/fs` as owner for steps 1 and 4 (SOW-2:70,73). This is explicitly deferred outside the
  research stream's own scope — "core/fs is Lane 5's submodule, not Pandoc's... a deliberate,
  cross-cutting change and belongs to a later, owned task" (SOW-8:71). **A ruling did land, in a
  different project's stream:** `projects/quackverse/sow/track-a/SOW-TrackA-core-fs-completion-Rev1.md`
  lists as its BINDING BRIEF, by explicit path, this stream's own `quack_core-fs-Vision-Invariants-
  Brief.md` (our SOW-12) plus `QuackResearch-Act1-Findings-Synthesis-and-Unblock-Path.md` (our SOW-2)
  and the Rev-2 build/investigation SOW (our SOW-4) (Track-A-Rev1:8). The zeo board shows
  `quackverse-track-A` ran 39 revs to `HANDOVER` (2026-07-11), and successor streams
  `quackverse-fs-internal`, `quackverse-fs-test-suite`, `quackverse-paths-resolution`, and
  `quackverse-mock-path-d` all show `SHIPPED` (2026-08-15/16 per `zeo --board`). **This stream's own
  chain never records that landing** — no file in `projects/quackresearch/sow/research/` cites Track
  A, confirms the fs migration completed, or resumes Act 2 once it did.
- **Blocker 4 / the sandbox open question** — deferred to Chad's intent (SOW-3) and answered only by
  the reconstructed-consensus "MASTER RULING R-2" (3c/3d above), which itself is not a routed
  `RULING-NNN`. Whether the *actual* implementation (allowed-roots, per-instance base_dir) landed is
  not verifiable from this stream's own chain; it would have landed, if at all, inside the same
  Track-A work referenced above (outside this stream's directory, not chased further here per scope).
- **`_is_file_locked` returning `False`** — the one item SOW-11 itself flags as genuinely unresolved
  and explicitly NOT closed by consensus: "ASK MASTER before touching: `_is_file_locked` returning
  False — the ONE genuinely-uncertain item (~50% split)... check callers first... flag to Master
  rather than deleting silently" (SOW-11:57). No later document in this stream's chain (there is no
  later document — SOW-11 is the chain's end) records that question being asked or answered.
