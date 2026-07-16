# DELTA SINCE REV 38 — running addendum, **Rev 2** (maintained by Master; folds into Rev 39)

**Purpose:** Rev 38 of the Master Document predates everything below. A fresh
Claude reads Rev 38 for vision/doctrine, then THIS for current reality. Where
they disagree on state, this document wins; where this disagrees with the live
repo, the repo wins (the honesty clause is transitive).
**Rev 3 (2026-07-08, later):** folds in the second-desktop session: main
promotion CONFIRMED, the full branch prune (24→6 refs), LS resolved as
ALREADY-MERGED, SEAM pushed durable, the two-desktop protocol, and the
canonical-remote rename. Supersedes Rev 2/Rev 1 in full.

---

## D0. THE DESK — every worktree and branch, and why (read this first)

**Worktrees (2, plus the docs repo):**
| path | branch | state |
|---|---|---|
| `sovereignagents-platform` | `feat/54-arxiv` @ `e6648442` | THE integration worktree; all merges run from here; its gate = certification truth |
| `sovereignagents-seam` | `feat/seam-brand-descriptor` | **the ONLY active stream** — Gate 2b (chrome/ground/links), then verdict re-render, certification, merge |
| `sovereignagents-sows` | (separate repo) | all SOWs/updates/handoffs. **OPERATOR ACTION STILL OPEN: untracked docs pending commit for days — file them** |

**Parked branches on origin (durable, NOT in any worktree, each with a charter):**
- **LS ("LLM Language Server") — RESOLVED: already merged.** The 5-commit
  `feat/ls-notation` branch (forked 2026-06-16, last commit 2026-06-18) was
  **squashed and merged into the mainline on 2026-06-18** (commit
  `aaffb5cd`, discovered on the second desktop as a local branch misnamed
  `origin`; tree-identity verified against the branch tip before any
  deletion). Its content — the vocabulary-agnostic SuggestionProvider
  seam, the LaTeX→speech notation-narrator table, deriveMoments round-trip
  lowering, the typecheck-first gate — has been IN the tree since before
  the five-stone integration; SP built on top of it. The parked-branch
  charter DISSOLVES; the branch ref is deleted locally and on origin.
  Paper trail remains at `sows/sow/llmals/` (14 revisions, rev-ag last).
  **What survives as a live ticket:** SB's observation that 925 bubbles
  render raw \$...\$ occurs WITH the notation-narrator merged — an
  integration gap in shipped code (bubble text doesn't route through the
  narrator), filed to the SP/notation lane in the chartered queue
  (see D7.5).
- **`held/wp-rng-partition`** — WorldProps' rng partition + PatchPanel,
  held NOT-THIS-ROUND at the integration; promoted from stash and pushed.
- **`held/dg-951-attention`** — DG's 951 attention-figure (MatrixDiagram
  re-skin + fixture); DG noted an intensity-ramp verdict awaits its pickup.
- Merged historical anchors (refs kept, worktrees deleted): `feat/br-*`,
  `feat/wp-*`, `feat/sp-*`, `feat/dg-*`, `feat/hud-*`, `feat/e1-*`,
  `feat/e2-*`, `feat/ph1-*`, `feat/sb-*` — all ancestors of the tip; their
  seam commits carry their stories.

