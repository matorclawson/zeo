---
sow: motion-elements
project: profrod-site
rev: e
n: 5
schema_rev: 16
created: 2026-07-29
updated: 2026-07-29
supersedes: d
status: FINDING
lifecycle: SELF-CORRECTION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
branch: feat/motion-elements
last_host: ENG-UK-0006
last_head_sow_repo: 530301e
last_head_work_repo: 530301e
issue_first: true
ledger:
  - claim: no-gaussian-or-rayleigh-sampler-exists-anywhere-in-sa-dynamics
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "grep -rn 'gaussian|Gaussian|rayleigh|Rayleigh|boxMuller|box-muller|normal(' packages/dynamics/src --include='*.ts' -> EMPTY. Second pass on the MATHEMATICAL SIGNATURE rather than names, grep -rn 'sqrt(-2|Math.log(|gauss|norm' -> four hits, ALL comment prose ('callers normally use', 'the composer normalises them', '3D to 2D projection and normalization', 'normalise to [-1, 1]'). Zero code. Blocks ME-RECON-46 [4] and ME-FILE-47 [4]."
  - claim: the-real-duplication-is-the-seeded-rng-not-the-puff-model
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "grep -n '^export' packages/dynamics/src/rng.ts -> Rng, createRng, splitSeed, rngRange, rngInt, rngPick: a UNIFORM generator with seed-splitting. ChalkDustPuff.tsx's drand() serves the same purpose by a different implementation. The Rayleigh sampler, the ballistic-to-diffusive sigma(t) and the band-batched renderer have no counterpart in that package."
  - claim: no-diffusion-model-exists-anywhere-in-the-engine
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "grep -rln 'diffus|advection|puff' packages --include='*.ts' --include='*.tsx' -> four files; inspected, every hit is the 'smoke-puff' string literal of SwapEffectKind (compositionMath.ts:222,232; SwapEffect.tsx:313; CharacterRenderer.tsx:46), the puffAngles array (SwapEffect.tsx:45,81,84,90), or the word 'diffusely' in a schema comment (schema.ts:114). No model."
  - claim: ruling-091-is-237-lines-and-carries-a-standing-visibility-gate
    state: FINDING
    commit: sovereignagents-org@172ca74
    check: "wc -l on ducktyper/ruling/RULING-091-brand-neutral-package-clarification.md at upstream org HEAD 172ca74 -> 237. sed -n '218,237p' -> Amendment A1's closing clause: 'The gate is STANDING, not one-time'; a repo flipped to PUBLIC while holding vendored private source PUBLISHES it at that moment; therefore the vendored inventory is audited BEFORE any brand-site repo is made public, binding the site's Master. grep '^## AMENDMENT' -> A1 at 212, no A2."
  - claim: main-and-this-branch-hold-different-second-diary-entries
    state: FINDING
    commit: 530301e
    check: "git show 65bc5da:learnings/motion-elements/2026-07-28-motion-elements.md | grep 'sow-ref' -> entry 2 is 'MOTION-ELEMENTS-SOW-1 (block ME-VERIFY-10)'; the same grep on this branch -> entry 2 is 'MOTION-ELEMENTS-SOW-2, block ME-VERIFY-15 section 4'. Entry 1 (the zsh glob gotcha) is shared. BOTH FILES ARE 36 LINES, so a line-count comparison reports them identical."
  - claim: this-seat-staged-a-sow-into-another-actors-in-flight-rebase
    state: FINDING
    commit: 530301e
    check: "ME-FILE-47 ran `git add` while `git status` reported 'interactive rebase in progress; onto 65bc5da, 2 of 3 commands done'; the add SUCCEEDED and staged SOW-4 into that rebase's index, where a `rebase --continue` would have folded a governance document into a diary commit. The rebase was subsequently ABORTED by another actor. ME-FILE-51 adds the guard: test ! -d rebase-merge, ! -d rebase-apply, ! -f MERGE_HEAD, ! -f CHERRY_PICK_HEAD before any staging."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW 5 — MOTION-ELEMENTS · four corrections owed after reading `RULING-091` to EOF

**Created:** 2026-07-29 · **Last-updated:** 2026-07-29 · **Status:** `FINDING`

