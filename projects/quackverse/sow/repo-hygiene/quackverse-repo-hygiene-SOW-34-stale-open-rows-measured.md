---
sow: quackverse-repo-hygiene
project: quackverse
rev: 33
n: 34
schema_rev: 17
created: 2026-08-07
updated: 2026-08-07
supersedes: 32
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: same-as-sow_repo
branch: main
last_host: rodbot
last_head_sow_repo: 2e13f28
last_head_work_repo: same-as-sow_repo
done_when: |
  zeo --inbox quackverse-repo-hygiene | grep -q "9 truly open"
  # (this SOW closes ZERO rows -- only Master's ruling can -- and this SOW's own
  # body carries a verdict + quoted question text for all 9, plus the f1c0f9ea
  # fork text reproduced in full)
restaufwand: 0
ledger:
  - claim: chain-tail-is-rev32-not-filename-order-and-the-locate-tool-mis-derives-it
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "Read frontmatter of all 32 files on disk (rev: field). True chronology: n:12(rev1)..n:22(rev11)..n:23(rev12)..n:31(rev20)..n:33(rev21)..n:32(rev22)..n:02(rev23)..n:11(rev32). Highest rev on disk is 32, filed as n:11 (quackverse-repo-hygiene-SOW-11-push-scope-self-correction.md, status HELD). `zeo --locate` reports latest as n:33/rev:21 and suggests YOUR NEXT n:34 supersedes:33 -- the n:34 increment is correct (fresh, unused) but supersedes:33 is WRONG: it points at rev 21, not the true tail rev 32. The tool appears to pick highest-n-by-filename as latest rather than walking the supersedes/rev chain, so it inherits the exact n/rev inversion this chain already carries. This SOW uses supersedes:32 (the true tail's rev), not the tool-suggested 33, per RULING-014 s3 (latest appended act governs) and CLAUDE.md s3 (live bytes win over a tool's derived summary)."
  - claim: no-sow-01-ever-existed-in-this-chain
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "git log --all --diff-filter=A --name-only -- 'projects/quackverse/sow/repo-hygiene/*' | grep -i 'SOW-01[^0-9]' -> EMPTY. No file matching *SOW-01* was ever added under this stream's chain dir, under this name or a prior one. The chain's true first filing is n:12 (rev1, legacy_name SOW-RepoHygiene-baseline-Rev1.md, the charter)."
  - claim: nine-open-rows-read-to-eof-and-classified
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "All 9 SOWs zeo --inbox reports OPEN (SOW-13,14,15,18,20,21,25,26,27) read to EOF. See body sections 1-9 for per-row quoted question, ruling/event search, and verdict. Rulings checked against disk: quackverse/RULING-001,002,025,034,041,042(VOIDED),050,069,070 plus org/RULING-048(VOIDED),049(ACTIVE),109. Grepped both ruling/ dirs for explicit_package_bases, 'make typecheck', 'is not a valid Python package name', quack-core/src/__init__.py, gate-widening, hygiene-check, fakery, f_locals, mock_fs -- zero landed rulings match any of them."
  - claim: f1c0f9ea-fork-text-reproduced-and-status-confirmed-unruled
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "grep -rl f1c0f9ea across the chain -> SOW-18(rev7,OPEN),19,22,23,10(rev31),11(rev32,the true tail). Fork first posed SOW-18 (2026-07-14); SOW-11 s E (rev32, 2026-07-23) states verbatim 'HELD remains on the f1c0f9ea gate-invocation fork, already with Master - not re-escalated here.' SOW-10 s B (rev31) states the underlying gate target (make typecheck) still aborts rc=2 'quack-core is not a valid Python package name' and calls it 'a live fork, not a new finding.' No ruling file addresses it (grep above). Unruled from 2026-07-14 to at least 2026-08-07 (today) = 24 days from first posing, 15 days since its last restatement at rev32."
  - claim: hygiene-check-gate-widening-fork-is-a-second-unfiled-live-doctrine-question
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "SOW-26 (rev15) poses Option A (delete gate-visible 10 only) vs Option B (delete all fakery + widen hygiene-check's detection patterns). SOW-28 (rev17, HANDOVER/CLOSEOUT-RECORD) records an IN-CHAT verdict ('B on the code. Gate-widening UNBUNDLED... Authorized: ONE recon block') but grep of both ruling/ dirs for hygiene-check|fakery|f_locals|mock_fs|gate-widening returns ZERO landed rulings, and grep of SOW-29 through the true tail SOW-11(rev32) for the same terms returns ZERO -- the deletion was never executed in the chain either. Same unfiled-chat-ruling pattern RULING-050 itself exists to correct (SOW-09 refused to grind against an unfiled chat verdict on mypy clusters; RULING-050 is that filing) -- here the analogous filing never happened."
---

