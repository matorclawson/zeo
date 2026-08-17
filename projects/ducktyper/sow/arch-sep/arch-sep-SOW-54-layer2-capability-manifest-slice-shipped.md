---
sow: arch-sep
project: ducktyper
n: 54
rev: ad
schema_rev: 17
incarnation: f52b24cb
created: 2026-08-17
updated: 2026-08-17
supersedes: ac
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper/.claude/worktrees/arch-sep-54-capability-manifest
branch: arch-sep/54-capability-manifest-layer2
last_host: matormini-01
last_head_sow_repo: b9af970771008c5829eba10127544fba354b0575
last_head_work_repo: 8f35b9306ad1309fd71f045c4a751953ee53c4e3
issue_first: true
ledger:
  - claim: layer2-capability-manifest-comic-slice-built-and-proven
    state: SHIPPED
    commit: ducktyper@8f35b930
    check: "cd packages/brand-descriptor && npx tsc -p tsconfig.json --noEmit -> rc0; npx eslint . --max-warnings=0 -> rc0; npx vitest run -> 30/30 green (7 new manifest.test.ts, 23 preexisting loader.test.ts unaffected). BEHAVIOR (not presence): node --import tsx src/manifest-cli.ts (no args, discovers both brand yaml files on disk) -> real run this session printed 'sovereign-agents: can build comic episodes / can build comic general color roles' (10/10 + 4/4 keys resolve) and 'aipe-quackster: cannot build comic episodes -- missing: [all 10 comic.* paths, reason not-set]' + 'cannot build comic general color roles -- missing: [all 4 roles.* paths]', exit code 1 (correct: a real gap exists); re-run scoped to sovereign-agents.brand.yaml alone -> exit code 0. Repo-wide gates: make hygiene-check -> 'hygiene OK'; npm run typecheck (all workspaces) -> rc0; make lint-ci -> rc0; make test (all workspaces) -> rc0."
    gate: "make hygiene-check && npm run typecheck && make lint-ci && make test (all four run this session, all green)"
  - claim: fixture-953-rendered-real-mp4
    state: SHIPPED
    commit: ducktyper@8f35b930
    check: "content/episodes/953-fixture-brand-capability-manifest.md compiled clean (0 diagnostics); materialized with real Rime TTS (5 Rime calls) + real Speechmatics ASR (5 alignment calls) -- paid once, cached (.episode-cache/fixture-brand-capability-manifest.audio-report.json, 5/5 on disk); rendered via the real pipeline (dt episode-render --ratio=9x16 --quality=social) to /Users/rodbot/Documents/SA_Media/renders/episodes/953-fixture-brand-capability-manifest/953-fixture-brand-capability-manifest_9x16_social.mp4. ffprobe on the landed file: codec_name=h264, width=1080, height=1920, codec_name=aac (audio), duration=71.061333s, size=26711001 bytes -- a real playable 9x16 video with a real audio track, not a stub."
    gate: "ffprobe -v error -show_entries format=duration,size -show_entries stream=codec_type,codec_name,width,height <mp4> (run this session against the landed file)"
---

# arch-sep — SOW-54: Layer 2 (capability-manifest) slice shipped, RULING-046→050 citation defect corrected

> Picks up the RULING-241 chain-archaeology recon (SOW-53, rev-ac) at the
> operator's explicit direction this session: pursue one dropped thread for
> real, behind a working build, ahead of any separate charter question
> RULING-241 s3 itself declined to answer. This rev does not re-litigate the
> recon's findings — it acts on one of them and reports what landed.

## A. Thread chosen, and why

Of SOW-53 §3b's six dropped ideas (Layer 2 capability-manifest,
`@sa/atmospherics` STOP-gate, AIPE full re-palette, Charter-7 E.7/Unit-2/
Unit-3, comic-slides format positioning, the seam-2 merge-queue replay) plus
`FONT-INFRA-SOW-04` (named in the dispatch, checked and excluded — see §D),
**Layer 2 — the capability-manifest + designer-feedback linting system** was
chosen:

- **Smallest real scope.** Its own ratifying doc (`SEAM-2-Capability-
  Manifest-Architecture-Rev1.md:76-85`, option (b), the one actually chosen)
  already sequenced it as "land Layer 1 now [SHIPPED, 2026-07-11], design
  Layer 2 as its OWN deliverable... comic slice proves the pattern; manifest
  generalizes it" — i.e. the smallest slice was pre-authorized as exactly
  one capability, matching what Layer 1 already proved. No new design
  fork to invent.
