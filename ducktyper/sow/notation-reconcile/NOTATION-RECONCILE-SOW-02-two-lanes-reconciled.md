---
sow: notation-reconcile
project: ducktyper
rev: b
n: 2
schema_rev: 12
created: 2026-07-14
updated: 2026-07-14
supersedes: a
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-platform
branch: read-only-recon-no-branch
last_host: riverar
last_head_sow_repo: f068bdb
last_head_work_repo: 0ea08294
issue_first: true
# FINDING. Resolves the same-files-but-not-patch-equivalent puzzle between phase-sp
# (spoken-form, merged) and ls-notation (held/ls-notation, unmerged). Byte-grounded
# verdict: ls-notation's notation engine reached origin/main via the SQUASH commit
# sovereignagents-platform@aaffb5cd ("squashed from feat/ls-notation", committed
# 2026-06-18, is-ancestor of origin/main). A squash destroys per-commit patch-ids, so
# git cherry correctly marks 376d05de/56b0f8d2/da9191aa as NOT-present while their
# content sits on main BYTE-IDENTICAL (3-file diff EMPTY). held/ls-notation therefore
# holds NO unique notation content; its full-tree "+34840" vs main is stale-fork drift
# (main advanced 4 weeks: sow relocation, font vault, refactors), reviving it regresses.
# The two lanes are PARALLEL takes in DIFFERENT files, both on main: phase-sp's
# verbalizer + 05.55 guard (episode-materializer, wired + live) and ls-notation's
# LaTeX->speech table (narrative-author, present but no pipeline consumer found).
# Recommendation to Master: RETIRE-REDUNDANT. Corrects ls-notation SOW-01 §C
# ("aaffb5cd unreachable / sole custodian") — falsified by content-on-main. Read-only.
ledger:
  - claim: "two-lanes-reconciled-via-squash — ls-notation's notation engine is on origin/main via the squash sovereignagents-platform@aaffb5cd; the 'not patch-equivalent' verdict is the squash signature (patch-ids destroyed), not content-absence; the two notation lanes are parallel, both landed on main in different packages"
    state: FINDING
    commit: sovereignagents-platform@aaffb5cd
    check: "git -C <platform> merge-base --is-ancestor aaffb5cd origin/main -> rc 0 (aaffb5cd IS on main); git -C <platform> show -s --format=%ci aaffb5cd -> 2026-06-18 (4wk before ls-notation SOW-01); git -C <platform> cherry -v origin/main held/ls-notation -> 376d05de/56b0f8d2/da9191aa marked '+' = squash destroyed patch-ids; aaffb5cd message literally reads 'squashed from feat/ls-notation'"
    gate: "none — read-only provenance recon; the is-ancestor + squash-message + cherry together ARE the falsifiable proof"
  - claim: "held-holds-nothing-unique — the notation source files are byte-identical between origin/main and held/ls-notation; the branch's apparent '+34840 insertions' full-tree is stale-fork drift the WRONG direction (main-only content held lacks), not unique coverage"
    state: FINDING
    commit: sovereignagents-platform@aaffb5cd
    check: "git -C <platform> diff --stat origin/main held/ls-notation -- packages/narrative-author/src/notation-speech.ts packages/narrative-author/src/notation.ts packages/narrative-author/src/rederive.ts -> EMPTY (byte-identical); the full-tree diff's '+' lines (SOW-Historic.md +11036, font *.ttf Bin 0->N, relocated sow/ tree) are on-main-not-held, i.e. main moved PAST held; sign confirmed against hud-suggest.ts (proven main-only via commit 881970e0) showing as '-'"
    gate: "none — read-only byte-diff; the empty 3-file diff IS the proof of identity"
  - claim: "notation-table-present-but-unwired-yet-problem-solved — deriveMoments is wired on main (brief-to-episode.ts:86); the LaTeX->speech table speakMath/narrateNotation is exported+tested but has NO pipeline consumer found; the raw-notation-to-TTS problem it targeted is nonetheless SOLVED on main by phase-sp's independent verbalizer + 05.55 guard (live-verified)"
    state: FINDING
    commit: sovereignagents-platform@aaffb5cd
    check: "git -C <platform> grep -n 'notation-speech|deriveMoments' origin/main -- packages/episode-materializer packages/episode-compiler packages/core -> deriveMoments imported+invoked in narrative-author/brief-to-episode.ts:13,86; speakMath/narrateNotation -> NO hit outside narrative-author's own src/tests; phase-sp guard live per sow/spokenform/SOW-phase-sp-spoken-form-rev-c-stage1-close.md:11,18 (924 $Q$ fix proven, persisted-IR $-scan EMPTY)"
    gate: "none — read-only grep + cross-SOW read; pipeline-invocation is a presence-of-consumer question answered by grep, wiring-behaviour left to Master's design call"
