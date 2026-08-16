---
sow: quackverse-track-A
project: quackverse
corpus: org
n: 40
rev: archaeology-recon-1
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 22
predecessor: quackverse-track-A-SOW-22-tracka-core-fs-completion.md
status: FINDING
lifecycle: RECON
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: b36c8556
last_head_work_repo: 998b082e
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    gate: "RULING-241 s1.2 (RECON filing, not make verify)"
    check: "grep -n 'certified twice' quackverse-track-A-SOW-22-tracka-core-fs-completion.md -> hit at line 79 (the chains own terminal claim, re-verified this pass)"
---
# RECON — Track A (`quackverse-track-A`): core/fs completion, chartered under RULING-241 chain-archaeology

**Chain-archaeology pass, tier-2 (already board-visible — this stream's tail is a RESTING `CLOSEOUT`).**
Read all 22 files in this dir to EOF, oldest-first, in TRUE git birth order (not filename order — see
§0). Cross-checked the chain's ledger `commit:` SHAs against live `origin/main` in the work repo
(`/Users/rodbot/code/zeroemployeeorg/quackverse`, HEAD `998b082e` at read time). This RECON changes
nothing in the chain; it records what the bytes say. The prior tail's `status: CLOSEOUT` (SOW-22) is
untouched.

## §0 — Birth order (the filename-vs-birth trap, confirmed live in this corpus)

A bare `git log --diff-filter=A -- <dir>` on this stream is a trap exactly as warned: the 22 files'
`n:` filename numbers do **not** track chain order. `zeo --locate track-a` itself is fooled by it —
it reports `latest quackverse-track-A-SOW-39... n:39 rev:17 status:HANDOVER` as this stream's tail,
which is **wrong**: SOW-39 (rev 17) is a mid-chain HANDOVER, not the tail. The true tail (by the
frontmatter `supersedes:` chain, cross-verified against each file's true git birth commit via
`git log --diff-filter=A --follow`) is **SOW-22 (rev 22, `status: CLOSEOUT`)**, filed 2026-07-13.

True birth order (22 files, all read to EOF):
1. `SOW-TrackA-core-fs-completion-Rev1.md` (rev 1, pre-schema, no frontmatter — genre-first per
   RULING-098, body records work-state, read as a SOW) — commit `3bef605` 2026-07-10
2. `SOW-TrackA-core-fs-completion-Rev2.md` (rev 2, pre-schema) — commit `97a36e9` 2026-07-10
3. `quackverse-track-A-SOW-25-...md` (rev 3) → 4 (`SOW-26`) → 5 (`SOW-27`) → 6 (`SOW-28`) → 7
   (`SOW-29`) → 8 (`SOW-30`) → 9 (`SOW-31`) → 10 (`SOW-32`) → 11 (`SOW-33`) → 12 (`SOW-34`) → 13
   (`SOW-35`) → 14 (`SOW-36`) → 15 (`SOW-37`) → 16 (`SOW-38`) → 17 (`SOW-39`, `status: HANDOVER`) —
   commits `20640d8`…`e5e05f8`, all 2026-07-10/11
4. rev 18 (`SOW-18`) → 19 (`SOW-19`) → 20 (`SOW-20`) → 21 (`SOW-21`, `status: SHIPPED`) → **22
   (`SOW-22`, `status: CLOSEOUT`, the true tail)** — commits `4015382`…`6b5751e`, 2026-07-12/13

Root cause of the trap: the schema-migration rename commit `38b100c` ("migrating sows to latest
schema") assigned `quackverse-track-A-SOW-<n>` filename numbers to the pre-canonical
`SOW-TrackA-...-Rev<N>.md` files in an order that does **not** match `rev:`. SOW-18/19/20/21/22 kept
low `n:` matching their `rev:` (18–22), but SOW-25 through SOW-39 hold **rev 3–17** — an `n:`
sequence that runs *backward* relative to true chain order once you cross rev 17→18. Verified per-file
via `git log --diff-filter=A --follow --name-status -- <file>`, e.g. `SOW-26`'s full history shows
`R098 SOW-TrackA-core-fs-completion-Rev4.md → quackverse-track-A-SOW-26-...md` at `38b100c`, and its
true addition (`A quackverse/track-a/SOW-TrackA-core-fs-completion-Rev4.md`) at `64bcd80`
2026-07-11 — an ADD event, not the false rename-match `git log --diff-filter=A --follow` alone
first suggested for `SOW-18` (which appeared to trace to an unrelated `llmals-hud` commit `4015382`
until `git show --stat 4015382 | grep track-a` confirmed `4015382` genuinely added
`SOW-TrackA-core-fs-completion-Rev18.md` in a large multi-stream batch commit — not a rename
false-positive, just a commit whose message described a different file in the same commit).

## §a — DoD as first stated vs. what the last rev claims

**First stated**, `SOW-TrackA-core-fs-completion-Rev1.md:5`: *"the core/fs migration is finished
FORWARD — every stranded caller reads the new ok+inline contract, the facade is not re-widened, the
sandbox is allowed-roots, a real run_on_file completes end-to-end, and make verify-full is green on a
clean install."*

**Last rev's claim**, `quackverse-track-A-SOW-22-tracka-core-fs-completion.md:25-29,79`: ledger claim
`track-A-core-fs-completion-MERGED`, `state: SHIPPED`, `commit: 2646c6c6`, gate `make verify-full
(whole-subsystem-green, certified twice)`, prose line 79: *"MERGED into feat/7 at `2646c6c6`,
certified twice, C's directionality contracts KEPT."* The DoD was NOT met literally as first stated —
"make verify-full is green on a clean install" was re-scoped over the chain (see §c) to "core/fs
package mypy-strict clean + DIFF-CLEAN set-diff + whole-subsystem-green at merge," a narrower,
Master-ratified substitute gate, not the original repo-wide green.

**Citation-vs-origin/main note (verification, not part of §c but load-bearing for anyone building on
this claim):** `SOW-22:27` cites `commit: 2646c6c6` as the merge landing. `git log -1 2646c6c6` in
the work repo shows this is actually the **Track C** merge commit ("merge Track C tier-1 linters into
feat/7"), landed the same day as, but chronologically after, Track A's own merge commit `33126122`
("merge Track A core/fs completion into feat/7 ... certified A2-REBASE-CERT"). Both `33126122` and
`2646c6c6` ARE ancestors of live `origin/main` (`git merge-base --is-ancestor 33126122 origin/main` →
rc=0; same for `2646c6c6`), so the underlying claim — Track A's work reached main — is TRUE, but the
specific commit SHA the ledger names as "where I merged" is one commit off from the actual Track-A
merge commit.

## §b — Ideas raised and dropped

The chain's own `## Doctrine-drift log (for DOCS-SORT)` sections (present in nearly every rev from
Rev 5 onward) name **~28 distinct doctrine-candidate items** intended for a later CLAUDE.md fold.
Checked each against the whole org corpus (`grep -rli <key-phrase> projects/*/ruling/*.md ruling/*.md`
and a corpus-wide grep for the item's own tag) — **only 3 of ~28 ever landed anywhere outside this
chain**, and none via a filed `RULING-NNN` document; the "Master ruled X" narration inside this chain
(schema_rev 12, pre-`RULING-206` AGENT-model, paste-relay era) is itself the only record for most of
these decisions — they were never re-filed as citable rulings.

**Landed (3 of ~28) — became real CLAUDE.md doctrine, both citing Track-A by name:**
- `§SOW-COMMIT` — first named `quackverse-track-A-SOW-33-...md:86` ("a stream commits its OWN SOWs,
  by explicit stream-path, immediately on filing"). Landed: `claude-md/CLAUDE.md:227`
  (`§SOW-COMMIT (Rev 11)`).
- `§SHARED-MAIN` — first named `quackverse-track-A-SOW-33-...md:87`. Landed: `claude-md/CLAUDE.md:651`,
  which explicitly credits it: *"Paid twice in one session by DOCS-SORT ... and independently by
  Track-A — two actors, the recurrence bar."*
- `§COMMIT-MSG-HAZARD` — first named `quackverse-track-A-SOW-33-...md:88`. Landed:
  `claude-md/CLAUDE.md:143` (unattributed in the doc, but the DOCS-SORT harvest chain
  (`projects/zero-employee/sow/docs-sort/DOCS-SORT-SOW-25-skill-sync.md:55`) names Track-A as a
  co-source: *"Three Track-A doctrine-drift candidates banked for a future CLAUDE.md Rev 11 ...
  §SOW-COMMIT ... §SHARED-MAIN ... §COMMIT-MSG-HAZARD"*).

**Dropped (never picked up anywhere else in the corpus) — a representative sample, each with its
last-appearance citation and a grep showing zero corpus hits outside this dir:**
- `§GATE-BAR` — first raised `quackverse-track-A-SOW-31-...md:75` (`## RULING REQUESTED — §GATE-BAR`),
  last carried `quackverse-track-A-SOW-35-...md:107` (`§GATE-BAR(F7) — carried`). Never resolved by a
  filed ruling — resolved only in-chain at `quackverse-track-A-SOW-32-...md:60` ("§GATE-BAR ruled →
  gate defined ... DIFF-CLEAN"), i.e. by unfilable chat/relay narration. `grep -rli GATE-BAR
  projects/quackverse/ruling/*.md ruling/*.md` → 0 hits.
- `§GATE-COMPLETENESS` (F13) — first named `quackverse-track-A-SOW-36-...md:107` (the R-1 walk-back
  postmortem: *"removing a field/symbol's DEFINITION requires a WHOLE-TREE reader audit, not a
  neighborhood grep"*), restated at closeout `quackverse-track-A-SOW-22-...md:48`. `grep -rli
  GATE-COMPLETENESS projects/quackverse/ruling/*.md ruling/*.md claude-md/CLAUDE.md` → 0 hits — this
  is arguably the single highest-value lesson of the whole chain (it is what caused the R-1
  SHIPPED→BLOCKED walk-back, §c below) and it never left this directory.
- `§DATA-UNWRAP-SHAPE` — first raised `quackverse-track-A-SOW-32-...md:77`, last carried
  `quackverse-track-A-SOW-35-...md:107` (`F12 §DATA-UNWRAP-SHAPE — carried`). 0 corpus hits outside
  this dir.
- `§DIFF-CLEAN-IS-SET-DIFF` (F15) — named `quackverse-track-A-SOW-22-...md:52` ("a DIFF-CLEAN lint
  gate is a set-difference of findings vs base, never a count"). 0 corpus hits outside this dir.
- `§WORKTREE-UPSTREAM` (F14) — named `quackverse-track-A-SOW-22-...md:72` (`git worktree add -b
  <name> <path> origin/<other>` silently tracks the wrong upstream; first push must be explicit
  `-u`). 0 corpus hits outside this dir — this is a mechanical, cheaply-gateable lesson (same shape
  as the landed 3) that never made the crossing.
- Also dropped, same pattern (raised, carried across several revs' "carried" lists, never cited
  outside this dir): `§R1-COMPLETION-SCOPE` (`SOW-36:91`), `§BASELINE-DEBT`/`§GATE-DEF`
  (`SOW-30:71-76`), `§PATHS-SCOPE` (`SOW-29:72`), `§ORIGIN-BIND` / `§ORIGIN-BIND-REASSIGN`
  (`SOW-34:100`, `SOW-37:87`), `§INHERITED-ATTR-FALSE-GREEN` (`SOW-37:88`), `§MYPY-INCREMENTAL-STALE`
  (`SOW-37:89`), `§PATH-ANCHOR-CONSISTENT` (`SOW-37:90`), `§HANDOVER-VERIFY` (`SOW-22:65`),
  `§TOOLING-GREEN-INSUFFICIENT` / `§NAME-IN-SCOPE-PER-FILE` (`SOW-22:61-63`),
  `§SCOPE-NARROW-BY-RECON` / `§SECURITY-DOC-IS-CONTRACT` / `§MUST-NOT-BEHAVIORAL` (`SOW-38:82-84`),
  `§STASH-BASELINE` (`SOW-34:101`), `§LINE-SHIFT-DELTA` (`SOW-35:106`), `§EMPTY-RANGE` (F8,
  `SOW-30:90`), `§INTERP-ANCHOR` (F11, `SOW-32:93`, escalated as a "3rd instance, 2 actors" including
  a false-green in "Master's own block"), `§KEEP-NO-SHA` (`SOW-28:88`), `§FINDING-STATE`
  (`SOW-31:94`), `§DIAGNOSTIC-QUOTING` (`SOW-39:105`). None appear in `ruling/*.md`,
  `projects/*/ruling/*.md`, or `claude-md/CLAUDE.md` outside their origin in this dir (verified via
  `grep -rli` for each tag across the corpus).
- **`§ENUM` (F3) and `§GATE-SCOPE` (F6)** are marked `(RULED)` inside the chain (e.g.
  `quackverse-track-A-SOW-27-...md:48`, `quackverse-track-A-SOW-27-...md:87`) and the chain records
  DOCS-SORT as the carrier (*"DOCS-SORT carries the reconciliation (F3)"*) — these two are dispositioned,
  not dropped; recorded here for completeness of the F-numbering, not as a gap.
- **`REMOVE-HASDATA-TYPE`** — raised `quackverse-track-A-SOW-32-...md:80` as one of two rulings inside
  `§DATA-UNWRAP-SHAPE`, explicitly deferred (not silently dropped) at closeout,
  `quackverse-track-A-SOW-22-...md:82`: *"DEFERRED, folded into the fs-result-linter-coordination
  charter ... Master owns the charter + trigger."* `grep -rli fs-result-linter-coordination
  projects/quackverse` → no charter file found by that name in this corpus at read time — the
  deferred charter itself does not appear to have been filed.

## §c — Claims asserted without an adequate check

- **The R-1 SHIPPED→BLOCKED walk-back is the chain's own headline self-correction and is fully
  documented, not hidden**: `quackverse-track-A-SOW-33-...md` (rev 11) through `SOW-35` (rev 13)
  declared `result-contract-universalized-R1` `state: SHIPPED` on a check that read
  `quackverse-track-A-SOW-33-...md:27`: *"grep '\.success\b' src/quack_core/core/fs/ +
  core/paths/_internal/ → 0 reads"* — a two-directory grep. `quackverse-track-A-SOW-36-...md:25-31`
  (rev 14) walks it back: *"TRUE audit (A4-step6-straggler): ~52 .success reads off core/fs result
  types remain LIVE across ~20 files ... `93495e11` removed the .success property while these
  readers exist → each is a latent AttributeError."* This is the textbook presence-vs-behavior /
  scope-too-narrow failure CLAUDE.md §6 warns of, self-caught and self-corrected in the open — the
  stream's own `lifecycle: SELF-CORRECTION` genre tag on `SOW-36` is accurate and used correctly.
- **Ledger `commit:` SHAs are systemically orphaned from live `origin/main` (verified this pass,
  not previously flagged in the chain).** Every intermediate work-repo commit cited across the chain's
  ledger — `0cbf8d00`, `0d942f4b`, `901c4905`, `93495e11`, `fd36bff0`, `85aadd8f`, `348872f2`,
  `f3b0218d` — resolves as a real commit object in the work repo but **fails
  `git merge-base --is-ancestor <sha> origin/main`** (rc=1 for all eight, checked against
  `origin/main` @ `998b082e`) **and also fails against the chain's own final merge commit `33126122`**
  (rc=1 for all eight against `33126122` too). The branch was rebased/squashed before merging into
  `feat/7`: `33126122`'s second parent is `1213881f` ("fs/core docs: add SERVICE-CONTRACT.md ..."),
  itself preceded by `e73e4b6a` ("fs/core: type-debt cleanup ... core/fs mypy 38 to 0, diff-clean
  set-diff verified") — content-identical in substance to what `348872f2` and `f3b0218d` claimed, but
  under different SHAs. `a0797158` (the branch base) and `33126122`/`2646c6c6` (the two merge
  commits) ARE ancestors of `origin/main`. Net: the chain's SHIPPED claims are true in substance
  (the work did land) but a fresh reader re-running any single ledger `check:` line verbatim against
  today's `origin/main` will get a "commit not found on this branch" result for 8 of the chain's ~15
  cited work-repo SHAs — not because the work is missing, but because the ledger cites pre-rebase
  hashes. This is worth a standing note for whoever eventually writes the
  `migrate-fs-result-consumers-to-ok` or `fs-result-linter-coordination` charters this chain deferred
  work to (§b): do not try to `git show` these SHAs directly in the work repo; resolve via
  `1213881f`/`e73e4b6a`/`33126122` instead.
- **`quackverse-track-A-SOW-22-...md:27` cites `commit: 2646c6c6`** for the merge claim; as noted in
  §a, the actual Track-A merge commit is `33126122` — `2646c6c6` is Track C's later merge. The
  underlying SHIPPED claim still holds (both are ancestors of `origin/main`), but the specific commit
  cited as evidence is not the one that performed the claimed act.
- **The `KEEP-NO-SHA` claims are honestly flagged, not a check gap**: `is-file-locked-resolved-R3`
  ships every rev from `SOW-28` on with `commit: "n/a — R-3-A KEEP, no code change"` — the chain
  itself named this a schema gap (`quackverse-track-A-SOW-28-...md:88`, `§KEEP-NO-SHA`) rather than
  padding a fake SHA. Recorded here as a NON-finding — the discipline held.

## §d — Open questions answered in prose

- **Q** (`SOW-TrackA-core-fs-completion-Rev1.md:28`, the R-1 ruling gate): *"Do content-bearing
  results keep an inline payload field, or converge to bare ok?"* **A**, distributed across
  `quackverse-track-A-SOW-28-...md:57-70` (the R-1 forks §FORK-A/§FORK-B ruled KEEP the live field
  names) and `quackverse-track-A-SOW-33-...md:64-65` ("Rulings received ... all banked, none open").
- **Q** (`quackverse-track-A-SOW-26-...md:53`, §ENUM): *"Ruling needed: which enum does the linter
  enforce, so a skill-derived linter doesn't red conformant §14 SOWs?"* **A**
  (`quackverse-track-A-SOW-27-...md:48`): *"§14 authoritative over the stale skill lifecycle enum;
  DOCS-SORT carries the reconciliation (F3)."*
- **Q** (`quackverse-track-A-SOW-38-...md:71`, RATIFY 2, the security-flag semantic): *"Ratify: is
  allow-absolute-only (../-always-blocked) the intended contract? I believe yes; confirming because
  it's a security boundary and I shouldn't self-authorize a security-contract rename."* **A**
  (`quackverse-track-A-SOW-39-...md:35,70`): *"RATIFIED by Master (A-SEC-RATIFY: path_escape_attempt
  with flag True confirmed live)"* / *"RATIFIED by Master on live bytes."*
- **Q** (`quackverse-track-A-SOW-36-...md:96`, the urgent revert-now sub-question inside
  §R1-COMPLETION-SCOPE): *"Does `93495e11` get reverted immediately to un-break the shared branch, or
  held pending the option ruling?"* **A**, inferred from the next rev rather than answered by name:
  `quackverse-track-A-SOW-37-...md:27` shows the resolution was **restore-forward** (`2e592af9`, "R-1
  at Master-ruled TRANSITIONAL state (KEEP-ALIAS)"), not a revert — the KEEP-ALIAS option from
  `SOW-36:94-95` was chosen; the chain itself frames this at closeout as "§5 finish forward, never
  revert backward, in practice" (`quackverse-track-A-SOW-22-...md:47`).

## §e — Blocked / held / deferred items, and ruling status

- **`SOW-18` and `SOW-19`** (rev 18/19) filed `status: RULING-REQUESTED` (R-A: the commit gate in a
  pre-dirty tree; R-B: branch upstream misconfigured) and sat that way in the frontmatter until this
  archaeology pass. **A ruling landed**: `RULING-070` (`projects/quackverse/ruling/RULING-070-track-
  streams-questions-disposed.md`) §2 closes both rows `moot-superseded-by-events` — *"The hold was
  released by events and the work landed: Track A continued through Revs 19–22, was rebased and
  merged at `33126122`, and filed its CLOSEOUT at `2646c6c6` before going offline."* Both files'
  frontmatter already carries `resolved_by: "ruling: RULING-070"` (`SOW-18:14`, `SOW-19:14`) — this is
  not a gap, the closure is already recorded. `zeo --inbox quackverse-track-A` confirms: *"0 truly
  open · 0 answered-by-ruling · 2 resolved."`
  **Caveat directly stated by RULING-070 itself, §4**: the ruling closed the board ROWS on
  terminal-state grounds and explicitly did NOT adjudicate the ruling-requests' actual CONTENT (R-A's
  gate-definition question, R-19a–d) — those were answered only by in-chain "Master ruled" narration
  (`quackverse-track-A-SOW-20-...md:45-50`, citing "Master R-19a/b/c/d executed") never filed as a
  standalone ruling. If the gate-definition question (whole-file-clean vs diff-clean on a commit
  touching pre-existing-red files, `§GATE-BAR`) is needed as citable doctrine by a future stream, it
  must be re-raised fresh per RULING-070 §4's own instruction, not cited to this chain.
- **`REMOVE-HASDATA-TYPE`** — deferred to a `fs-result-linter-coordination` charter
  (`quackverse-track-A-SOW-22-...md:82`); no such charter file found in `projects/quackverse/` at
  read time (§b).
- **`migrate-fs-result-consumers-to-ok`** — the ~52-reader / ~20-file product-wide `.success`→`.ok`
  sweep, explicitly routed to "Master's charter" throughout (e.g.
  `quackverse-track-A-SOW-39-...md:101`, `quackverse-track-A-SOW-22-...md:83`); no charter file by
  that name found in `projects/quackverse/` at read time.
- **`core/paths` own-`.success` mixed surface** (`paths-own-success-mixed-surface`, tracked FINDING
  from `SOW-34` on) — routed to "a future core/paths charter" (`quackverse-track-A-SOW-22-...md:83`);
  no such charter found at read time.
- **Remote-URL stale redirect** (`quackverse-track-A-SOW-21-...md:39-42`) — `origin` pointed at the
  old `ducktyper-ai/ducktyper.git` name; routed to Master/DOCS-SORT, not fixed by the stream (circle
  of control, correctly declined). Not independently re-checked against the live work-repo remote
  config this pass (out of this RECON's scope — recorded as the chain left it).

## Self-check (citations re-grepped before filing)

Every `file:line` above was re-grepped against the live files in this dir immediately before writing
this RECON (see the Bash transcript this session — `grep -n` on each cited phrase against the exact
filename, all hits confirmed). The `origin/main` ancestor claims in §a and §c were re-run once more
immediately before filing, against `origin/main @ 998b082e`, and are reported as observed at that
SHA — a later push could change ancestry for newly-added commits but cannot un-ancestor `a0797158`,
`33126122`, or `2646c6c6`, nor make the eight orphaned SHAs into ancestors without a force-push
rewriting `main` itself.