**main: PROMOTED — `003beb1f..e6648442`, fast-forward, main ≡ arxiv,
confirmed on both desktops.** One final ff after SEAM lands → arxiv
retires → **all future worktrees spawn from main** (first spawn = after
issue #1, per the ratchet — a clean epoch boundary).

**TWO DESKTOPS, one protocol:**
- Primary: `riverar` machine — hosts the worktrees (platform, seam), the
  media vault, and all active stream work.
- Secondary: `rodrivera` machine — a plain clone at
  `~/repos/profrodai/sovereignagents/sovereignagents-platform`, synced
  (main @ e6648442, all refs fetched). **One-active-location rule:** a
  stream works on ONE machine; hand-off is push → pull at a committed
  pause, never simultaneous edits. A machine hosting stream work needs the
  full worktree ritual (D6) including its own SA_MEDIA_ROOT resolution.
- **Canonical remote: `git@github.com:sovereignagents/<repo>.git`** — the
  org was renamed from `localainet`; GitHub redirects the old name but
  redirects are not guarantees; every clone verified canonical on both
  machines (platform + ai-automation-guild updated).

**Branch inventory (FINAL — 24 local refs pruned to this, origin
identical):** `main` · `feat/54-arxiv` (retires after SEAM) ·
`feat/seam-brand-descriptor` (the live stream, **pushed** @ `137a6006`,
includes Gate 2b WIP) · `held/wp-rng-partition` · `held/dg-951-attention`.
The merged stream refs (br/wp/sp/dg/hud/e1/e2/ph1/sb) and all backup
branches are DELETED — the `--no-ff` seam commits in main's history are
the permanent record of each stream; origin's stale pre-rebase ghosts
were removed after verifying their content lives in main via the
rebased+certified forms. `feature/09` (March-era) confirmed merged,
deleted. Nothing anywhere exists in only one place except the sows repo
(operator commit pending).

## D1. SHIPPED (all on origin/feat/54-arxiv, every merge double-certified)

- **Round 1 — five-stream integration → `a56af679`**: grounding foundation
  (`c382aff4`) → WorldProps Rev S/GROW (`cc37df4c`) → SP spoken-form
  (`1b8ad26d`) → DG point-cloud (`d2b2f7a7`) → HUD formats (`a56af679`).
  Honest baseline `dc2ce497`.
- **Round 2 — OpenCLAW Daily engineering → `412c61d0`**: E2 HUD layout
  system (roles/bands/accent maps, 7 templates recomposed, totality guard);
  E1 tweet-card dual render (ONE source → HUD video + newsletter PNG,
  fidelity verdict passed, karpathy fixture anchor). **P1's authoring path
  is live: one daily-post .md → video + newsletter image.**
- **PH1 Part A → `1dd24d64`**: the baseline burn-down. Four reds, four
  mechanisms, ZERO logic bugs (voice-loader = vitest resolution gap; evict
  "flake" = deterministic integer-ms-vs-float clock race, RECLASSIFIED;
  913 = missing-artifact contract → committed fixture, candidates-last;
  retime = pre-pad literals the pad commit's own test update missed,
  re-blessed on non-test evidence) + two bare-vitest workspaces armed.
  **The dc2ce497 lore is RETIRED: pin = ZERO; any red is attributable and
  blocks.** This merge also UN-BLINDED the gate: verify-full's BUILD stage
  had NEVER executed (masked by fail-fast at the red tests); its first runs
  surfaced empty duplicate env declarations shadowing real secrets (fixed
  as a class) and school's two sequential build-time env validators
  (warted). The gate is FULL-DEPTH from here.
- **PH1 Part B → `377add36`**: the Equation fit's STALE-DENOMINATOR bug
  (measured fallback metrics before webfonts settled; transform real,
  glyphs perfect, output silently 19.7% over-band, ALL frames) — fixed
  with per-face font-settle-gated render-blocking measurement; the settle
  signal itself took three instrumented rounds (fonts.ready lies during
  loading; status ignores lazy-unloaded faces; measuring triggers the
  fetches — documented at the call site). + overwide canary committed
  (first probe under the probe rule) + TheoremBox width-proportional
  (byte-identical at its 820 anchor).
- **SB — the unified bubble → `fa7b410b`**: ONE primitive (skeleton +
  segment strategy + path-unioned variable-reach tail, single closed
  fill); the CSS path DELETED (315 lines) with a two-defect case file
  (detach-by-construction ≥13px probe-quantified; ghost-overlay per-word
  wrap); routing total (5 styles, ambient added to coverage); default
  flipped renderer-side PROVEN to the byte (v2-form identity held through
  flip AND deletion); tailAttachmentProbe 13→0 committed beside its fix;
  shout guarded at −12 with the −18% oversize documented as contract;
  comma tails operator-iterated to v3. Taste bar met and EXCEEDED (the
  old branch's own tail also floated). ir-identity tools committed to
  render-diagnostics. Honest unresolveds: CUT 2 (beat-08 clearance);
  925 raw-\$...\$ (SP/LS lane).
- **PH1 Part C → `e6648442` (current tip)**: fonts centralized — 71
  binaries (~20MB) out of git, every byte hash-verified in the vault
  BEFORE git rm, `fonts.manifest` (sha256) in the SAME commit,
  `make doctor` resolve-and-hash check, link-fonts extended (E1's handoff
  discharged), all four faces render-proven. Git carries the manifest,
  not the bytes.

## D2. THE GATE (what "green" means now)

- **Pin = ZERO** since `1dd24d64`. No baseline, no lore: ANY red at
  `verify-full` — test OR build stage — is attributable and blocks.
- **Full-depth**: the build stage runs (first time in project history as
  of Part A's merge). Budget gates longer.
- **Certification** = platform-worktree `verify-full` run to completion,
  every nonzero workspace exit enumerated from the full log, TWICE (the
  double run is the variance check; zero variance has held on every
  certification since the flake class was retired). Certification ends
  with eyes on frames.
- **Pin attribution** (Sparring-adopted): record the pin at fork and at
  certification; any delta maps to named ledger commits (the PH1 ledger
  in seam `1dd24d64` is the attribution source).
- **IR identity is v2-form**: byte identity modulo an EXPLICIT minimal
  exclusion list — currently exactly `$.meta.generatedAt`. The list never
  grows by convenience (A/A-diagnose, name the path, cite the diagnosis).
  Tools: `packages/render-diagnostics/scripts/ir-identity/`
  (deep-diff-paths.mjs, strip-hash.mjs).

## D3. STREAMS

- **COMPLETE + retired**: E1, E2 (round 2); PH1 (A+B+C, 14 commits, 11
  docs); SB (SB5-01..12 chain — the documentation standard alongside
  PH1's). Their worktrees are gone; their branches and seams remain.
- **ACTIVE (the only one): SEAM** — Gate 1 PASSED (sha256-identical
  migration), Gate 2 PASSED (two brands, one unedited engine, all four
  selection constraints field-proven), the wordmark leak found and fixed
  (a brand fact in CONTENT — only a second brand on screen could expose
  it), Parts 4/5 done (W2 closed as a drift-kill; BRAND-SEAM.md
  committed). NOW: **Gate 2b** (operator verdict pulled F-3): declared
  decorative chrome (two-arm element union; absence = absent), ground
  slice (shell-scoped), ticker links — then the verdict re-render (two
  frames that cannot be mistaken for the same brand), rebase to
  `e6648442` (**MUST run `make link-fonts` immediately post-rebase — the
  binaries vanished in Part C**), full-depth certification, merge. Its
  chartered tail after merge: the R6 format-vocabulary atom.

## D4. KNOWN ISSUES (pinned — nobody certifies against these unknowingly)

1. **@sa/brand colors fork**: two live `colors` objects, drifted values;
   deep importers (comics, worldProps, preview) get the deprecated fork,
   barrel importers get canon — the repo renders two slightly different
   brands by import graph. Post-SB trigger NOW SATISFIED; unification
   ready, ratchet-gated, with SEAM's consumer map as the brief.
2. **Operator personal item, OPEN**: `.env`'s `DIRECT_URL`,
   `DATABASE_URL`, `NEXT_PUBLIC_SUPABASE_URL` each have TWO different
   real values; make's last-wins is choosing silently. Eyeball, keep one,
   delete the other, re-propagate to worktrees.
3. school's two build-time env validators make the gate env-dependent
   (warted; runtime-validation fix chartered).
4. Materializer actions.json formatting churn (discard, never commit;
   serializer fix chartered). 5. vitest 2.x/3.x per-workspace drift.
6. `tokens.dead/` in live src + stale theorem-box header (SEAM audit
   items). 7. Compiler `generatedAt` stamp (see D6 charter).
8. sows repo untracked docs (operator commit pending).

## D5. GOVERNANCE IN FORCE

- **Quiet mode**: in-flight streams to chartered completion, zero scope
  growth, batched updates; NO new spawns until issue #1 ships.
- **Content-gated spawn ratchet**: every new engineering stream requires
  a named content artifact shipped since the previous spawn.
  Verdict-repair exception: must name the specific lie removed + numeric
  DoD; never exercised as a loophole (declined once on principle).
- **S1 and P1, in plain words** (the operator's task card, the ONLY
  critical path): **S1 = curate the X (Twitter) lists** that source
  OpenCLAW Daily — the editorial layer, operator-only. **P1 = produce
  issue #1**: author real daily-post .md files from those lists and run
  the (fully built, fully green) pipeline — tweet-spotlight videos + the
  newsletter PNG. S1 → P1 → the ratchet's first slot unlocks.
- **SPLIT road**: SEAM's seam (proven) → MH manifest hygiene → DuckTyper
  monorepo extraction. Dependency law: consumers import the engine; the
  engine imports no brand; brand reaches the engine only as validated
  descriptor data. Trigger: seam holding + MH done + **buffer ≥ D4
  threshold** (hardened from "consulted").
- **Brands: FOUR** — SA (Mator/atomic), AIPE (Quackster/JRPG),
  profrod.ai (blended), Cosmovitral (**no characters — some brands are
  HUD+logo/slogan only**; the descriptor's character axis is
  optional-by-construction; chrome/links are presence-optional slices,
  ground/formats are required-by-consumer).
- **Promotion doctrine**: main advances by fast-forward from certified
  states, not calendars.

## D6. DOCTRINE (operational law, all banked from incidents)

- **Worktree ritual (final form)**: `git worktree add` from the canonical
  branch → copy root `.env` (DEDUPLICATED — one home per key; empty
  declarations shadow real values under make's last-wins include) →
  `npm ci` → `make link-fonts` (fonts are vault symlinks now) → one
  generation pass (or one verify-full) before per-commit lint tells the
  truth → `make doctor` certifies. First block asserts location + all of
  it. Episode content is TRACKED; slugs are FULL filenames; HUD post
  slugs are DATES.
- **The proxy rule (generalized, NINE logged instances)**: every derived
  signal — diff, exit status, grep filter, script green text, pipeline
  exit (it's the LAST command's), tail-window, prompt glyphs, spawn
  menus, implicit SOW context — is an instrument; **proxies fail closed**;
  end-state proof over self-report; full-log enumeration over marker
  filters; a path error voids the whole block INCLUDING trailing green
  text; instruments gate, RENDERS VERDICT. False reds get the same
  treatment as false greens: A/A-diagnose against ground truth before
  believing either direction.
- **Probe rule**: every committed probe/test names, in its header, the
  render-visible failure it predicts. Certification ends with eyes on
  frames.
- **Embedded gates**: commit scripts run lint+typecheck+tests in-process;
  the commit is unreachable past a red.
- **Patching**: anchored replacements never contain their own anchor;
  refuse-or-idempot (double-runs HAPPEN — survived 4); large deletions
  use marker-bounded regions with must-contain asserts; byte baselines
  numbered (plain-paste strips blank lines); call-site replacements
  BEFORE declaration insertion.
- **Paste safety**: pastes are inert one-liners; logic in downloaded
  scripts run as subprocesses; never `set -e`/bare `exit` in a paste;
  `rc=$?` on the very next line, no pipe between command and capture.
- **eslint cache** replays stale verdicts across ANY type-environment
  change — bust `node_modules/.cache/eslint` after generation/installs/
  tsconfig edits. **Renders through make targets** (or scripts sourcing
  SA_MEDIA_ROOT) — bare npm run silently falls back to repo paths;
  artifacts live in the VAULT, never the repo.
- **Bundled-context mechanisms are proven PER-LOADER** (vite/esbuild/
  webpack each lied differently under one green suite). Remotion stills
  of spring-entry components need `--frame` past the entry.

## D7. THE CHARTERED QUEUE (ratchet-gated; first unlock = issue #1)

Ranked at Rev 2 (re-rank at unlock against the board):
1. **Golden episode (§32)** — trigger satisfied (SB landed); inherits
   SB's stress scenes; the standing showcase+regression harness.
2. **MH manifest hygiene** — SPLIT road step 2; per-package declared-vs-
   imported diff; numeric DoD: zero undeclared workspace imports.
3. **Colors-fork unification** — trigger satisfied; SEAM's consumer map
   is the brief; render-verified across all consumers, eye-judged.
4. **Comic/compiler bundle** — CUT 2 (beat-08 clearance) + organicBubble
   schema-field removal (Master-sequenced; the deprecated field is a
   deliberate tripwire meanwhile) + **the generatedAt→sourceHash+
   compilerVersion charter** (ratified: deterministic staleness by
   content identity, not time; exclusion list shrinks to EMPTY; one
   re-bless event covers all three).
5. **Notation-narrator integration gap** (was "LS recon" — dissolved, see
   D0): the narrator is MERGED yet 925 bubbles render raw \$...\$; wire
   bubble text through it (SP/notation lane; render-verdict on 925).
6. SEAM's R6 atom = SEAM's own tail, not a spawn. 7. Smaller verdict-
   repairs: materializer serializer, school runtime validation, vitest
   drift, fixture-prefix exclusion check (pre-P1 relevant!), Makefile
   card target.

## D8. ERROR LEDGER (Master's, running — the sparring material)

Nine instances, one pattern: trusting a proxy without verifying the
ground it summarizes, failing optimistic (except SB's Rider-1 false red —
the doctrine covers both directions). Latest three: the `<set>` sed that
reported presence for emptiness; the tail-5 window that hid the real
failure; the pipeline-exit false-OK on a nonexistent path (grep's status
eaten by head). Each hardened individually; the standing review question
for every incident: WHICH proxy was trusted, and what ground truth did
it summarize?