---

# NOTATION-RECONCILE SOW-02 — the two notation-narration lanes reconciled (FINDING)

> Supersedes rev-a (the RECON charter). The same-files-but-not-patch-equivalent
> puzzle is resolved against bytes: ls-notation's notation engine reached `origin/main`
> via a **squash** (`sovereignagents-platform@aaffb5cd`), so its content is on main
> byte-identical while its original commits are (correctly) not patch-equivalent-present.
> `held/ls-notation` holds nothing unique. The two lanes — phase-sp (verbalizer) and
> ls-notation (LaTeX→speech table) — are parallel, both on main, in different packages.
> Recommendation: **retire-redundant**. Read-only; Master rules the disposition.

## A. The puzzle, dissolved (the one fact that explains everything)

`origin/main` and `held/ls-notation` share the same six notation files, `notation-speech.ts`
is 493 lines on both, and main already has `deriveMoments` — YET `git cherry` marks
ls-notation's three notation commits as NOT-present. Both are true because of a single
mechanism: **squash-merge.**

- `aaffb5cd` — message: *"LS notation engine: selection contract, notation-speech,
  re-derive (moments=f(labels)), typecheck gate, vocabulary-agnostic SuggestionProvider
  — **squashed from feat/ls-notation**"* — is an **ancestor of `origin/main`**
  (`merge-base --is-ancestor aaffb5cd origin/main` → rc 0). It landed **2026-06-18**,
  ~4 weeks before the ls-notation cleanup SOW was written.
- A squash collapses N commits into one *new* patch, so **no per-commit patch-id
  survives.** `git cherry`/`--contains`/`is-ancestor` on the *originals*
  (`376d05de/56b0f8d2/da9191aa`) all correctly report "not present" — that is the
  **squash signature**, not evidence the content is gone.
- The end-state proves it: `git diff origin/main held/ls-notation --
  notation-speech.ts notation.ts rederive.ts` → **EMPTY.** The table + lowering are
  **byte-identical** on main.

