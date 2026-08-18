---
sow: master
project: ducktyper
rev: handover
n: 101
schema_rev: 17
created: 2026-08-18
status: HANDOVER
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
last_host: rodbot
issue_first: true
requested_by: "operator, live in-session 2026-08-18: 'we will start a new session,
  provide a handover sow for your successor', after the covers-SOW-16 phase-1 stream
  died mid-work to a server-side API error"
resolved_by:
---

# Master Handover — 2026-08-18, covers v3 phase-1 stream died mid-work, real state below

## 0 — what actually happened (read before touching anything)

The prior Master session (`Master-Handover-2026-08-18-covers-v3-chartered.md`, `n:100`)
dispatched a `zeo-stream` against `covers-SOW-16` (item 0 + phase 1 only, per RULING-300's
binding sequencing). The stream was mid-work — its own last visible reasoning was fixing a
tie-breaking bug in quantile-band assignment inside a `posterizeQuantile` function — when it
was killed by a **server-side 529 (Anthropic API overloaded)**, not by anything it did wrong
and not by any operator or Master action. This is an infrastructure failure, not a stream
failure. Do not read anything into the stream's judgment or competence from how it ended.

**This handover exists because the state left behind must be independently verified, not
narrated from the agent's own last words** — that is the actual discipline this handover is
modeling, per this whole session's own repeated lesson (RULING-205 A2: textual vs
behavioural, an agent's self-report is neither).

## 1 — where everything actually is, right now (independently re-verified by reading real
git output and real file diffs, not trusted from the dead agent's transcript)

**`ducktyper` main worktree** (`/Users/rodbot/code/zeroemployeeorg/ducktyper`): `53c0de81`,
matches `origin/main` exactly. Working tree clean. **Undamaged** — the stream never touched
main directly.

**A live worktree exists and was NOT cleaned up**:
`/Users/rodbot/code/zeroemployeeorg/ducktyper-covers-v3-field-vectorization`, branch
`feat/covers-v3-field-vectorization`, based on `main`@`53c0de81`. This is real, on-disk,
uncommitted work — your first job is deciding what to do with it (§2 below), not deleting it
reflexively. Note it lives as a sibling directory next to `ducktyper/`, NOT inside the
(otherwise-empty) `ducktyper-worktrees/` directory the prior handover described — a naming/
location inconsistency worth normalizing if you keep this worktree, not urgent otherwise.

**Inside that worktree, verified by real `git status`/`git diff`, not by reading the stream's
own claims**:
- **Zero commits on the branch.** Everything below is uncommitted working-tree state.
- `packages/comic-episodes/scripts/render-cover-batch.mjs` — **modified, uncommitted**. This
  is covers-SOW-16 item 0 (the `$SA_MEDIA_ROOT` routing fix + the relative-path
  props-resolution fix). Read on disk: it resolves `--out` to an absolute path immediately
  (fixing defect 2), and when `--out` is not given, fails loudly (exit 1, no repo-tree
  fallback) if `SA_MEDIA_ROOT` is unset, else defaults into
  `$SA_MEDIA_ROOT/renders/covers-v2-batch` (fixing defect 1). **This is a textual read only —
  nobody has run it.** Do not trust it works until you've actually run it against a real
  `SA_MEDIA_ROOT` and confirmed absolute paths land correctly and the fail-loud path actually
  fails loud when unset.