- **Genuinely never built.** `grep -rn "Layer 2" projects/ducktyper/sow/
  arch-sep/*.md` after `layer1-shipped.md` (2026-07-11) returns zero hits
  through the chain's last file (2026-07-23) — confirmed again this session
  before starting. `grep -rln "capability-manifest" packages/*/src
  docs/ scripts/` in the ducktyper repo (checked this session): zero hits.
  No mechanism, no CLI, no module exists anywhere on disk.
- **No ruling forbids it; RULING-050/053/038 are silent on Layer 2
  specifically.** Read to EOF this session: RULING-038 (arch-sep-7
  occupation — auditor role, read-only, unrelated surface), RULING-050
  (the font-fork "heavy is 700" build — a DIFFERENT deferred build, gated
  behind "R-G4 revival", not touched here), RULING-053 (engine/brand split
  Phase 0 — the dependency-direction rule; this work adds no engine->brand
  import, so it does not trip the ONE RULE). Checked for anything newer:
  the highest-numbered ducktyper ruling on disk this session was
  RULING-273; none of 054-273 mention "Layer 2" or "capability-manifest"
  (grep, this session, zero hits).
- **No other stream's territory.** `grep -rln "capability-manifest"
  projects/ducktyper/sow/*/ ` (org corpus, this session) returns hits only
  inside `arch-sep/` itself — no competing claim.

**Explicitly ruled out: `FONT-INFRA-SOW-04`** (named in both the dispatch
and SOW-53's own table). Checked this session: `projects/ducktyper/sow/
font-infra/` is a separate, already-substantially-worked stream with its
own `FONT-INFRA-SOW-06-main-font-verified-stream-closed.md`
(`status: CLOSEOUT`, 2026-07-13, the MAIN_FONT fix merged to origin/main)
**and its own archaeology recon already filed**
(`FONT-INFRA-SOW-07-archaeology-recon.md`) — a different RULING-241 seat
already covers that chain. Per the dispatch's explicit fence ("steer clear
unless you pick that thread specifically and verify no other stream owns
it"), this was not picked.

## B. What was built (real, working, previously absent)

`packages/brand-descriptor/src/manifest.ts` — a pure capability-manifest
checker, in the same package Layer 1 shipped in (no new package; Layer 1's
own comment already frames it as "the smallest next step"). A
`CapabilityDef` is a named list of dotted requirement paths; `checkCapability`
resolves each against a parsed `BrandDescriptor` and reports EVERY missing
key in one pass (not the first Zod issue), distinguishing **absent**
(key/slice not set) from **dangling-ref** (key set, but points at a string
that is not a real `palette` key — a gap schema.ts's own comment says it
deliberately leaves to the consumer, previously caught only at
comic-primitives' `colorOf` render-time throw). Two capabilities registered:
`comic` (the exact 10 keys schema.ts's `comic` slice declares) and
`comic-roles` (the 4 `roles.*` keys `buildBrandColors` requires) — both
exactly Layer 1's own proven scope, per the ratified plan; extending to a
third capability (hud/cover) is one more `CapabilityDef` entry, no new
mechanism.

`packages/brand-descriptor/src/manifest-cli.ts` +
`bin/brand-capability-report.mjs` — the designer-facing CLI the
architecture doc's §5/§6 asked for: `brand-capability-report [path...]
[--format=text|json]`, defaults to every `content/definitions/brand/
*.brand.yaml` on disk, text or JSON output, exit codes mirroring
`@sa/content-lint`'s own convention (0 = all capabilities buildable, 1 =
at least one gap, 2 = usage, 3 = environment/load failure). Wired into
`package.json` (`bin`, plus a `./manifest` export subpath) the same way
`./node` and `./select` already are.

`packages/brand-descriptor/tests/manifest.test.ts` — 7 new tests: SA passes
both capabilities; AIPE fails both, every missing path named and ordered;
a mutated SA descriptor with a dangling comic ref reports `dangling-ref`
(not `absent`) at the mutated key specifically; the full-manifest
aggregation shape. All 30 tests in the package (7 new + 23 pre-existing)
green.

## C. Behavioural proof (RULING-205 A2 — an experiment, not a diff)

Ran the real CLI, this session, against the two real brand descriptors that
exist on disk (`content/definitions/brand/sovereign-agents.brand.yaml`,
`aipe-quackster.brand.yaml`) — not asserted, not narrated:

```
$ node --import tsx packages/brand-descriptor/src/manifest-cli.ts
aipe-quackster:
  ✗ cannot build comic episodes — missing:
      comic.panelBorder (panel border color) — not set
      comic.captionBg (caption background) — not set
      comic.captionText (caption text) — not set
      comic.narratorBg (narrator box background) — not set
      comic.narratorText (narrator box text) — not set
      comic.bubbleBg (speech bubble background) — not set
      comic.bubbleText (speech bubble text) — not set
      comic.coverChromeText (cover chrome text) — not set
      comic.thoughtBg (thought bubble background) — not set
      comic.shoutBg (shout bubble background) — not set
  ✗ cannot build comic general color roles — missing:
      roles.foreground (general foreground) — not set
      roles.primary (general primary) — not set
      roles.secondary (general secondary) — not set
      roles.accent (general accent) — not set
sovereign-agents:
  ✓ can build comic episodes
  ✓ can build comic general color roles
$ echo $?
1
```

This is the exact gap `SEAM-2-Conversion2-Surface-Ruling-Rev2.md:74-80`
self-flagged as a latent AIPE-breaking bug in the SHIPPED comic-episodes
adapter ("comic-episodes' shipped adapter does `colorOf(d, 'primary')`...
AIPE has no `primary` palette key -> it would throw under AIPE... not yet
surfaced because the comic-cluster pixel D-verdict is DEFERRED") — a
presence-vs-behavior gap the recon itself named at §3c. This tool answers
that exact question BEFORE a render, as named designer feedback, instead of
a stack trace an operator meets at the eye-verdict. AIPE's real gap is
real, not fixed here (fixing AIPE's brand data is the operator's brand act,
same boundary RULING-050 §4b already drew for the font-family question —
out of scope for a Layer-2 tooling slice).

Repo-wide gates, run this session, all green:
`make hygiene-check` → "hygiene OK"; `npm run typecheck` (all workspaces)
→ rc0; `make lint-ci` (content-collections build + strict eslint, all
workspaces) → rc0; `make test` (all workspaces, mirrors pre-push) → rc0.

## D. Fixture episode + real render

`content/episodes/953-fixture-brand-capability-manifest.md` — new fixture
(the `9NN-fixture-<name>` convention; 953 was the first free id, checked
against the full `content/episodes/` listing this session). Narrates the
real CLI transcript above (every spoken number and path in the fixture
transcribes §C's actual output — nothing invented), using a `definition`
container box for the SA positive verdict and a `bullet-reveal` for a
representative slice of AIPE's real missing-key list, plus real speech
beats (`audio.kind: speech`) carrying the "owed live listen" (RULING-205's
proof standard applied to render fixtures per the `925-fixture-spoken-
form-notation` precedent this fixture follows).

Compiled clean (0 diagnostics). Materialized for real: 5 speech beats, 5
real Rime TTS syntheses + 5 real Speechmatics ASR alignments (paid once
this session, cached — `.episode-cache/fixture-brand-capability-manifest.
audio-report.json` shows 5/5 on disk on the rerun). Rendered through the
real pipeline (`dt episode-render --ratio=9x16 --quality=social`, not
`episode-render-fast`) to a landed file:

```
/Users/rodbot/Documents/SA_Media/renders/episodes/953-fixture-brand-capability-manifest/953-fixture-brand-capability-manifest_9x16_social.mp4
```

`ffprobe` on the landed file, this session: `codec_name=h264, width=1080,
height=1920` (video stream) + `codec_name=aac` (audio stream),
`duration=71.061333`, `size=26711001` — a real, playable 71-second 9x16
video with a real audio track. 26.7 MB on disk.

## E. The RULING-046 → RULING-050 citation-defect correction (side task)

SOW-53 §3e found five landed files — `arch-sep-SOW-48` (the CLOSEOUT that
declared "zero open questions" on this exact citation), `-49`, `-50`,
`-51`, `-52` — all cite a ruling number **"RULING-046"** that does not
exist in `projects/ducktyper/ruling/`. The one file matching every claim
those five attribute to "RULING-046" (title, `requested_by` path
byte-match to `arch-sep-SOW-47-ep01-face-trace-finding.md`, the option-(e)
"heavy is 700" ruling) is on disk as
**`projects/ducktyper/ruling/RULING-050-font-fork-heavy-is-700.md`**.
RULING-050's own body already carries the correction's ground — its
"RE-MINT NOTE" (2026-07-22) and "AMENDMENT A1" explain the collision: the
ruling was drafted as 046, that integer was taken on origin before landing,
and it was re-minted at 050 per RULING-047 s4's interim practice, with a
"HEAL POINTER" instructing arch-sep to heal the citation "at its next
contact (EP01 duty or R-G4, whichever first)."

**Per this org's append-don't-rewrite doctrine on landed history (and per
the dispatch's explicit instruction), the five historical files
(`arch-sep-SOW-48` through `-52`) are NOT edited by this rev.** This is
their next contact, and the correction is recorded here instead, following
the `RULING-270 Amendment A1` pattern for the same kind of provenance
correction:

> **CITATION CORRECTION (this rev, following RULING-050's own HEAL
> POINTER):** every citation of "RULING-046" in `arch-sep-SOW-48` (line
> ~1, the closeout claim itself), `-SOW-49`, `-SOW-50`, `-SOW-51`, and
> `-SOW-52` refers, in substance, to
> `projects/ducktyper/ruling/RULING-050-font-fork-heavy-is-700.md`. The
> integer "046" was a pre-landing draft number that collided on origin and
> was re-minted at 050 before those SOWs' citations were corrected — the
> underlying decision (option (e), "heavy is 700", the semantic-token fix,
> gated at R-G4) is real and unchanged; only the citation number is wrong
> in all five files. `ruling/RULING-046-sow08-sequencing.md` is unrelated
> governance property (SOW-08 migration sequencing) and shares nothing but
> the number. Reproduce: `grep -rn "RULING-046" projects/ducktyper/sow/
> arch-sep/*.md` (5 hits) vs. `grep -l "arch-sep-SOW-47-ep01-face-trace-
> finding" projects/ducktyper/ruling/*.md` (1 hit: RULING-050).

## F. What is explicitly NOT done here (Layer 2's own remaining scope)

- The interactive "recycle/omit/add" author workflow the architecture doc's
  §6 describes (this slice answers the READ side — what's missing — not
  the WRITE side — filling it in).
- Capabilities beyond `comic`/`comic-roles` (hud/cover/future) — the shape
  supports them as a one-entry addition to `CAPABILITIES`; only what Layer
  1 itself proved is populated, matching the ratified plan's own
  discipline.
- Fixing AIPE's real gap (adding a `comic`/`roles` slice to
  `aipe-quackster.brand.yaml`) — that is brand DATA, the operator's act,
  same boundary RULING-050 §4b already drew for the adjacent font-family
  question.
- `docs/architecture/BRAND-CAPABILITY-MODEL.md` — the architecture doc's
  §6 names this as a required non-SOW doc "written as Layer 2 lands."
  Not written this rev; named here as real remaining scope, not silently
  dropped.

## G. Branch / commit / channel audit

Branch `arch-sep/54-capability-manifest-layer2`, off `origin/main` @
`08230ca7` (confirmed ancestor, no rebase needed — origin/main had not
moved past the dispatch's cited tip). Built in an isolated git worktree
(`.claude/worktrees/arch-sep-54-capability-manifest`) so the shared
checkout's other-stream uncommitted drift (confirmed present at session
start — unrelated `episode-compiler`/`episode-ir` changes, a stash from a
concurrent `audience-eval` session) was never touched. One commit,
`8f35b930` (13 files, all by explicit pathspec — matches the existing
"compiled episode artifacts are TRACKED" convention per the `.gitignore`
comment and the `925`/`932` fixture precedent for exactly which
`.episode-cache`/`packages/assets/public/episodes` files to track).
**Not pushed, not merged — Master's to do, per the dispatch.**

All decisions/findings this session are filed in this SOW; none were
left in chat. No ruling-request was opened (none of RULING-038/050/053
forbid this thread; RULING-241 s3's "pursuing a recovered idea is a
separate charter question" was answered by the operator's direct,
in-session authorization named in the dispatch, not re-litigated here).

## Resume pointer

Nothing pending from this rev — `status: SHIPPED`, a genuinely closed
slice. If a later session wants to extend Layer 2: read this file, then
`packages/brand-descriptor/src/manifest.ts`'s header (it names exactly
what's deliberately unbuilt, §F above), then decide whether the next
increment is a third capability, the author-workflow CLI, or the
architecture doc.