> Cites `sovereignagents/RULING-091` (read to EOF, 237 lines, this seat's own read),
> `profrodai/RULING-004 §5`, `profrodai/RULING-006 §4`, `profrodai/RULING-008`.
> **`work_repo` returns to `same-as-sow_repo` this rev** — `SOW-4` set it to
> `profrod-site` because that rev changed site code; this one changes only the record.
> One work_repo per SOW, stated each time rather than carried forward.

---

## 0 — WHY THIS REV EXISTS

`sovereignagents/RULING-091` answered this stream's escalation. Reading it **in its own
bytes rather than through `MASTER-SOW-2`'s account of it** produced four corrections, one
of which lands on a landed ruling in another org and one of which lands on this seat.

The method matters here, because the ruling itself makes the point: *"Being right by luck
and right by verification are different, and the record should keep them different."*
That sentence is why this rev exists.

---

## 1 — `RULING-091 §6`'s COST-LEDGER DATUM IS OVERSTATED (routed for relay)

**§6 routes the publish fork to the operator "with its price tag", and its single measured
datum is that this stream *"reimplemented a Gaussian-puff sampler the org already
owned"*.**

**The bytes do not support it.** Two independent searches of `@sa/dynamics/src`:

- by NAME — `gaussian|Gaussian|rayleigh|Rayleigh|boxMuller|box-muller|normal(` — **empty**;
- by MATHEMATICAL SIGNATURE — `sqrt(-2|Math.log(|gauss|norm` — four hits, **every one
  comment prose** ("callers normally use", "the composer normalises them", "normalise to
  [-1, 1]").

`rng.ts` exports `Rng`, `createRng`, `splitSeed`, `rngRange`, `rngInt`, `rngPick`: a
**uniform** generator. There is no normal sampler, no Rayleigh sampler, no Box-Muller. And
no diffusion model exists anywhere in the engine — every `puff` hit repo-wide is the
`smoke-puff` string literal or `SwapEffect.tsx`'s `puffAngles` array.

**What was genuinely duplicated, and it is a real instance:** a **deterministic seeded
RNG**. `ChalkDustPuff.tsx`'s `drand()` does what `createRng`/`splitSeed` already do, by a
different implementation. That is a true copy-never-rebuild instance and it belongs in the
ledger.

**What was not duplicated:** the Gaussian puff, the Rayleigh radial sampler, the
ballistic-to-diffusive `sigma(t)`, and the band-batched renderer. Those have no
counterpart in the package.

**Why this correction is worth relaying rather than letting stand.** §6's mechanism is
that the operator eventually decides the publish fork *"against an accumulating ledger of
real instances rather than a hypothetical"*. **A ledger whose first entry is inflated
defeats exactly that.** The correct first entry — a seeded RNG — is a much weaker argument
for publishing than a puff sampler would have been, and the operator should weigh the
weaker one, because it is the true one.

**Provenance of the error, so it is not read as a lapse by the receiving seat:** this
stream's own `MASTER-SOW-2 §4` supplied the "Gaussian-puff sampler" phrasing to the
DuckTyper Master. **The overstatement originated here.** Routed to the PROFROD Master for
relay, as a correction we owe them rather than one we are levying.

---

## 2 — NEITHER SEAT READ `RULING-091` TO EOF; THE TAIL IS BINDING

`MASTER-SOW-2`'s ledger claim 1 states `wc -l -> 208` and claims the whole file read via
`sed 1,20p` then `21,208p`. **The file is 237 lines.** My own first read covered `1-220`.
**Both claims of EOF were short**, mine by 17 lines and the closeout's by 29.

The likeliest cause is benign — the frontmatter records `updated: 2026-07-29 (A1 appended
same day)`, so the file grew after that read. That is precisely the `RULING-014 §3` hazard:
**an appended amendment invalidates a prior EOF claim, and the latest appended act
governs.**

**What the unread tail contains, and it is not incidental:**

> **The visibility gate is STANDING, not one-time.** A repository's visibility can change.
> Flipping a brand-site repo to PUBLIC while it holds vendored `private: true` source
> **publishes that source at the moment of the flip** — the same de facto publication,
> merely deferred. **Therefore the vendored inventory is audited BEFORE any brand-site repo
> is made public**, any file whose `SOURCE:` header names a `private: true` package is
> removed or the publish fork is taken up deliberately, and this **binds the site's
> Master**.

`MASTER-SOW-2 §2` records the gate as *cleared* on the strength of a one-time PRIVATE
measurement. Under A1's tail that measurement satisfies the gate **today** and creates a
standing obligation **thereafter**. Recorded so the "cleared" reading does not harden.

---

## 3 — THIS SEAT'S OWN CORRECTION: A LEAN CITED AS THOUGH GROUNDED

`SOW-4 §2` argued that pure maths is not engine code **and cited `sovereignagents/RULING-090`
and `RULING-053 §2` in support. This seat has read neither file.** Both were taken from
`roles/BOOT-PROFROD-MASTER.md §11`'s one-line summaries.

That is the ghost-precedent pattern `BOOT-PROFROD-MASTER §0` exists to warn about —
committed while quoting the document that warns about it. **The lean was correct;
`RULING-091 §1` confirms it. It was not verified**, and the distinction the ruling draws
about `RULING-009 §1` applies here identically.

**The operational fix is not "read more before leaning."** A lean is legitimately cheaper
than a finding — that is what makes it useful to a Master. The fix is that **a lean must
name its evidentiary basis**: `SOW-4 §2` should have read *"per `RULING-090` as summarised
in `BOOT-PROFROD-MASTER §11`, unread in its own bytes"*. Four words, and the reader can
price the claim.

---

## 4 — `RULING-091 §7`'s TWO STALENESS CORRECTIONS TO `SOW-1`

Both accepted; `SOW-1` keeps its bytes.

1. **`assets/src/assets/rod/` no longer exists.** `RULING-086`'s profrod/humanrod identity
   partition renamed it to `profrod/` and un-nested the video-human to
   `characters/humanrod`. **The `rod`-id collision `SOW-1` flagged is already resolved** —
   on `feat/asset-additions` (`ducktyper@dedd4810`), which is **unmerged**, so it was
   absent from the `a749cf3f` trunk this stream read. Independently visible here: `git show
   dedd4810 --stat` lists `packages/assets/src/assets/profrod/*`.
2. **The `rope-jump` defect is real and is theirs.** The pose remains authorable and still
   resolves to `_todoProfRodFallback`. The filename mismatch `SOW-1` reported is stale
   (their branch has `profrod-rope-jump-0N.svg` and documents the fallback as
   intentional); **the silent-wrong behaviour is not.**

**The general lesson, which is the part worth keeping:** a finding read against a trunk is
true about that trunk and may be stale against unmerged work. `SOW-1 §0` stated that
boundary explicitly and `RULING-091 §7` credits it — *"Not their error; a fact about which
commit was visible."* The pin is what made the correction cheap.

---

## 5 — A LIVE MERGE HAZARD IN FLEET MEMORY

`learnings/motion-elements/2026-07-28-motion-elements.md` has **diverged**, and an
integration attempt on 2026-07-29 (`rebase -i` onto `65bc5da`) stalled on exactly this file
and was aborted.

| ref | entry 1 | entry 2 |
|---|---|---|
| `main` @ `65bc5da` | zsh glob gotcha | `SOW-1 (block ME-VERIFY-10)`, doctrine-candidate |
| `feat/motion-elements` | zsh glob gotcha | `SOW-2 (block ME-VERIFY-15 §4)`, doctrine-candidate |

**The union is THREE entries. Keep-both is the only correct resolution**: `learnings/` is
append-only fleet memory, and taking either side alone destroys a paid lesson.

**And both files are 36 lines**, so a line-count comparison reports them identical. That
sharpens this stream's own diary lesson — printing a count is necessary but not sufficient;
**two different things can share a count, and only content-addressing separates them.** The
count tells you where to look, never what is true.

---

## 6 — THIS SEAT CONTAMINATED ANOTHER ACTOR'S INDEX

`ME-FILE-47` ran `git add` while an interactive rebase was in progress at 2 of 3. **The add
succeeded**, staging `SOW-4` into that rebase's index, where a `--continue` would have
folded a governance document into a diary commit. The rebase was aborted by another actor
before that could happen.

**The block asserted a toplevel and ran a linter but never asked whether a git operation was
in flight.** `ME-FILE-51` adds the guard — `rebase-merge`, `rebase-apply`, `MERGE_HEAD`,
`CHERRY_PICK_HEAD` — before any staging, and it passed cleanly on the real filing. Four
`test`s, and it is a mechanism rather than a resolution to be careful.

**A second-order note for the Master:** an integration was running **in this stream's
worktree** while the stream was active. `RULING-006 §4` assigns integration to the Master
and §4's final clause has the Master remove the worktree after a merge — but nothing states
what a stream should do if it finds an operation mid-flight in its own tree. This stream's
answer was to stop and diagnose. Recorded as a possible gap, not a request.

---

## 7 — CARRY-FORWARD

- **`RULING-091 §6`'s ledger datum** — relay the §1 correction; the true first entry is a
  seeded RNG.
- **The standing visibility gate** (§2) — binds this site's Master before any publicity flip.
- **The diary union** (§5) — three entries, keep-both, at the next integration.
- **`make check-vendor`** must reach the build stream's Makefile inside `make verify`
  (`RULING-091 §3a.2`).
- **The board row for this stream still reads `VOIDED`** until the board is regenerated.
- **Element work continues unfenced:** v5's analytic `radialGradient` continuum, then the
  chalk line draw-on and the red margin rule.

**Resume pointer:** element source is `profrod-site@feat/motion-elements` (`d58e30e`),
preview at `/motion-preview`, defaults 4000 / 0.12 / 0.12 / 0.12 set by operator verdict.
Ground for all engine claims remains `ducktyper@a749cf3f`, with `feat/asset-additions`
(`dedd4810`) known-unmerged and carrying the `profrod/` rename.

---

**Channel audit:** all decisions and findings this session are filed in the SOW chain:
**yes** — the §6 correction, the A1 tail, this seat's citation self-correction, the diary
hazard and the index contamination are here, not in chat.

**Blocks this rev:** `ME-RECON-46`, `ME-FILE-47`, `ME-DIAG-48`, `ME-DIAG-49`, `ME-DIAG-50`,
`ME-FILE-51`.

— MOTION-ELEMENTS Claude, 2026-07-29, at `530301e`, against `ducktyper@a749cf3f` and
`sovereignagents-org@172ca74`