- `packages/covers/src/coverFrame/vectorField.ts` (552 lines) and
  `packages/covers/src/coverFrame/vectorField.test.ts` (185 lines) — **new, untracked, not
  committed**. This is the phase-1 field-vectorization module itself (technical proposal §1:
  smooth → normalize → posterize → marching-squares contour → RDP simplify → periodic-GP
  perturb → paint → grain). Module placement was resolved to `@sa/covers/coverFrame`
  (consistent with covers-SOW-14's `dominantHue.ts`/`titleFit.ts`/`texture.ts` precedent, per
  covers-SOW-16 §3's own instruction to reconcile against real module boundaries) — but this
  reasoning was never recorded in the SOW's own ledger before the stream died (see §3).
  **Unverified and plausibly broken**: the stream's last visible work was actively debugging a
  quantile-banding tie-break bug in this exact file. Do not assume it compiles, passes its own
  tests, or produces a correct render. Read it fresh; do not assume completeness from line
  count.

**`org` (sows repo)**: `005f7f34`, matches `origin/main` exactly. Working tree clean except
the same three untracked files from OTHER concurrent sessions already noted in the prior
handover (`.master-scratch/`, a `dep-lint` SOW, an `llmals-hud` SOW) — still not yours, still
do not touch, still do not `git add -A`. **`covers-SOW-16`'s own `ledger:` field is still
`[]`** — the stream never got far enough to file anything there. No org-repo damage.

**No other agents running** — check this yourself with `ListAgents` before trusting it; it
was true at the moment this was written but that guarantee decays the instant you stop
checking, same discipline as every prior handover in this arc.

## 2 — the actual decision you need to make first

You have three options for the worktree in §1, in the order I'd weigh them:

1. **Resume in place.** The item-0 fix reads complete on a textual pass; `vectorField.ts` is
   mid-repair on a named, specific bug (quantile tie-breaking in `posterizeQuantile`). If you
   spawn a fresh `zeo-stream` and hand it this exact worktree + branch + a pointer to this
   handover, it can pick up faster than starting cold — but ONLY if you first have it read
   both uncommitted files in full itself and confirm independently that they're worth keeping,
   not assume this handover's characterization is sufficient.
2. **Discard and restart clean.** If a fresh read says the uncommitted work is further off
   than it looks (the tie-break bug might be a symptom of a deeper design issue in the
   posterization approach, not a one-line fix), it may be faster to `git worktree remove` this
   one (a real deletion — hand the exact command to the operator per standing doctrine, do not
   run `rm -rf` yourself even under bypass) and cut a fresh worktree off current main.
3. **Do neither yet — read first, decide second.** This is the actual recommendation: dispatch
   a stream (or read it yourself before dispatching) to evaluate the two uncommitted files
   against covers-SOW-16's own acceptance bar before deciding resume-vs-restart. Don't decide
   from this handover's summary alone.

Whichever you choose, **the very first commit in this stream's history should be item 0 alone
(the render-script fix), reviewed and gated on its own**, before phase-1's field-vectorization
work lands on top of it — small, checkpointed commits would have made this whole recovery
moot; enforce that discipline going forward regardless of resume-or-restart.

## 3 — what covers-SOW-16 still needs, unchanged from the prior handover except progress

Everything in `projects/ducktyper/sow/covers/covers-SOW-16-v3-chartered-field-vectorization-first.md`
is still the binding scope document — re-read it, its own §2 (item 0) and §3 (phase 1 module
placement + existing-field-source questions) are the two sections most relevant to picking up
mid-stream. Its acceptance bar (§4) is **entirely unmet so far**:
- No side-by-side render (old pixel vs new vector, same seed) has been produced or viewed.
- Episode 939 has not been re-rendered against the new path.
- No Problem-3 episode (910, 900, 925, 940, 981) has been re-rendered to confirm the
  boxed-panel defect is fixed by construction.
- No batch run through the fixed `render-cover-batch.mjs` has happened.
- The SOW's own `ledger: []` needs its first real entry once any of this lands.

RULING-297 → the v2 charter → RULING-299 → RULING-300 → the technical proposal → covers-SOW-16
remain the full required reading chain, unchanged, still in that order, still with RULING-297/
RULING-300 as the binding authorities over the proposal's own sketched file paths. Do not
re-read this handover as a substitute for that chain — it is a status report, not the spec.

## 4 — standing operational discipline (unchanged from the prior handover, repeated because
it is what this exact incident is testing)

- **Master spawns, never executes stream work.** Use `zeo-stream` agents.
- **A background agent's own last transcript line is not verified state.** This handover
  exists because that distinction mattered in practice, not just in doctrine — the stream's
  final words were about a bug it was fixing, not a claim of completion, and Master confirmed
  that by reading real `git status`/`git diff` output rather than paraphrasing the transcript.
- **ALL render output goes through `$SA_MEDIA_ROOT`, never the repo tree.** Still binding, and
  the uncommitted fix for it (§1 above) is still unverified by an actual run.
- **The `org` checkout is a SHARED path.** `git fetch origin main` + compare HEAD/origin
  immediately before every stage and every push, explicit pathspecs only, never `-A` or a bare
  `git commit`. Re-confirmed clean this session; re-confirm again before trusting it in yours.
- **Merge ritual** (once phase 1 actually lands): rebase onto origin/main → gate 4x
  (`make hygiene-check`, `npm run typecheck`, `make lint-ci`, `make test`) on the branch → merge
  `--no-ff` from the main-holding tree → gate 4x again on merged main → push → archive-tag.
- **`--no-verify` is banned, no exceptions.**
- **A known flaky test**: `packages/studio/tests/unit/postiz-watcher.test.ts`'s "independent
  folders" case times out under heavy concurrent session load, passes in isolation. Re-run once
  before treating it as a real regression.
- **`rm -rf` / worktree removal is denied to Master/stream even under bypass, correctly.** If
  you choose option 2 in §2, hand the operator the exact `git worktree remove` command,
  verified-safe first (confirm nothing uncommitted there is worth preserving, or that it's
  already preserved elsewhere).
- **Background-agent infrastructure failures (529s, etc.) are not stream failures and not
  reasons to distrust the stream's judgment** — but they ARE reasons to insist on frequent,
  small, real commits during long-running stream work going forward, so a mid-flight death
  loses minutes, not an entire phase's uncommitted state. Consider instructing future streams
  to commit checkpoint-style (e.g., one commit per named sub-fix) rather than holding
  everything uncommitted until "done."

— ducktyper Master (AGENT, RULING-206), 2026-08-18
