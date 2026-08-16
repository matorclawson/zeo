---
sow: quackverse-repo-hygiene
project: quackverse
n: 69
rev: 68
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 68
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: fddba12e
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'make-verify-green-on-fresh-checkout' quackverse-repo-hygiene-SOW-12-repohygiene-baseline.md → hit (line 45)"
---

# SOW — Repo Hygiene — Rev 68 (n:69) — CHAIN-ARCHAEOLOGY RECON (RULING-241)

**Created:** 2026-08-16 · **Last-updated:** 2026-08-16 · **Status:** FINDING · **Lifecycle:** RECON · **Supersedes:** Rev 67 (n:68, `quackverse-repo-hygiene-SOW-68-stale-branch-prune-shipped.md`)

> Filed by the chain-archaeology program (RULING-241), tier-2 variant: this stream is already
> board-visible (`zeo --inbox quackverse-repo-hygiene` reports 0 truly open / 5 answered-by-ruling
> / 13 resolved), so this is a **RECON-ONLY** pass — no stub, no status change on any existing
> file, no judgment about what should happen next. All 67 files read to EOF, oldest-first by true
> git birth order (verified via `git log --diff-filter=A --follow` per file, not directory-level
> log order or filename order — see §0). This rev does not touch SOW-68's `status: SHIPPED`; it
> only appends the next chain entry.

## §0. Birth order, and why the filename numbering lies about it

**67 files** on disk, confirmed by directory listing and by this session's own `zeo --locate`
(`files 67` before this filing). `git log --diff-filter=A --follow` per current filename, sorted
by commit timestamp, gives the TRUE order — and it does not match the `n:` sequence:

- **True first file: `n:12`** (`quackverse-repo-hygiene-SOW-12-repohygiene-baseline.md`, rev 1,
  the charter, committed `b2b3fa3`, 2026-07-13T14:21 +01:00, legacy name
  `SOW-RepoHygiene-baseline-Rev1.md`). `git log --all --diff-filter=A --name-only -- 'projects/quackverse/sow/repo-hygiene/*'` for any `*SOW-01*` path returns **empty** — no `SOW-01` ever existed under this chain, under any name (this chain's own SOW-34/n:34, line 33, records the identical finding independently).
- Files `n:12` through `n:33` (the `…-repohygiene-baseline.md` / `…-baseline.md` legacy-named
  revs, rev 1–22) were **all born 2026-07-13 through 2026-07-19**, i.e. chronologically *before*
  `n:02` through `n:11` (rev 23–32, born 2026-07-19 through 2026-07-23). The `n:` sequence and the
  `rev:` sequence run in opposite directions across this boundary — `n:33` is `rev:21`, `n:02` is
  `rev:23`. A reader who trusts filename order alone would read this chain backwards for its first
  32 files.
- The 9ea53bc bulk-add commit (2026-08-02, "restructure sovereignagents org under projects/") is a
  **pure rename/move** of all 32 legacy files into their current path — not a birth event; each
  file's true birth is the commit that introduced its *content*, traced through the rename chain
  (`git log --follow`), matching a documented repo-topology migration (RULING-027 s4), not a defect
  in this chain.
- From `n:34` onward (2026-08-07 → 2026-08-16) filename order and birth order agree.

Full true-birth-order table (67 rows, timestamped) was built and verified this session; citing the
boundary case above is sufficient to establish the method. **This chain's own SOW-34 (n:34, filed
2026-08-07) independently discovered and recorded the identical `n:`/`rev:` inversion** — see its
line 31 ("`zeo --locate` … picks highest-n-by-filename as latest rather than walking the
supersedes/rev chain") — this recon confirms that finding still holds for the full 67-file chain.

## §1. The DoD, as first stated, and what the last rev claims

**First stated** (`quackverse-repo-hygiene-SOW-12-repohygiene-baseline.md:45,58,60,91,117`, rev 1,
2026-07-13): *`make verify` green from a fresh checkout*, with an explicit, twice-repeated scope
fence — *"green the EXISTING structure, do NOT restructure"* (line ~63–70) — and the explicit
5-stage plan (format → lint-autofix → lint-handfix → fix-failing-tests → green-from-fresh-checkout).

**What the tail claims (as of `n:68`, `quackverse-repo-hygiene-SOW-68-stale-branch-prune-shipped.md`):**
nothing about the DoD — it is a branch-pruning housekeeping rev. The DoD was **not closed by this
chain directly**; it was *redistributed*. `RULING-228` (2026-08-15, cited
`quackverse-repo-hygiene-SOW-56-ruling-228-all-six-clusters-merged.md:1096`) split the remaining
`make verify` work into **six separate streams** (`quackverse-cli-legacy-retire`,
`quackverse-contracts-media-fix`, `quackverse-paths-resolver-fix`,
`quackverse-errors-http-registry-fix`, `quackverse-lint-mypy-backlog`, `quackverse-fs-internals-fix`)
after an explicit operator objection to this chain's "55-SOW catch-all shape"
(`quackverse-repo-hygiene-SOW-56-ruling-228-all-six-clusters-merged.md:1100`). Five of the six
closed in one round each; the sixth, `quackverse-lint-mypy-backlog`, is **still open** and is the
stream now actually carrying the original DoD forward — as of this session it has reached its own
`SOW-42` (`401 → 391` lint errors, per that stream's own filename), still not `make verify` green.

The last **behavioral** measurement of `make verify` *inside this chain* is
`quackverse-repo-hygiene-SOW-59-sibling-fix-rebase-already-moot.md:1564-1569`: *"`make verify`:
fails at stage `[2/8] ruff lint`, whole-repo scope … **2100 errors** … squarely
`quackverse-lint-mypy-backlog`'s open, explicitly multi-round charter."* **The original DoD is
unmet by this chain's own last direct measurement, and is now owned by a sibling stream, not this
one.**

## §2. Ideas raised, then dropped (grepped absent from every later rev)

For each: where last posed, the grep proving it never resurfaces in this chain or its ruling home,
and disposition.

**a. `makefile-hardening` — a promised, separate charter for a full Makefile audit. Never filed.**
Raised twice, rev 2–3: `quackverse-repo-hygiene-SOW-13-repohygiene-baseline.md:81` ("charter a
separate makefile-hardening for the broader audit") and
`quackverse-repo-hygiene-SOW-14-repohygiene-baseline.md:43` (near-identical). `grep -rli
"makefile-hardening" projects/quackverse/ruling/*.md projects/quackverse/sow/*/*.md` → **zero
hits anywhere in the corpus outside these two lines**; `find projects/quackverse/sow -maxdepth 1
-iname "*makefile*"` → **no stream dir**. Individual Makefile fixes did land piecemeal (the
`arch-check` fallback drop, RULING-111 s1's `typecheck` invocation fix) but the *comprehensive
audit* this promise named was never chartered, in the ~34 days between its last mention and the
chain's tail.

**b. `pandoc-test-repair` — a promised charter for the hollow/exposed pandoc tests. Never filed as
its own stream, only re-routed.** First named
`quackverse-repo-hygiene-SOW-25-header-class-retired-shipped.md` era text at
`quackverse-repo-hygiene-SOW-26-repohygiene-baseline.md:74,82`; re-scoped
`quackverse-repo-hygiene-SOW-28-repohygiene-baseline.md:57-65` ("Master writes that charter from
the list"); re-affirmed a month later in `RULING-111` itself
(`projects/quackverse/ruling/RULING-111-two-gates-ruled-and-seven-rows-closed.md:181-184`, *"Not
the `pandoc-test-repair` re-scope … routes to that charter's own scoping decision"*).
`find projects/quackverse/sow -maxdepth 1 -iname "*pandoc-test-repair*"` → **no stream dir exists**
as of this session. The 9 pandoc tests RULING-111 s2 itself exposed as honestly-failing
(`quackverse-repo-hygiene-SOW-35-ruling-111-executed.md:231`) are the concrete instance of this
still-open gap.

**c. `qvllm-stamper-banner-width` (a.k.a. F-c) — a promised charter to fix the generator's line
width at the source. Superseded by a different mechanism, never itself filed.** Named
`quackverse-repo-hygiene-SOW-21-repohygiene-baseline.md:869-872` and ratified into RULING-025;
carried into RULING-034's own text. `grep -rli "qvllm-stamper-banner-width"
projects/quackverse/ruling/*.md` → hits **only** in `RULING-025` and `RULING-034` themselves —
never in a later ruling or a stream dir. The idea was overtaken by events twice: RULING-034/041
first retired the generator outright (mooting a "fix its width" charter), then RULING-231
(2026-08-16) amended that disposition and chose `--mode strip` as the operative fix
(`quackverse-repo-hygiene-SOW-63-qvllm-strip-mode-executed.md`) — the stamper-width charter was
never revived under either regime.

**d. The fleet-wide `.claude`/`.agents` doctrine-drift question — posed, never answered.**
`quackverse-repo-hygiene-SOW-52-claude-agents-doctrine-drift-recon.md:52-58,322-327` explicitly
scoped its `sow-lint`→`zeo` / `.agents/config.json` recon to `quackverse` only and flagged: *"Worth
a Master decision on whether the eventual fix (and this recon) should widen to the whole fleet…
sa-site, brand, ducktyper, ducktyper-props, ducktyper-animated-variants, sovereign-agent"*
(line 52-56). `grep -rli "sow-lint.*zeo\|zeo.*sow-lint" projects/*/ruling/*.md | grep -v quackverse`
→ **zero hits** — no other project's ruling home shows this question was ever taken up. RULING-227
(the ruling that answered SOW-52) is scoped `project:quackverse` only, per its own frontmatter;
the fleet-wide half of the question was never separately ruled.

**e. Two "future lead" findings, named at RULING-228's closeout, still unchartered as of this
recon.** `quackverse-repo-hygiene-SOW-57-ruling-228-stream-seed-index.md:64` (a real,
substantial runtime API-shape drift across `test_paths/` — tests expect a free-function API, the
source is now a `PathService` class) and `:65` (a shared `IntegrationRegistry` design gap
surfacing in `test_registry.py::test_load_integration_module`). Both explicitly marked *"a lead
for a FUTURE, not-yet-chartered ruling"* — `grep -rli "registry-design\|IntegrationRegistry.*design"
projects/quackverse/ruling/*.md` → zero hits. Not independently re-verified against the
`paths-resolver-fix`/`errors-http-registry-fix` stream dirs' own tails within this recon's budget
— named here as unresolved-as-far-as-this-chain-shows, not asserted permanently dropped.

**f. A real, named, unfixed source bug — `env_init.py`'s `_normalize_fs_result()` `.data`/`.value`
fallback can never succeed against a real `FileInfoResult`.** Found and behaviorally proven
`quackverse-repo-hygiene-SOW-54-sibling-five-file-fix.md` (ledger claim
`real-src-bug-found-in-env_init.py-named-not-fixed-per-charter-boundary`), restated at merge time
`quackverse-repo-hygiene-SOW-55-ruling-226-227-merged.md:83` ("**A follow-on charter is owed.**").
No later rev in this chain, and no ruling found by title-grep, closes it.

## §3. Claims asserted without a check — and this chain's own pattern of catching itself

This chain is unusually disciplined about proving its own claims (per-test-id junit diffs, AST
byte-identity, containment-by-sha pushes) and — distinctively — about **naming its own overclaims
after the fact**, several times over 68 revs:

- **`quackverse-repo-hygiene-SOW-46-tier1-lint-merged.md:85-93`** (ledger claim
  `streams-own-sow-filing-to-org-main-silently-failed-a-second-time-same-session`): a stream's own
  filing claimed *"SOW-45 is committed … on the org corpus's main branch"* — Master found via
  `git merge-base --is-ancestor` that it was **not** an ancestor of `origin/main`; the SOW existed
  complete and correct on local disk only. Named explicitly as the **second** such silent push
  failure in one session (the first: `quackverse-repo-hygiene-SOW-44-lifecycle-fix-merged.md`,
  for `SOW-42`/rev-41's own filing) — flagged as a standing gap in how a stream verifies its own
  `sow_repo` push, never mechanized into a fix within this chain.
- **`quackverse-repo-hygiene-SOW-24-repohygiene-baseline.md:1195` (rev 13, self-correction of rev
  12/13's `schema_rev` field)** and **`quackverse-repo-hygiene-SOW-30-repohygiene-baseline.md:301-308`
  (rev 19, `last_head_sow_repo` cited stale two hours after it was read correct)** are earlier
  instances of the identical class — a claim true when made, false by the time it was read.
- **A genuinely still-unresolved unchecked claim:** §2f above (`env_init.py`'s bug) — proven present,
  never proven fixed, no runnable check exists anywhere in this chain past the rev that found it.

## §4. Open questions answered in prose, not by a filed ruling (the chain's own named pattern)

**`quackverse-repo-hygiene-SOW-34-stale-open-rows-measured.md`** (n:34, this chain's own internal
archaeology sweep, 2026-08-07) is itself the primary source for this section — it independently
found and named exactly this failure mode for two forks that had sat unfiled for **24 days**:

- **The `f1c0f9ea` mypy gate-scope fork** — first posed
  `quackverse-repo-hygiene-SOW-18-repohygiene-baseline.md` (rev 7, 2026-07-14): *question* = does
  `make typecheck`'s scope permanently narrow to src-only (Option A), or is a full-scope config
  resolvable (Option D)? *Answered in chat* at
  `quackverse-repo-hygiene-SOW-28-repohygiene-baseline.md:145-150` ("A ratified as interim + ONE D
  recon") — but SOW-34 (`quackverse-repo-hygiene-SOW-34-stale-open-rows-measured.md:138`) found
  that **9 revs and 8 days later, `make typecheck` still aborted exactly as before** — neither the
  Makefile edit nor the D recon had actually executed, and no `RULING-NNN` file existed. Not
  finally landed until `RULING-111` (2026-08-15), over a month after first posing.
- **The `hygiene-check` gate-widening fork** — posed
  `quackverse-repo-hygiene-SOW-26-repohygiene-baseline.md:44-59` (rev 15, 2026-07-15): does
  RULING-2's deletion mean "make the grep green" (Option A) or "remove test-fakery from
  production and widen the gate to see it" (Option B)? *Answered in chat* at
  `quackverse-repo-hygiene-SOW-28-repohygiene-baseline.md:141-143` ("B on the code. Gate-widening
  UNBUNDLED") — SOW-34
  (`quackverse-repo-hygiene-SOW-34-stale-open-rows-measured.md:111,145-146`) found **zero landed
  ruling** citing `hygiene-check`, `fakery`, `f_locals`, `mock_fs`, or `gate-widening` anywhere in
  either project's `ruling/` dir, and **zero execution** of the deletion in any rev up to the
  chain's then-tail. Also finally landed in `RULING-111` s2/s2a
  (`quackverse-repo-hygiene-SOW-35-ruling-111-executed.md:284-297`), same day as the mypy fork.

Both forks were answered in prose at the *same* rev (`n:28`, rev 17) and both sat unfiled for
roughly a month until the same later ruling (`RULING-111`) closed them together — a single
in-chat verdict episode producing two long-lived citation gaps.

## §5. Blocked / held / deferred items, and whether a ruling landed

| Item | First raised | Held/blocked status | Ruling landed | Gap |
|---|---|---|---|---|
| mypy gate-scope (`f1c0f9ea`, §4) | rev 7, `n:18` | HELD, restated every rev through `n:11`/rev 32 | `RULING-111` (2026-08-15) | 24+ days unfiled after in-chat answer |
| hygiene-check gate-widening (§4) | rev 15, `n:26` | HELD | `RULING-111` s2/s2a | same episode as above |
| Duplicate `RULING-041`/`RULING-042` | rev 26, `n:05` | escalated same-day, Master dedupe'd via commit `cfbae9c` same day | `RULING-069`, filed **4 days later** (2026-07-23 vs. commit landed 2026-07-19), per `zeo --inbox` | citation-lag, not decision-lag |
| RULING-034/041 header-class retirement stranded on an orphaned `chore/repo-hygiene` branch, never merged to `main` | found `quackverse-repo-hygiene-SOW-62-e501-banner-escalation.md` (n:62, 2026-08-16) | two `status: ACTIVE` rulings false as applied to the trunk that binds them | `RULING-231` (amend, not force-execute) same day | resolved same-day once found |
| SOW-58's rebase-authority escalation (a stream correctly declined to rebase/force-push its own branch per `WORK-REPO.md`/RULING-007/`BOOT-SUBAGENT.md`) | `n:58`, 2026-08-15 | BLOCKED-EXTERNAL (explicit `abweichung` field) | `RULING-232`, next day | same-day-to-next-day |
| `makefile-hardening` charter (§2a) | rev 2–3 | never formally HELD, just never chartered | none found | still open, ~34 days |
| `pandoc-test-repair` charter (§2b) | rev 14 | routed repeatedly, never spawned | none found (RULING-111 re-routes, doesn't charter) | still open, ~32 days |
| fleet-wide `.claude`/`.agents` drift (§2d) | `n:52`, 2026-08-15 | named, scoped out | none found outside `quackverse` | still open |
| `env_init.py` real bug (§2f/§3) | `n:54`, 2026-08-15 | "a follow-on charter is owed" | none found | still open |

## §6. On the sibling `quackverse-lint-mypy-backlog` stream — checked for un-cited duplicate effort, none found

This chain's tail overlaps heavily in time and subject matter with `quackverse-lint-mypy-backlog`
(spawned as RULING-228's Cluster F). Checked explicitly for the un-cited-convergence pattern this
program has found elsewhere this session (`coverage-90`/`lint-mypy-backlog`): **not found here.**
`quackverse-repo-hygiene-SOW-62-e501-banner-escalation.md`'s own `requested_by` field cites
*"the 261 QV-LLM-banner-generated E501 hits named in `quackverse-lint-mypy-backlog-SOW-03` section
E and RULING-228 section 3"* by name — a direct, explicit cross-stream citation, not a rediscovery.
`grep -l "231\|repo-hygiene" projects/quackverse/sow/lint-mypy-backlog/*.md` returns multiple hits
(`lint-mypy-backlog`'s own `SOW-01`, `SOW-05`, `SOW-10` — the last one titled
`chore-repo-hygiene-branch-salvage-seed`, a direct reference to this chain's orphaned branch —
plus several later revs citing RULING-231). Both chains' rulings (RULING-228 itself, plus the
per-cluster rulings) are ACTIVE and internally consistent with each other on disk
(`projects/quackverse/ruling/`, spot-checked this session: `RULING-111/118/226/227/228/230/231/232`
all `ACTIVE` except `034`/`041` which are `AMENDED`, matching what the chain's own later revs
claim about them). **No un-cited duplicate work found between these two streams.**

## Self-check (re-grepped before filing)

Every citation above was re-grepped against the live file on disk in this session, not carried
from memory; the representative example is recorded in the ledger's `check:` field above. `zeo
--locate quackverse-repo-hygiene .` immediately before writing this frontmatter: `latest
n:68/rev:67`, `YOUR NEXT n:69 supersedes:68` — matches what is written here. `zeo --inbox
quackverse-repo-hygiene`: `0 truly open · 5 answered-by-ruling · 13 resolved`, consistent with a
chain that has no live escalation blocking this recon.

— repo-hygiene-archaeology, 2026-08-16
