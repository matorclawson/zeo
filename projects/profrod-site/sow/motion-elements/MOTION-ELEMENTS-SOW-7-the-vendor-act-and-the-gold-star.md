---
sow: motion-elements
project: profrod-site
rev: g
n: 7
schema_rev: 16
created: 2026-07-30
updated: 2026-07-30
supersedes: f
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-motion-elements
branch: feat/motion-elements
last_host: ENG-UK-0006
last_head_sow_repo: b018e6c
last_head_work_repo: 068f7a3
issue_first: true
ledger:
  - claim: the-vendor-act-is-executed-under-ruling-091-section-3a
    state: SHIPPED
    commit: profrod-site@0191aff
    check: "bash src/brand-local/motion/vendor/check-vendor.sh -> '✓ rng.ts = ducktyper@a749cf3f:packages/dynamics/src/rng.ts, 1 verified, 0 skipped'. The gate extracts the source at the recorded sha and diffs it against the vendored body, so it proves EQUALITY, not mere presence. Header carries all three §3a.1 facts: SOURCE, proven-at, neutral-at-freeze."
  - claim: the-vendored-bytes-were-copied-never-transcribed
    state: SHIPPED
    commit: profrod-site@0191aff
    check: "vendor-sync.sh extracts via `git -C <ducktyper> show <sha>:<path>` on the operator's machine; no seat typed the body. authoring/stream-instruments-SKILL.md: 'An instrument rebuilt from memory is a fresh, UNPROVEN re-implementation wearing a proven one's name.' Re-running the script reconciles and bumps proven-at, which is the §3a drift-resolution act."
  - claim: the-drift-gate-exists-but-is-NOT-YET-STANDING
    state: FINDING
    commit: profrod-site@0191aff
    check: "grep -n 'check-vendor' Makefile -> NO MATCH. RULING-091 §3a.2 requires the gate to join `make check-boundary` INSIDE `make verify`. The Makefile is the BUILD stream's file (profrodai/RULING-004 §5 fence 1), so this stream shipped the mechanism and cannot wire it. Until wired, the gate runs only when invoked by hand - which is the invisible drift §3a rejects."
  - claim: createRng-falls-back-to-builtin-randomness-on-an-undefined-seed
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "git -C <ducktyper> show a749cf3f:packages/dynamics/src/rng.ts | sed -n '46p' -> `let state = (seed ?? Math.floor(Math.random() * 0xffffffff)) >>> 0 || 1;`. Found by READING the source before vendoring it, not from its export list. Consequence: every caller must pass a seed or this stream's 'no built-in randomness' property silently becomes false. GoldStar.tsx:157 therefore carries `seed = 1` as a DEFAULT rather than an optional-undefined."
  - claim: gold-star-shipped-tier-1-row-6
    state: SHIPPED
    commit: profrod-site@068f7a3
    check: "none - OPERATOR RENDER VERDICT at /motion-preview, 2026-07-30: 'the star is great'. Perceptual; charter §5 makes the operator's eyes the verdict. MECHANICAL SUPPORT for the register, which a gate CAN check: grep -c 'easeOutBack|sparkle|burst|confetti|spin' on the code with comments stripped -> 0 for every term. The banned mechanics are absent by assertion, not by promise."
  - claim: red-margin-rule-render-verdicted-tier-1-row-7
    state: SHIPPED
    commit: profrod-site@1e9e2ca
    check: "none - OPERATOR VERDICT 2026-07-30: 'let's go ahead with the margin rule as it is', accepting the ruled values of 2026-07-29 (width 100, texture 20) as rendered. No new element: MarginRule.tsx is 88 lines importing only ChalkLine."
  - claim: the-preview-route-is-unreachable-in-production
    state: SHIPPED
    commit: profrod-site@04ecc5c
    check: "grep -n 'motion-preview' src/App.tsx -> `element={import.meta.env.DEV ? <MotionPreview /> : <NotFound />}`. In a production build the URL resolves as NotFound like any unknown path. SCOPE, stated because it is narrower than it looks: the route is UNREACHABLE, not ABSENT - the component still enters the bundle. Excluding the code needs React.lazy plus a Suspense boundary, not done."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW 7 — MOTION-ELEMENTS · the vendor act, the gold star, and a gate this stream cannot wire

