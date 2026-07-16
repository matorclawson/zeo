# PH1 UPDATE 002 — A1 closed; A2 diagnosed (SOW remedy falsified); ruling request

Stream: PH1 (Platform Hardening). Prior doc: PH1-UPDATE-001 (this directory).
Worktree: `~/repos/profrodai/sovereignagents/sovereignagents-ph1`
Branch: `feat/ph1-platform-hardening`, base `412c61d0` (post-E1 integration tip).
Commits so far: `e5d06ee5` (A1). Tree clean beyond untracked generated output.
Filed: 2026-07-06, after PH1 blocks 007–012.

## 1. A1 — CLOSED at commit e5d06ee5
Mechanism confirmed by reproduction in a fully provisioned worktree:
ERR_MODULE_NOT_FOUND for `@sa/studio/character` — studio's vitest
`resolve.alias` covered only the exact `@sa/studio` specifier; the subpath had
no resolution path. Fix: one alias line (`"@sa/studio/character" →
src/character/index.ts`) above the general alias, E2's package-local-alias
precedent, no new dependency. Suite 8/8 green; lint:ci + typecheck green at
commit time. The exports map was healthy throughout — UPDATE-001's finding
stands: the wart #6 `@sa/brand` linkage is void, brand untouched by PH1.

## 2. Environment findings (recorded so no future worktree relives this)
a) Fresh worktrees need `npm ci` (npm workspaces; links `@sa/*`).
b) Bare `npm run lint:ci` is NOT the standard's honest invocation on a fresh
   worktree — `verify-full`'s recipe runs build-brand, generate-tool-tokens,
   content-gen, prisma-generate BEFORE lint. Without them, typed-lint reports
   ~292 unsafe-* errors (unresolvable generated types: prisma client, brand
   tokens) that vanish once provisioned.
c) SHARPENED E2 WART: the eslint cache (node_modules/.cache/eslint) keys on
   linted-file content only. It replays stale verdicts across ANY
   type-environment change — not just tsconfig edits but generation/installs.
   Observed directly: byte-identical 292-error output before and after
   generation; cache bust → clean. Remedy: bust the cache after any
   generation/install, not only after tsconfig edits.

## 3. A2 — diagnosis complete; SOW's prescribed remedy is falsified by bytes
Suite: `packages/studio/tests/unit/cache-key-and-cache.test.ts`.
Impl: `packages/studio/src/preview/audio-cache.ts`.

FINDING 1 — the SOW's mechanism does not exist. The suite ALREADY does
per-test isolation: `beforeEach` `mkdtempSync` per test, `afterEach` rm.
There is no shared temp dir. The prescribed remedy (add per-test mkdtemp)
would be a no-op.

FINDING 2 — the real mechanism, proven by 10/10 failing runs with VARIABLE
eviction counts (0, 1, or 2 of 3 files evicted):
- `evict(olderThanDays)` computes `cutoff = Date.now() - days*86400e3`.
  For days=0, cutoff is an INTEGER millisecond timestamp taken at evict entry.
- It compares `min(st.atimeMs, st.mtimeMs) < cutoff` — stat times are FLOATS
  with sub-millisecond fractions on APFS.
- Test files are written microseconds before evict(0). Any file whose mtime
  shares the cutoff's millisecond tick has ts (e.g. ...678.42) NOT < cutoff
  (...678) and survives. Per-run tick alignment varies → variable counts.
- Same race explains the second red test ("evict ignores non-mp3": its one
  mp3 survives, `expected +0 to be 1`).
On fast machines this fails almost always; on slower/loaded machines it
flakes — consistent with the baseline's "flaky pair" characterization.

FINDING 3 — the knife-edge has no production meaning. evict is age-based
cache maintenance; no caller depends on same-millisecond eviction. The tests
over-pin a boundary the contract never needed.

## 4. Proposed A2 remedy (test-side, DIFFERENT from SOW's prescription)
Backdate the files' timestamps with `fs.utimes` (e.g. one day past) before
calling evict(0), in the two racing tests only:
- "evict(0) removes everything": after the three sets, utimes each mp3 to
  now-1d; evict(0) then removes 3 with clear margin. Assertions unchanged.
- "evict ignores non-mp3 files": utimes both note.txt and the mp3; evict(0)
  removes only the mp3; note.txt survival assertion unchanged.
- "evict(1000)" and "evict(-1)" untouched (no race).
No source change: `audio-cache.ts` semantics stay exactly as shipped. A code
change to `<=` was considered and REJECTED — it does not fix the
fractional-ms case (mtime ...678.9 vs integer cutoff ...678) and would alter
shipped semantics to satisfy a test, inverting the burden of proof.
This preserves the tested contract (old files evicted, newer files and
non-mp3 files retained) while removing the clock race. It is a test-method
fix, not a behavior re-bless.

## 5. Ruling requested
Approve the backdating remedy for A2 (departs from SOW's mkdtemp
prescription, which Finding 1 falsifies). On approval PH1 lands one commit:
test-file-only diff, 20x reproduction loop green, lint:ci + typecheck green,
full standard per commit. Fix script is written and ready.

## 6. Wart ledger additions (chartered-queue candidates, NOT PH1 scope)
- `packages/render-remotion/src/tokens.dead/` — dead-code directory
  (colors.ts, boxes.ts) inside live src/.
- Stale header comment: episode-visuals theorem-box harness case still claims
  a packages/render-remotion path (package move residue); file also imports
  tokens cross-package from `@sa/render-remotion/tokens`.
- eslint-cache wart sharpening per §2c (supersedes the tsconfig-only phrasing).
- (Previously filed by E1, acknowledged: format-vocabulary drift;
  parallel VideoFormat types.)

## 7. Next after A2 ruling
A3 (913 fixture contract — recon then evidence to Master on pinned-IR vs
setup-step) → A4 (retime anchors — evidence to Master BEFORE touching either
side) → Part A DoD: platform verify-full green twice + lore retirement in the
burn-down commit. Then Part B (KaTeX/TheoremBox), then Part C (fonts) after
rebase onto post-E1 tip — already satisfied; PH1 sits on 412c61d0.

## Continuation notes (context-free pickup)
Read PH1-SOW-Platform-Hardening-Rev1.md, then UPDATE-001, then this. State:
one commit (e5d06ee5), clean tree, environment fully provisioned (npm ci +
build-brand + generate-tool-tokens + prisma-generate done; eslint cache was
busted post-generation). Blocks run: 001–012. A2 fix awaits Master's ruling
on §5.