So: same files + same size + main has `deriveMoments` ⇐ ls-notation was squashed onto
main; not patch-equivalent ⇐ squash destroys patch-ids. No contradiction remains, and
the content did **not** arrive via phase-sp (candidate #1 rejected) — it arrived via
ls-notation's own squash.

## B. How the two lanes actually relate: PARALLEL, both landed, different files

They are **two independent takes on overlapping territory (LaTeX→speech), landed via two
different vehicles, both now on `origin/main`, touching disjoint packages:**

- **phase-sp (spoken-form).** Built the **verbalizer** (`episode-materializer/src/verbalize/to-spoken-form.ts`,
  the `verbalize` stage) + `emit-notation` + the fail-closed **`05.55-no-raw-notation-in-rime`**
  guard (`episode-materializer/src/guard/`). Merged to main via the `feat/54-arxiv`
  integration train (`1b8ad26d Merge phase-sp… into feat/54-arxiv`, `61a8fbc5 phase-sp
  stage 1…`, both in main's history). **Wired and live-verified:** the 924 `$Q$` →
  "dollar sign Q" voice bug is dead on a real Rime pass, and a persisted-IR `$`-scan
  returns empty (`sow/spokenform/SOW-phase-sp-spoken-form-rev-c-stage1-close.md:11,18`).
  This is the **running** solution to raw-notation-in-TTS.
- **ls-notation (LS lane).** Built the deterministic **LaTeX→speech table**
  (`narrative-author/src/notation-speech.ts`, `speakMath`/`narrateNotation`, extended
  to the "broad common surface" in `56b0f8d2`) + **`deriveMoments`**
  (`narrative-author/src/rederive.ts`). Squash-merged to main via `aaffb5cd`.

They never shared a file. The "same six files, 493 lines" observation was *only* about the
ls-notation set — identical on main because main got them from the squash. phase-sp's files
are a separate set entirely (and are on-main-not-held, since `held` forked at `d1e7c224`
*before* phase-sp merged — E0's `verbalize/to-spoken-form.ts | 326 -`, `guard/scan.ts |
102 -` are main-only). **main carries both lanes; `held` carries only the older ls-notation
half, minus 4 weeks of everything else.**

The LS lane's own closeout understood this correctly: llmals **rev-ag** records
*"Squash-merged to feat/54-arxiv at aaffb5cd… Fork/build from the current integration
tip, not aaffb5cd. Integration has moved since (BR, WP, HUD all merged)."* rev-ag knew
the content was on the integration train. The error entered **later**, in the cleanup pass
(see §D).

## C. What `held/ls-notation` uniquely holds: NOTHING

- **Notation content:** byte-identical to main (§A, empty 3-file diff). Zero unique.
- **The full-tree stat is a decoy.** `git diff --stat origin/main held/ls-notation`
  shows ~34,840 insertions across 410 files — read naively, "held has a mountain main
  lacks." **Sign-checked against a known fact** (`hud-suggest.ts`, proven main-only via
  `881970e0`, shows as `-`): `-` = on-main-not-held, `+` = on-held-not-main. The huge
  `+` entries are therefore things **main deliberately moved past** while `held` sat
  frozen — `sow/SOW-Historic.md` +11036 and the whole in-repo `sow/` tree (relocated to
  this dedicated sows repo), hundreds of `Bin 0 -> N` font binaries (the font-vault move,
  `MAIN_FONT @ 0ea08294`), since-refactored packages. **Reviving `held` would regress
  main, not enrich it.**
- **Preservation is not at risk:** `held/ls-notation` (da400878) is byte-identical to
  `origin/feat/ls-notation` (da400878; `rev-list --left-right --count` → `0 0`). The
  work survives on origin under its original name regardless of what happens to the
  local `held/` rename.

## D. Correction owed to ls-notation SOW-01 §C (the §E charter task)

ls-notation SOW-01's §C and ledger assert: *"feat/54-arxiv is GONE… aaffb5cd
unreachable… the work survives ONLY on this branch."* **Falsified, byte-grounded:**

- `aaffb5cd` **is reachable** — an ancestor of `origin/main` (§A).
- `feat/54-arxiv`'s whole integration tree **is in main's history** — `git log --grep
  '54-arxiv' origin/main` returns the SEAM / PH1 / SB / E1 / E2 / phase-sp merges. The
  *branch ref* was deleted; the *content merged to main* first. **Master's "arxiv DID
  merge" is confirmed first-hand.**
- The SOW's own check — `merge-base --is-ancestor 376d05de aaffb5cd → false` — is the
  **expected squash signature**, not proof of loss. The cleanup pass checked
  *commit-presence* (`cherry`/`--contains`/`is-ancestor` on originals) and never checked
  *content-presence* (a file diff). Had it run the 3-file diff it would have gotten EMPTY.
  This is the textbook **instrument-vs-ground** error: a deleted branch ref (instrument)
  read as lost content (ground), when the ground — main's file bytes — says the content
  is present.

**Recommended correction for Master's owed Rev2:** ls-notation SOW-01 is *commit-accurate*
but *content-misleading*. Its actionable premise ("sole custodian; revive onto current
main") is void: the notation content is already on main byte-identical. The branch is a
**redundant ancestor**, not a custodian.

## E. Q4 — is the "notation-narrator wiring gated on the MS lane" thread still real?

Partly, but not as a blocker:

- **`deriveMoments` is wired** on main (`narrative-author/brief-to-episode.ts:13` import,
  `:86` `const momentsBlock = deriveMoments(labels)`).
- **The LaTeX→speech table (`speakMath`/`narrateNotation`) is present + exported
  (`index.ts:125`) + unit-tested, but has NO pipeline consumer found** — `grep` of
  `notation-speech`/those symbols across `episode-materializer`, `episode-compiler`,
  `core` returns nothing outside `narrative-author`'s own src/tests. So the literal
  "wire the table into materializer 05.4 + compiler audioSource" task is technically
  un-done. (Scope caveat: grep on the paths checked; not an exhaustive whole-repo trace.)
- **But the problem that task targeted — raw notation reaching Rime TTS — is already
  solved on main by phase-sp's verbalizer + `05.55` guard** (§B, live-verified). So the
  *user-facing gate is closed*, by a different implementation.

Net: the open thread reduces to a **design question for Master** — main now has *two*
LaTeX→speech mechanisms (phase-sp's wired verbalizer, running; ls-notation's broader table,
present + dormant). Is the broader table worth wiring in place of / alongside the
verbalizer, or is the verbalizer sufficient? **Crucially, that decision operates on main's
already-present table — it does not require the `held` branch.** So it does not change the
disposition.

## F. Disposition recommendation (Master rules; I recommend)

**RETIRE-REDUNDANT.** The notation content (LaTeX→speech table + `deriveMoments`) is on
`origin/main` byte-identical via `aaffb5cd`; `held/ls-notation`'s unique commits are
superseded by the squash and carry no content main lacks; its full-tree delta is
stale-fork drift that would regress main if revived. The work is additionally preserved on
`origin/feat/ls-notation` (byte-identical to `held`), so retiring the local `held/` rename
loses nothing. Any future "wire the broader notation table" work is a task against main's
existing table, not a branch revival.

- **Not "revive-the-delta":** there is no delta — the table is already on main, broader
  coverage included.
- **Not "already-superseded-by-phase-sp":** the content is on main via ls-notation's own
  squash, not via phase-sp; phase-sp is a *parallel* landing, not the vehicle. (The
  raw-notation *problem* is separately solved by phase-sp, which is why no further wiring
  is user-facing-urgent.)

Concretely for Master: the `held/ls-notation` local ref and `origin/feat/ls-notation` can
be retired at will; nothing unique is lost. I did **not** act on this (read-only, §E of
charter).

## G. Discipline ledger (what the byte-reads caught)

- **The full-tree `+34840` decoy** (§C): a naive read would have recommended "revive."
  Sign-checking against a known main-only file flipped it to "main moved past held."
- **The squash signature** (§A): `cherry`/`is-ancestor` on original commits report
  "absent" by construction after a squash — believing that instrument over the content
  diff is exactly the error that produced ls-notation SOW-01 §C.
- **Byte-identity proven by direct 3-file diff** (E1 empty), not inferred from equal line
  counts — 493 lines each could still differ line-for-line; the diff settles it.
- **Governance note (Rev 12 §13 governance-docs-first):** the loaded SOW-authoring skill
  header reads "Teaches CLAUDE.md Rev 11 · synced 2026-07-11" while canonical is **Rev
  12** — the skill is one Rev STALE (`schema_rev` mismatch). Flagged for the skill's owner
  to re-sync; this FINDING was authored against Rev 12 regardless.

## H. Resume pointer

Cursor NOTATION-RECONCILE-02 (FINDING, read-only, filed). The puzzle is resolved:
ls-notation squash-merged to `origin/main` via `sovereignagents-platform@aaffb5cd`
(content byte-identical on main; original commits not patch-equivalent = squash signature).
`held/ls-notation` holds nothing unique. The two lanes are parallel, both on main, in
different packages (phase-sp verbalizer in episode-materializer, wired+live; ls-notation
table in narrative-author, present+unwired). **Awaiting Master's ruling on disposition
(recommended: retire-redundant) and Master's owed Rev2 correction to ls-notation SOW-01 §C
(aaffb5cd is reachable; feat/54-arxiv merged to main).** Any table-wiring is a
separate design question against main, not a branch revival. No branch action taken.

NOTATION-RECONCILE-SOW-02