# SOW -- Repo Hygiene -- Rev 33 (n:34) -- FINDING: the 9 stale OPEN rows measured, doctrine/state split, f1c0f9ea fork text recovered

**Created:** 2026-08-07 -- **Last-updated:** 2026-08-07 -- **Status:** FINDING -- **Lifecycle:** RECON -- **Supersedes:** Rev 32 (n:11, `quackverse-repo-hygiene-SOW-11-push-scope-self-correction.md`)

**Commissioned by MASTER(quackverse) on 2026-08-07** as a corpus-read measurement sweep over this stream's 9 stale OPEN board rows. No `requested_by:` filename is cited in frontmatter because the commission was a spawn message, not a filed artifact -- per RULING-109 s3's own rule ("if no asking artifact exists, the field is omitted, never populated with a plausible path"), inventing one here would be exactly the ghost-citation class RULING-204 gates. This SOW rules nothing; every verdict below is evidence for Master's ruling, not a decision.

## Preamble finding: the chain's true tail, and why `zeo --locate`'s suggestion was not followed literally

Reading frontmatter off every one of the 32 files on disk (not the tool's derived summary) confirms the spawn brief's warning: `n:`/`rev:` are inverted. Files n:12..n:22 carry rev 1..11 (2026-07-13/14); n:23..n:31 carry rev 12..20 (2026-07-14..16); n:33 carries rev 21 and n:32 carries rev 22 (both 2026-07-19, filename-order and rev-order cross here); n:02..n:11 carry rev 23..32 (2026-07-19..23). **The true tail by rev chronology is rev 32 = n:11 = `quackverse-repo-hygiene-SOW-11-push-scope-self-correction.md`, status HELD, dated 2026-07-23.**

`zeo --locate quackverse-repo-hygiene` reports `latest: quackverse-repo-hygiene-SOW-33-baseline.md n:33 rev:21` and suggests `YOUR NEXT n:34 supersedes:33`. The `n:34` half is correct (a fresh, unused integer). **The `supersedes:33` half is wrong** -- it points at rev 21, seventeen SOWs and nine days short of the actual tail (rev 32). The tool appears to derive "latest" from the highest filename number rather than walking the `supersedes:`/`rev:` chain, so it inherits the exact inversion this chain already carries and would have forked the chain at the wrong point had I trusted it literally. Per CLAUDE.md s3 (live bytes win over a tool's derived summary, over docs, over memory) and RULING-014 s3 (the latest *appended* act governs), this SOW carries `rev: 33, supersedes: 32, n: 34` -- the fresh `n` the tool named, chained onto the true tail the raw bytes show. **Flagging this as a `zeo --locate` defect for Master/the tool's owner**, not fixing it myself (I rename nothing, per RULING-016 s5 and DS-6).

**Also confirmed: no `SOW-01` ever existed in this chain.** `git log --all --diff-filter=A` for any `*SOW-01*` path under this chain dir returns empty, under any name, current or legacy. The true first filing is n:12 (rev 1, the charter, legacy name `SOW-RepoHygiene-baseline-Rev1.md`).

## The 9 rows, one at a time

For each: the fork as the SOW itself posed it (quoted), whether a landed ruling answers it, whether later chain events mooted it, and my verdict.

### 1. SOW-13 (rev 2, 2026-07-13)
> "Ruling A -- branch vs direct-on-main... Ruling B -- the 'perfect Makefile' mandate: this stream, or a new charter?"

Two process rulings requested (plus an FYI finding on a dead `arch-check` Makefile fallback). **Verdict: MOOT-BY-EVENTS.** rev 5 (SOW-16) ledger row `branch-cut-chore-repo-hygiene`, state SHIPPED, commit `717ea120`: `git checkout -b chore/repo-hygiene` executed "per Master ASK-1." rev 6 (SOW-17) ledger row `archcheck-dead-fallback-dropped`, state SHIPPED, commit `b7c8c589`, executes the Makefile fix that fell out of the ASK-2/ASK-3 split ruling. Both asks landed as code within 4 revs. No durable doctrine survives this row -- it was a one-time process choice for one branch cut.

### 2. SOW-14 (rev 3, 2026-07-13)
> "ASK 1 -- branch or direct-on-main? ... ASK 2 -- scope of the perfect Makefile mandate? ... ASK 3 -- the arch-check fix form (only if ASK 2 folds it into this stream)."

A verbatim restatement of SOW-13's two asks plus the FINDING, formalized as an explicit adjudication request. **Verdict: MOOT-BY-EVENTS**, identical evidence to SOW-13 (rev 5/6 execution above). rev 4 (SOW-15) itself records "Master ruled Rev 3 all three asks" before this row was ever separately re-litigated.

### 3. SOW-15 (rev 4, 2026-07-13)
> "RULING 1 -- mypy Stage-3 invocation broken... Ask: (a) approach config/invocation vs py.typed; (b) is adding py.typed in-scope here or repo-restructure/makefile-hardening... RULING 2 -- hygiene-check 6 sites are a behavioral code change, not a lint fix... Ask: this stream (required for green) or escalation."

**Verdict: MOOT-BY-EVENTS**, both halves. RULING 1 (config-fix, py.typed out of scope): SHIPPED at rev 7 (SOW-18), commit `f1c0f9ea`, ledger claim `mypy-config-package-mode-RULING-1` -- "mypy_path + explicit_package_bases added... py.typed NOT added (fenced)." RULING 2 (this-stream's-to-execute vs escalate): answered at rev 14 (SOW-25) opening line of rev 15 (SOW-26): "Master ruled the SPLIT and the sequencing (RULING-2 deletions first, no test authoring, enumerate what breaks)." **Caveat:** RULING-2's *content* (what exactly gets deleted, and whether the gate itself should be widened) forked further and is tracked live under row 8 below (SOW-26) -- that deeper question is NOT closed by this row's mootness.

### 4. SOW-18 (rev 7, 2026-07-14) -- **the `f1c0f9ea` fork, first posing**
> "**Given** the gate typecheck target (Makefile:219) runs `PYTHON -m mypy SRC TESTS examples/`... **The constraint (proven)** mypy CLI refuses `-p` combined with file/dir paths... **Options I see:** Option A -- ruled-literal, src-only... Option B -- drop the stray `quack-core/src/__init__.py`, keep the path-way invocation (my lean)... Option C -- split invocation."

**Verdict: STILL-LIVE.** See the dedicated fork section below -- this is the fork SOW-11 (rev 32, the true tail) still names as HELD. **Flagging as a DOCTRINE question per RULING-070 s4**: whether `make typecheck`'s gate scope is permanently narrowed (a real DoD reduction under SCOPE-REDUCTION-PROHIBITION) is a gate-definition rule, not a fact about this stream's state.

### 5. SOW-20 (rev 9, 2026-07-14)
> "Option A -- `-p quack_core`, src-only (the only non-structural option)... Option D (NEW, surfaced by recon) -- mypy config override for the hyphen dir, full scope, no file deletion... **UNVERIFIED**."

The same fork as row 4, narrowed: B and C eliminated by recon (Chesterton-gate failure for B; identical walk-up abort for C), leaving A vs D. **Verdict: STILL-LIVE, same underlying question as SOW-18 -- not a separate fork, its second restatement.** Same closing evidence (none) applies.

### 6. SOW-21 (rev 10, 2026-07-14) -- three items bundled
> (a, carried) "The mypy fork (Rev 9: A vs D, B+C eliminated) remains OPEN and independent of this."
> (b) "Shape-1: prove the loop on ONE clean file first -- envelopes/result.py... [vs] Shape-2: whole contracts area in one batch."
> (c) "F-a: per-file/per-pattern ignore in config... F-b: `# noqa: E501` inline... F-c: route to whoever owns the QV-LLM stamper."

**Verdict: MIXED, three separate sub-questions.**
- (a) mypy fork: **STILL-LIVE**, duplicate of rows 4/5.
- (b) batch shape: **MOOT-BY-EVENTS** -- rev 11 (SOW-22) ledger: "Loop proven on result.py first (Shape-1) then scaled." Shape-1 was adopted and became the standing method for the rest of the E501 grind.
- (c) generated-banner handling: **MOOT-BY-EVENTS** at rev 11 (SOW-22, commit `0fe99365`, "F-a config: 4 QV-LLM banner ignores... Master-pre-ruled for tree-wide reuse") **and durably ANSWERED-BY-RULING `quackverse/RULING-034`**, which retires the QV-LLM header-class generator at source -- a strictly stronger fix than F-a's transitional suppress, and which explicitly `supersedes: "025"` (the ruling that had ratified the transitional-suppress answer this SOW's own F-a/F-c options were angling toward). Both the interim code and the durable ruling exist; this sub-question is doubly closed.

### 7. SOW-25 (rev 14, 2026-07-15)
> "**SPLIT RECOMMENDED** -- RH-scope (mine, now): delete the 10 detection sites; run the suite; enumerate EXACTLY which tests fail and why... New-scope (chartered separately): repair/author the exposed tests... **Sequencing request:** RULING-2's deletions BEFORE pandoc/llms E501, because they collide."

**Verdict: MOOT-BY-EVENTS.** rev 15 (SOW-26) opens: "Master ruled the SPLIT and the sequencing (RULING-2 deletions first, no test authoring, enumerate what breaks). Executing that ruling's FIRST step..." -- both the split and the sequencing were ruled (in-chat) and acted on at the very next rev. What that first step then *revealed* (a second, deeper fork about what "deletion" means) is a new question, tracked at row 8 -- it does not reopen this one.

### 8. SOW-26 (rev 15, 2026-07-15) -- **the hygiene-check gate-widening fork**
> "**THE FORK (one sentence): does RULING-2 mean 'make the grep green' or 'remove test-fakery from production'?**... **(A) Literal:** delete the 10 gate-visible sites; Stage 5 green... **(B) Behavioral (my lean):** delete all test-fakery in the 3 affected files (the 10 + value-based + mock duck-typing, ~6 more sites), AND widen `hygiene-check`'s patterns so the gate can see what it just cleaned."

**Verdict: STILL-LIVE, and a second unfiled doctrine question.** rev 17 (SOW-28, HANDOVER/CLOSEOUT-RECORD) records an **in-chat** verdict: *"Fork 1 -- RULING-2 deletion shape: B on the code. Gate-widening UNBUNDLED... Authorized: ONE recon block [to test a scoped pattern; fire-proof it; false-positive-audit it; land as its own commit, or file the residual gap]."* But: (1) grepping both `ruling/` directories for `hygiene-check`, `fakery`, `f_locals`, `mock_fs`, `gate-widening` returns **zero landed rulings** -- exactly the unfiled-chat-verdict gap that RULING-050 itself exists to close for the mypy-cluster case (SOW-09 refused to treat a chat ruling as citable and forced the filing; the analogous filing was never done here), and (2) grepping every subsequent rev through the true tail (SOW-29 through SOW-11/rev32) for the same terms returns **zero** -- the deletion itself was never executed in this chain either. Both the ruling-as-filed-artifact and the ruling-as-landed-code are absent. **This is a gate-definition question in the stream's own words ("a doctrine edit wearing a Makefile costume")** -- exactly the class RULING-070 s4 says must be re-raised on its own merits, never treated as answered by a row closing.

### 9. SOW-27 (rev 16, 2026-07-15)
> "this brief does not replace them, it makes them rulable in one pass" -- restates **FORK 1** (= row 8's A/B) and **FORK 2** (= rows 4/5's A/D) verbatim, side by side, for one ruling pass.

**Verdict: not a new question -- a packaging of rows 4/5 and 8.** Its own resolution is exactly theirs: both **STILL-LIVE**, for the reasons given above.

## The `f1c0f9ea` fork, reproduced in full (rows 4/5/6a/9's shared question)

**As first posed, SOW-18 (rev 7, 2026-07-14):**

> **Given** the gate typecheck target (Makefile:219) runs `PYTHON -m mypy SRC TESTS examples/` -- three scope targets `quack-core/src`, `quack-core/tests`, `examples/`.
>
> **The constraint (proven, RH2-MYPY-03)** mypy CLI refuses `-p` combined with file/dir paths (`May only specify one of module/package, files, or command`). So the ruled `-p quack_core` form is src-only; it cannot cover tests + examples in the same invocation.
>
> **Root cause of why the path-way form ever failed (byte-grounded)** there is a stray `quack-core/src/__init__.py` (174 bytes, dated Jan 13 2026). No sibling src root has one... That `__init__.py` makes mypy treat `src` itself as a package and derive the parent name `quack-core`, an illegal Python identifier -> the abort.
>
> **Options:** A -- ruled-literal, src-only (narrows the gate). B -- drop the stray `__init__.py`, keep the path-way invocation, full scope (my lean, pending Chesterton recon). C -- split invocation (`mypy -p quack_core` for src, plus a second `mypy quack-core/tests examples/` line).

**Narrowed at SOW-20 (rev 9)** after recon: B **failed its Chesterton gate** (the file is packaging-dependent per `pyproject.toml:118,121`, is tooling-generated across 585 files so removal doesn't survive regeneration, and doesn't even block the ruled form -- `-p quack_core` already resolves with it present). C is **dead** (`mypy quack-core/tests examples/` hits the identical `quack-core is not a valid Python package name` walk-up abort; `examples/` isn't a package and `tests` is hyphen-pathed, so neither is `-p`-reachable). Left standing: **A** (`Makefile:219` -> `$(PYTHON) -m mypy -p quack_core`, accepting that `quack-core/tests` and `examples/` permanently lose mypy coverage -- a real DoD reduction) vs **D** (an unverified `[[tool.mypy.overrides]]`/namespace config that might resolve path-way past the hyphenated dir without narrowing scope).

**Where it stands at the chain's true tail, SOW-11 (rev 32, 2026-07-23), s E:**
> "HELD remains on the `f1c0f9ea` gate-invocation fork, already with Master - not re-escalated here."

And SOW-10 (rev 31), s B:
> "`make typecheck` fails rc=2 with `quack-core is not a valid Python package name`... Commit `f1c0f9ea` - this stream's own earlier work - records that exact abort and states 'Makefile invocation and scope forked to master pending ruling.' It is a live fork, not a new finding."

**No landed ruling addresses it.** In-chat, rev 17 (SOW-28) recorded "A ratified as interim + ONE D recon + hyphen-dir root routed [to repo-restructure]" -- but by rev 31, nine revs and eight days later, `make typecheck` (the actual gate target) still aborted exactly as before, meaning neither the Makefile edit nor the D recon was ever executed, and no RULING file exists citing either disposition. **The `mypy -p quack_core` invocation the stream uses for its own cluster-grind measurements (RULING-050's "mypy-A", and RULING-109 s4's spawn-gate predicate) is a working convention adopted informally for internal measurement purposes -- it is not the same thing as `make typecheck` passing, and the gate itself remains broken.** Unruled 2026-07-14 -> at least 2026-08-07 (today): 24 days from first posing, 15 days since its last restatement at rev 32.

## The doctrine/state split (the deliverable this sweep exists to produce)

**Closeable on terminal/event-state grounds** (RULING-070 s2-s3 pattern -- events already answered these, in-chain, with landed commits or immediately-acted-on chat rulings): rows 1, 2, 3, 7, and the (b)/(c) sub-parts of row 6.

**Must be answered on the merits -- durable doctrine questions that outlive this stream's rows** (RULING-070 s4: "closing a row is not answering a question"):
1. **The `f1c0f9ea` mypy gate-scope fork** (rows 4, 5, part of 6, part of 9) -- does `make typecheck`'s permanent scope narrow to src-only, or is a full-scope config resolvable? A gate-definition rule.
2. **The `hygiene-check` gate-widening fork** (row 8, part of 9) -- should the hygiene gate's own detection patterns extend to value-based and mock-duck-typing test-fakery, not just its three current mechanisms? A gate-definition rule, in the stream's own words "a doctrine edit wearing a Makefile costume."

Both were given verdicts **in chat** at rev 17 (SOW-28) but **neither was ever filed as a citable RULING**, and the mypy one was never even executed as the Makefile edit it named. Per this stream's own precedent (RULING-050 exists precisely because SOW-09 refused to treat a chat verdict as closing a board row), both need the same treatment: a filed ruling, or explicit ratification that the chat verdict stands and instruction to execute + file it.

## Self-lint

This SOW was linted with `zeo <this-file>` before filing (CLAUDE.md s5 self-lint-before-you-file); see the commit block below for the run.

## Channel audit
All findings this session are filed in this SOW; nothing is stranded in chat. Zero rows closed by this filing -- `zeo --inbox quackverse-repo-hygiene` will still report 9 truly open after this commits, by design (only Master's ruling closes a row).

-- repo-hygiene Claude, 2026-08-07