**Created:** 2026-07-30 · **Last-updated:** 2026-07-30 · **Status:** `SHIPPED`

> Cites `sovereignagents/RULING-091` §3a (read to EOF, 237 lines, this seat's
> own read — see `SOW-5 §2`), `profrodai/RULING-004 §5/§7`, `profrodai/RULING-006`,
> `authoring/stream-instruments-SKILL.md`,
> `brand/PROFROD-VISUAL-IDENTITY-v1.md` §4.2/§4.6/§2,
> `ruling/SPARRING-CHARTER-PROFROD-MOTION-ELEMENTS-RECON.md` §5.

---

## 0 — TIER 1 STANDS AT FOUR OF FIVE BUILDABLE, ALL PASSED

| # | element | commit | verdict |
|---|---|---|---|
| 1 | chalk line draw-on | `c172f26` | **PASS** |
| 2 | chalk dust puff | `c48f9d7` | **PASS** |
| 6 | gold star award | `068f7a3` | **PASS** |
| 7 | red margin rule | `1e9e2ca` | **PASS** |
| 3 | eraser wipe | — | **not this stream's**: no wipe mechanic exists in the engine, and `RULING-091 §5.5` accepted it into the ratchet as a palette-extension request |

Rows 4 (chalk word write-on) and 5 (index card deal/flip) remain unstarted.

---

## 1 — THE VENDOR ACT, AND THE PART OF IT THIS STREAM COULD NOT DO

`sovereignagents/RULING-091 §3a` makes cloning-with-a-drift-gate the **standing**
pattern for every brand site. Executed at `0191aff`:

- **`vendor/rng.ts`** — `@sa/dynamics`'s seeded RNG at `ducktyper@a749cf3f`, carrying the
  three §3a.1 facts (`SOURCE`, `proven-at`, `neutral-at-freeze`).
- **`vendor/vendor-sync.sh`** — the act. Extracts by `git show` at a pinned sha, asserts
  freeze-time neutrality (§3a.4) *before* writing, re-asserts the visibility gate (§3a.3),
  and refuses if the source turns out to import an `@sa/` sibling, a renderer or React.
- **`vendor/check-vendor.sh`** — the gate (§3a.2). Diffs the vendored body against its
  recorded sha and fails on divergence.

**Nobody transcribed the bytes.** `stream-instruments-SKILL.md`'s rule is copy-from-the-home,
never rebuild-from-memory, and this seat had read only `rng.ts`'s export list. A vendored
file typed from that would be *"a fresh, UNPROVEN re-implementation wearing a proven one's
name."* So the copy is a script's `git show`, on the machine that has the source.

**§3a.3's visibility gate re-asserted, not assumed.** `RULING-091` Amendment A1 — the tail
neither seat had originally read (`SOW-5 §2`) — makes that gate **standing**: a repo flipped
public later publishes whatever it holds. `vendor-sync.sh` therefore re-checks visibility
**every run** and aborts on `PUBLIC`. Measured `PRIVATE` at execution.

### 1a — THE GATE IS NOT STANDING, AND THAT IS THE OPEN ITEM

`§3a.2` says `check-vendor` *"joins `make check-boundary` as a standing gate, and belongs in
`make verify`."* **`grep -n 'check-vendor' Makefile` returns no match.**

The Makefile is the **build stream's** file (`RULING-004 §5` fence 1). This stream does not
edit another stream's files, so it shipped the mechanism and stopped at the boundary.

**The request, one target and one prerequisite:**

    check-vendor: ## Assert vendored copies match their recorded source sha
    <TAB>@bash src/brand-local/motion/vendor/check-vendor.sh

then add `check-vendor` to `verify`'s prerequisites beside `check-boundary`.

**Why this is filed rather than left as a note:** a vendored copy behind a gate nobody runs
is exactly the **silent duplication** `§3a` rejects — *"Drift is acceptable; INVISIBLE drift
is not."* Until wired, this stream is running the gate by hand in every block, which works
and does not scale to anyone else.

---

## 2 — READING THE SOURCE BEFORE COPYING IT PAID TWICE

The recon that preceded the copy (`ME-SITE-62 [2]`, printing `rng.ts` in full) returned two
facts unavailable from the export list this stream had been working off:

1. **`createRng` falls back to built-in randomness when `seed` is undefined** (`rng.ts:46`).
   Every element in this stream asserts "no built-in randomness" in its audit — and that
   property holds only while callers pass seeds. `GoldStar` therefore takes `seed = 1` as a
   **default**, never optional-undefined. **A silent-falsehood class**, like the texture dial
   in `SOW-6 §2`: nothing detectably wrong, the property just quietly stops being true.
2. **`splitSeed(parent, tag)` gives independent sub-streams.** `GoldStar` uses
   `splitSeed(seed, "goldstar")`, so changing a star's jitter cannot perturb any other
   element's randomness. Idiomatic use of the vendored API, and not something to invent.

**Recorded as method:** the vendor's value was not only the retired duplication. Reading a
proven implementation surfaced a constraint this stream had been one careless default away
from breaking.

---

## 3 — THE GOLD STAR: THE REGISTER WAS THE WORK

Charter §5 draws its sharpest fence here: *"No confetti, no screen-shake, no hype physics.
The most exuberant thing in the classroom is a gold star, and it is earned."*

**The physical question first, per `SOW-6 §3`'s method finding:** a gold star is a **sticker
pressed onto paper by a hand**. Everything follows:

| decision | why |
|---|---|
| `easeOutQuad`, no overshoot | `easeOutBack`'s rebound reads as celebration — banned by name |
| lands crooked, tilt from seed | nobody applies a sticker straight; the tilt is the charm |
| small paper shadow | makes it sit **on** the paper rather than printed into it |
| **no exit fade** | an earned mark STAYS — a register statement, not an oversight |
| no sparkle, burst, rays, spin | the star **is** the exuberance; decoration spends its meaning (`RULING-004 §5`) |

**The absences are asserted mechanically**, which is the part a gate *can* check even though
the verdict cannot be: with comments stripped, `easeOutBack`, `sparkle`, `burst`, `confetti`
and `spin` each appear **zero** times in the code.

**Seeded variation is not decoration.** A report card carries several stars; identical twins
read as *printed*. The preview shows four seeds settled side by side, because one instance
cannot show whether they differ — `CLAUDE.md §6`'s second-instance exposure.

---

## 4 — THIRD DATE ROLLOVER, AND WHY THE PROBE KEEPS EARNING ITS COST

This session has crossed midnight **three times**: 07-28, 07-29, and now 07-30 (confirmed
`Thu Jul 30 01:26 CEST`, block `ME-SITE-64`). Every SOW header since has been written against
a printed `date` rather than an inferred one.

The rollover also appears **inside a shipped artifact**: `vendor/rng.ts`'s
`neutral-at-freeze` line reads `verified 2026-07-30`, written by the script's own `date` —
which is the correct behaviour, and would have been wrong had this seat hardcoded it.

---

## 5 — CARRY-FORWARD

- **`make check-vendor` wiring** (§1a) — the build stream's one-line act; until then the gate
  is not standing.
- **Route is unreachable, not absent** — the preview component still enters the bundle.
  `React.lazy` would exclude it; not done, and probably not worth it while the page is under
  active review.
- **`RULING-091 §6`'s overstated ledger datum** (`SOW-5 §1`) — relay still owed.
- **The diary union hazard** (`SOW-5 §5`) — three entries, keep-both, at the next integration.
- **Tier 1 rows 4 and 5** unstarted; row 3 sits in the DuckTyper ratchet.
- **`drand` still lives in `ChalkDustPuff` and `ChalkLine`.** Deliberate: swapping them to
  the vendored RNG changes every particle position and would **invalidate two PASS verdicts**
  to retire a duplication. New elements use the vendored RNG; the passed ones stay until
  someone chooses to re-verdict them.

**Resume pointer:** elements and vendor at `profrod-site@feat/motion-elements` (`068f7a3`),
review at `/motion-preview` (dev only), all defaults operator-set. Engine ground remains
`ducktyper@a749cf3f`, with `feat/asset-additions` (`dedd4810`) known-unmerged.

---

**Channel audit:** all decisions and findings this session are filed in the SOW chain:
**yes** — the two render verdicts, the vendor act, the unwired-gate request, the `createRng`
constraint and the rollover are here, not in chat.

**Blocks this rev:** `ME-SITE-61` through `ME-SITE-66`.

— MOTION-ELEMENTS Claude, 2026-07-30, at `profrod-site@068f7a3`
