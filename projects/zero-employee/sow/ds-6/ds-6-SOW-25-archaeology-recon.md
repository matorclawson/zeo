---
sow: ds-6
project: zero-employee
n: 25
rev: a
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 24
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
last_head_sow_repo: df8832f
last_head_work_repo: df8832f
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'check_rev.*DOES NOT EXIST' ds-6-SOW-02-migrate-shipped.md → hit at line 142"
---

# ds-6-SOW-25 — chain archaeology: what the `ds-6` (TOOLSMITH) chain contains

Tier-2 archaeology pass (RULING-241): `ds-6` is already board-visible (`zeo --board` shows
`zero-employee ds-6 24 CLOSEOUT 2026-08-08`), so this is RECON-ONLY — no stub, no status
change to any existing file, ever. This SOW records what the chain contains; it does not
judge or rule on any of it.

## 0 — ORIENT: birth order, read to EOF

27 files, birth order established per-file via `git log --diff-filter=A --follow --format='%h
%ad %s' --date=short -- <file>` (author date; see the note on `ds-6-SOW-06-...-findings.md`
below, whose *committer* date diverges sharply from its author date — exactly the
filenames-and-rev-letters-lie trap this program's own charter warns about). All 27 read to
EOF, oldest first:

1. `DS6-CHARTER-02-build-migrate-first.md` (2026-07-22, `ad07dae`)
2. `ds-6-SOW-01-reception-and-migrate-design.md` (2026-07-23, `9e19f95`)
3. `ds-6-SOW-02-migrate-shipped.md` (2026-07-23, `2079e61`)
4. `ds-6-SOW-03-triage-shipped.md` (2026-07-23, `9f52ab2`)
5. `ds-6-SOW-04-the-promote-build.md` (2026-08-02, `9b6f37e`)
6. `ds-6-SOW-05-ghost-gate-at-commit.md` (2026-08-05, `ae1df88`)
7. `ds-6-SOW-06-ghost-gate-wired-and-findings.md` (author date 2026-08-07 02:32:11 `f4508be`
   — **but committer date 2026-08-09 15:30:26**, two days after every other file in this
   chain including SOW-24; the file's own body explains why: it records a HANDOVER at a host
   migration and was re-committed later without its author date changing. Filenames/rev
   letters lie about order (`rev: f` looks late); birth order by author-date places it here,
   immediately before its SHIPPED successor same-day)
8. `ds-6-SOW-06-ghost-gate-wired-and-proven.md` (2026-08-07 17:28:50, `712e9e3`)
9. `ds-6-SOW-07-genre-visibility-shipped.md` (2026-08-07 18:50:28, `4015c66`)
10. `DS6-CHARTER-03-the-unbuilt-rulings-register.md` (2026-08-07 20:08:43, `c5c7291`)
11. `ds-6-SOW-08-board-honours-resolved-by.md` (2026-08-07 20:19:41, `d698cb4`)
12. `ds-6-SOW-09-stream-index-and-receipts-mechanism-shipped.md` (2026-08-07 20:32:45, `b10a431`)
13. `ds-6-SOW-10-stream-index-md-landed-shipped.md` (2026-08-07 20:33:32, `0ce1260`)
14. `ds-6-SOW-11-doctrine-instrument-hardcodes-shipped.md` (2026-08-07 20:49:05, `1e0c239`)
15. `ds-6-SOW-12-resync-check-directory-aware-shipped.md` (2026-08-07 20:49:49, `3efa6fb`)
16. `ds-6-SOW-13-stop-hook-tokens-shipped.md` (2026-08-07 20:55:24, `7b26f96`)
17. `ds-6-SOW-14-item-4-split-recommended-handover.md` (2026-08-07 20:57:59, `540c56d`)
18. `ds-6-SOW-15-ruling216-detect-survive-mint-mechanism.md` (2026-08-07 21:37:19, `7e1dea9`)
19. `ds-6-SOW-16-ruling216-hooks-and-first-ruling-index.md` (2026-08-07 21:37:19, `7e1dea9` —
    same commit as SOW-15, filed together per its own §0)
20. `ds-6-SOW-17-two-branches-reresolved-onto-216-plus-two-real-bugs.md` (2026-08-07 22:05:47, `d0e5b8f`)
21. `ds-6-SOW-18-phantom-tombstone-a-third-defect-in-the-same-file.md` (2026-08-07 22:11:35, `1252640`)
22. `ds-6-SOW-19-ruling218-the-airgap-was-in-the-toolchain.md` (2026-08-07 22:33:35, `830e356`)
23. `ds-6-SOW-20-ruling220-instrument-names-its-state-plus-digest.md` (2026-08-07 22:55:37, `8d19efb`)
24. `ds-6-SOW-21-ruling220-a1-mint-value-honesty.md` (2026-08-07 23:08:18, `bd5d6c3`)
25. `ds-6-SOW-22-ruling220-a1-already-landed-verified-not-rebuilt.md` (2026-08-07 23:17:26, `d0891f7`)
26. `ds-6-SOW-23-taxonomy-and-handshake-mutations-shipped.md` (2026-08-08 01:19:41, `b976970`)
27. `ds-6-SOW-24-tools-resync-upgrade.md` (2026-08-08 02:25:08, `6fbd8a1`)

**What `ds-6` is** (verified from SOW-01, not assumed from the name): the TOOLSMITH stream —
docs-sort's successor, builds `sow-lint`/`zeo` and its siblings, seated per `DS6-CHARTER-02`
§0. `work_repo` is **not constant** across the chain: it is `sow-lint` (a real sibling repo,
package name `zero-employee`, confirmed live at `/Users/rodbot/code/zeroemployeeorg/sow-lint`,
`pyproject.toml:1 name = "zero-employee"`) for tool-code SOWs, and `same-as-sow_repo` (`org`)
for SOWs that land a generated artifact or edit org-repo files directly — declared per-SOW,
never fixed. `sow_repo`/`work_worktree` paths also migrate mid-chain: `ENG-UK-0006` /
`/Users/riverar/repos/profrodai/...` (SOW-01 through SOW-05) → `matormini-01` /
`/Users/rodbot/code/sovereignagents/...` (SOW-06-proven onward) → this recon's own host,
`/Users/rodbot/code/zeroemployeeorg/org` (the `governance-layer`→`zero-employee` project
rename, `c245a51`, 2026-08-09 — after the chain's own last content commit).

## A — DoD as first stated vs. what the last rev claims

**First stated**, `DS6-CHARTER-02-build-migrate-first.md:28` (queue item 1): *"sow-lint --migrate
<file> [--model <tag>] - THE GENERATOR... THIS SHIPS BEFORE ANYTHING."* Echoed at
`ds-6-SOW-01-reception-and-migrate-design.md:31`: *"The center — the GENERATOR half of the
migration engine, never built — fills here."* The DoD was: build the migration engine's
missing GENERATOR half, then `--promote`, `OPEN-TAIL`, `--next-ruling`, and a register (a)-(i)
(`DS6-CHARTER-02:38-45`).

**What the last rev claims**, `ds-6-SOW-24-tools-resync-upgrade.md:13` (`done_when`): *"make
verify passes and --resync-check identifies tool drift between profrodai and
sovereignagents."* This is a narrow, unrelated task — syncing tool/role files between two
sibling corpora — with no reference anywhere in SOW-24 to `--migrate`, `--promote`, batch
mode, or the original charter's register.

**The DoD moved twice, not once.** `--migrate` v1 SHIPPED for Class-A files at
`ds-6-SOW-02-migrate-shipped.md` (`ledger: migrate-generator-ships-class-A-only, SHIPPED`),
but the same SOW's own fork (§B) measured the Class-A corpus at **0 PASS** against the live
gate, blocked entirely by filename properties `--migrate` cannot fix
(`ds-6-SOW-02-migrate-shipped.md:73-77`). `--promote` (the fix) shipped at
`ds-6-SOW-04-the-promote-build.md`. From there the chain's own DoD silently pivoted: no SOW
after `ds-6-SOW-04` ever again states "build the migration engine" as its goal. `DS6-CHARTER-03`
(2026-08-07) replaces the original charter's register wholesale with six unrelated items
(ghost-gate, genre-visibility, stream-index, resolved_by-lint, resync-check, Stop-hook tokens)
and never mentions `--migrate`/batch-mode/the original register (a)-(i)
(`DS6-CHARTER-03-the-unbuilt-rulings-register.md:37-77`). SOW-23/24 pivot a third time, to
role-taxonomy renames (RULING-223/224) and tool-drift sync (an operator-issued charter
transcribed inline, not filed as a SOW-authored design). The chain's own tail never states
whether the original migration-engine DoD was ever formally closed, superseded, or abandoned
by a ruling — it simply stopped being mentioned.

## B — Ideas raised then dropped (the chain never carries them forward)

For each: where it last appears, where it goes silent, and whether any ruling picked it up
(`grep -rli <phrase> ruling/*.md projects/*/ruling/*.md`).

1. **`check_rev` does not exist** (the chain law, RULING-041 s3, runs integer `rev:`; nothing
   grades it). Raised `ds-6-SOW-02-migrate-shipped.md:142` ("`check_rev` DOES NOT EXIST"),
   restated `ds-6-SOW-03-triage-shipped.md:116-117` and listed in that SOW's own defect
   register at `:143`. **Absent from every later rev** — `grep -rn check_rev
   projects/zero-employee/sow/ds-6/*.md` returns only these three hits, all in SOW-02/SOW-03.
   `grep -rli check_rev ruling/*.md` returns nothing. Never picked up by a ruling, never
   mentioned again in this chain (SOW-04 through SOW-24 silent on it) — including by `ds-6`
   itself, the seat that owns the linter.

2. **Batch mode for `--migrate`.** Named as queue item in `DS6-CHARTER-02:36-37` and
   `ds-6-SOW-01-reception-and-migrate-design.md:91-93` ("transactional per RULING-026 s1...
   its own SOW when built"). `ds-6-SOW-02-migrate-shipped.md:159-162`: "BATCH MODE IS NOT
   BUILT — v1 is single-file... archive-arch's batch-ready flag is therefore NOT raised."
   Restated `ds-6-SOW-03-triage-shipped.md:110-113,131-135`. **Last appears in SOW-03; never
   mentioned again in this chain.** Not a silent drop, though: `grep -rli "batch driver"
   ruling/RULING-201-pipeline-seat.md` hits — `ruling/RULING-201-pipeline-seat.md:42`
   (created 2026-08-02, same day as SOW-04): *"archive-arch AUTHOR is hereby the BUILDER of
   the migration pipeline — the batch driver..."* The batch-mode item was **reassigned away
   from `ds-6` to `archive-arch`**, not built by this stream and not re-litigated by it.

3. **`--next-ruling`, `OPEN-TAIL` + untracked-SOW detection, and the register (a)-(i)**
   (`DS6-CHARTER-02:40-45`, items 3-5). Carried forward as "next" at
   `ds-6-SOW-02-migrate-shipped.md:154-158` and `ds-6-SOW-03-triage-shipped.md:127-136`
   ("Next per DS6-CHARTER-02 as amended... --promote... then OPEN-TAIL + untracked-SOW,
   --next-ruling, the register"). Still named as unbuilt at
   `ds-6-SOW-04-the-promote-build.md:126-128`: *"STILL UNBUILT from the charter:
   `--next-ruling`, the register, the enforcement checks + hook wiring (RULING-077), and
   RULING-078's AUTOMATIC inbox delivery."* **Absent from SOW-05 onward** — `grep -ln
   "next-ruling\|OPEN-TAIL\|untracked-SOW" projects/zero-employee/sow/ds-6/*.md` returns only
   `DS6-CHARTER-02`, SOW-02, SOW-03, SOW-04. `DS6-CHARTER-03` (2026-08-07) supersedes the
   entire original register with a different six-item list that never re-names these three
   items. No ruling picked them up by name (RULING-077/078, which originally armed
   `--next-ruling`'s enforcement checks, are never cited again in this chain after SOW-04).
   Whether `--mint`'s race-aware minting (`ds-6-SOW-15`) supersedes `--next-ruling`'s original
   purpose is not stated anywhere in the chain — the chain simply stops naming the item.

4. **`check_resolved_by`'s `ruling`-kind status-blindness** — a `resolved_by: "ruling:
   RULING-025"` resolves `True` even if RULING-025 is `status: SUPERSEDED`, because the
   checker only confirms the file exists, never reads its `status:`. Raised
   `ds-6-SOW-08-board-honours-resolved-by.md:261-269` ("Flagged for Master/a future ds-6 item,
   not fixed here"). **Never mentioned again** through SOW-24. Not found in any ruling
   (`grep -rli "ruling.*status.*blind\|superseded.*resolved_by" ruling/*.md` — no hit on this
   specific gap).

5. **RULING-200 §4 Check A** (a bare, unscoped ruling citation with multiple landed occupants
   should WARN, naming both candidates). Commissioned by RULING-200 §4 alongside Check B (the
   below-org-band error, which SOW-15 *did* ship). Named as explicit restaufwand at
   `ds-6-SOW-15-ruling216-detect-survive-mint-mechanism.md` frontmatter (`restaufwand:` field)
   and body §6: *"RULING-200 s4 Check A (bare-citation ambiguity WARN) — restaufwand, see
   frontmatter."* **Absent from SOW-16 through SOW-24** — never built, never re-raised, never
   ruled on again within this chain.

6. **`folds_into` doctrine-text updates** — RULING-208 names `claude-md/CLAUDE.md`,
   `roles/BOOT-MASTER.md`, `roles/BOOT-LITTLE-CLAUDE.md`, `authoring/ruling-authoring-SKILL.md`,
   `roles/TOOL-RUNBOOK.md`; RULING-214 names two authoring skills. Raised
   `ds-6-SOW-09-stream-index-and-receipts-mechanism-shipped.md:110-116` ("**`folds_into` doc
   updates are NOT made**... TOOLSMITH's charter... says I build `sow-lint`... I did not judge
   doctrine-text ratification to be in that scope"), restated as still-open restaufwand at
   `ds-6-SOW-14-item-4-split-recommended-handover.md:94-96`. **Absent from SOW-15 onward.**
   Note the false-friend: `ds-6-SOW-23-taxonomy-and-handshake-mutations-shipped.md` DOES
   `git mv roles/BOOT-LITTLE-CLAUDE.md roles/BOOT-SUBAGENT.md` (line 38) — but that is a
   RULING-223/224 taxonomy rename, unrelated to the RULING-208/214 `folds_into` CONTENT
   updates (the doctrine-text ratification the earlier SOWs deferred). The two are easily
   conflated by filename; the chain itself never states whether the folds_into content-update
   obligation was ever discharged.

7. **The 104-row `resolved-by-missing-citation` historic backfill.** Measured (not built) at
   `ds-6-SOW-09-stream-index-and-receipts-mechanism-shipped.md:37` (ledger check) and named as
   "Master's act... not scheduled, not done" at `ds-6-SOW-14-...:92-93`. **Absent from SOW-15
   onward** — never re-measured, never confirmed done, in this chain.

8. **`ds-6/commit-check-fixtures` (sow-lint@710adf5).** Committed and pushed at
   `ds-6-SOW-06-ghost-gate-wired-and-proven.md:96-97`; confirmed still not an ancestor of
   `main` at `ds-6-SOW-07-genre-visibility-shipped.md:217-223` and again at
   `ds-6-SOW-08-board-honours-resolved-by.md` (body, "Confirmed before touching anything");
   confirmed **still unmerged, and named a "third unmerged branch"** at
   `ds-6-SOW-19-ruling218-the-airgap-was-in-the-toolchain.md:56`, where a spawn message's claim
   that it "is already merged" is directly falsified against the tool. **Absent from SOW-20
   through SOW-24** — the chain never states whether this branch was ever merged or pruned;
   its last recorded state is "unmerged."

## C — Claims asserted without a check

The chain is unusually rigorous through SOW-01–SOW-22: nearly every `state: SHIPPED` ledger
entry carries a `check:` with a real, runnable command and its actual output (test counts,
`grep -n` hits, live corpus reads). **That discipline breaks at the tail:**

- `ds-6-SOW-23-taxonomy-and-handshake-mutations-shipped.md:24`: `check: "git status in roles/
  shows BOOT-SUBAGENT.md exists, BOOT-LITTLE-CLAUDE.md moved, and 'little Claude' worker
  references scrubbed"` — describes what a command *would* show, but pastes no actual `git
  status` output, no `grep -c` count of remaining "little Claude" references. Same shape at
  `:28` for the handshake-header claim.
- `ds-6-SOW-24-tools-resync-upgrade.md:19`: `check: "make verify"` — a bare command name, no
  output, no pass count. Per CLAUDE.md §14, "a SHIPPED claim with an **empty** check fails the
  lint" and a check that names a command without showing what it proved is exactly the
  presence-not-behavior gap the keystone rule exists to catch; this one names the command but
  shows no result at all.
- Both `ds-6-SOW-23` and `ds-6-SOW-24` also **drop the full §15 identity block** every prior
  rev (SOW-01 through SOW-22) carried: no `work_repo`, `work_worktree`, `last_host`,
  `last_head_sow_repo`, `last_head_work_repo`, or `seat:` field in either file — a schema
  regression at the chain's own resting tail, unremarked in either SOW's own body.

## D — Open questions answered in prose

1. **Question**, `ds-6-SOW-01-reception-and-migrate-design.md:100`: *"If check_n rejects
   `DS6-…` against `sow: ds-6`, that is a real charter/tool seam and I conform the filename to
   what the grader wants... Either way the instrument decides, not me."* **Answered**,
   `ds-6-SOW-02-migrate-shipped.md:147-150`: *"check_n's stream match is case-insensitive but
   hyphen-SENSITIVE — `DS6` vs `ds-6` is not a case difference. The charter spelled
   `DS6-SOW-<NN>`, the grader wants `ds-6-SOW-<NN>`. I conformed the file (RULING-061 s1
   ratified)..."*

2. **Question**, `ds-6-SOW-02-migrate-shipped.md:94`: *"1. 313 files never carried an `n:`. An
   identity number must be ASSIGNED, not derived. Who assigns — `--migrate` or `--promote`?
   Unruled."* **Answered by construction**, `ds-6-SOW-04-the-promote-build.md:52`: `--promote`
   ships with "plan + apply: birth-order n, collision reassignment, predecessor chain, corpus,
   legacy_name, git-mv rename" — `--promote` assigns `n`, not `--migrate`. No ruling is cited
   for this; it is settled by which tool got built, not by an explicit ruling answering the
   question asked.

3. **Caveat named, resolution answered by a ruling, not this chain's own prose.**
   `ds-6-SOW-04-the-promote-build.md:108-113` (§E): *"`n-collision`'s scope change makes the
   grader MORE PERMISSIVE... IF EITHER RULING ACTUALLY INTENDED PER-PROJECT n UNIQUENESS, THIS
   IS WRONG and the tests encode the misreading. A Master should read SOW-52 and SOW-53 to EOF
   and confirm or reverse."* Answered, same day, by `ruling/RULING-100-proxy-audit.md:32-34`:
   *"THE SEAT THAT MISSED IT IS THIS ONE. GM-DS6-179 changed n-collision's scope citing that
   docstring, flagged the risk in DS6-SOW-04 sE, and asked for this read — which is the only
   reason it surfaced... the n-collision behaviour is RATIFIED here on its merits"* (per
   RULING-100's own title line 3). This is the one item in this section where the chain's own
   flagged uncertainty was closed by a ruling rather than by a later SOW's silent prose.

## E — Blocked / held / deferred, and whether a ruling landed

- **`zeo --session <name>`** (item 4's second half). SPLIT RECOMMENDED at
  `ds-6-SOW-14-item-4-split-recommended-handover.md` ("this session is already long enough
  that rushing it now risks exactly the shallow, unverified pass the other five items were
  built to avoid... §7's SCOPE-REDUCTION PROHIBITION... a cut-line, for whoever picks this
  chain up next"). Deferred again at `ds-6-SOW-20-ruling220-instrument-names-its-state-plus-
  digest.md:118-124`: "**`--session` is not built**... SPLIT RECOMMENDED, cut line stated:
  `--digest` ships now; `--session` waits for a fresh, unrushed session of its own." `grep -rli
  "zeo --session\|session launcher" ruling/*.md` returns nothing — **no ruling has landed on
  this item**; it remains open at the chain's own tail (never mentioned again SOW-21 through
  SOW-24).

- **`ds-6/resync-check-directory-aware` and `ds-6/ruling-214-index-and-receipts`** (the
  original, pre-fix `sow-lint` branches, superseded by their own `-v2` successors). Named at
  `ds-6-SOW-19-ruling218-the-airgap-was-in-the-toolchain.md:126-128`: *"they are stale,
  pre-fix duplicates... `git rebase` and `git merge` are both mechanically denied to this
  seat... I am reporting the measurement... and leaving the actual merge/prune decision to
  Master, per the ESCALATE strategy."* This is a textbook ESCALATE (§7): the seat named the
  finding and stopped, rather than self-authorizing a prune. Nothing in this chain confirms
  whether Master ever pruned or merged them; SOW-20 onward never revisits it.

- **RULING-212's `--derive-schema-rev` verb and `check_schema_rev`'s unimplemented
  era-awareness.** Named `ds-6-SOW-07-genre-visibility-shipped.md:178-200` (§F): explicitly
  "not commissioned in this SOW," recorded per RULING-212 s5's own instruction ("record it...
  do NOT fix it in this slice"). **Never appears again** in this chain (SOW-08 through SOW-24
  silent). RULING-212 itself is not re-cited by `ds-6` after SOW-07.

- **The SOW-02 fork** ("THE CLASS-A CORPUS CANNOT REACH GREEN, AND --migrate CANNOT FIX IT" —
  `ds-6-SOW-02-migrate-shipped.md:69`), filed as a ruling-request inside a `SHIPPED` SOW. The
  same SOW-03 notes this makes the fork **invisible to the board**
  (`ds-6-SOW-03-triage-shipped.md:118-124`: "a fork filed in a SHIPPED SOW is INVISIBLE to the
  board... My SOW-02 fork (the filename catch-22) is currently invisible by this mechanism.").
  The underlying work (migration/batch) was reassigned to `archive-arch` via
  `ruling/RULING-201-pipeline-seat.md` (see B.2 above) — but RULING-201 does not cite SOW-02 or
  SOW-03 by name, so whether it was written *in answer to* this fork or independently of it is
  not established by the chain's own bytes.

DS6-ARCHAEOLOGY-RECON-25
