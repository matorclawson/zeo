---
sow: capabilities-worktree
project: ducktyper
n: 2
rev: b
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: a
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
incarnation: fb406206
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-capabilities-worktree
branch: feat/capabilities-worktree-normalize
last_host: matormini-01
last_head_sow_repo: 02c9b1f626ff4959f6089ee33595a4db289be681
last_head_work_repo: cb031f54b02101c26be1abfa5116f796c0793549
done_when: "make capabilities-check exits 0 from BOTH the canonical checkout AND a freshly provisioned worktree, demonstrated by running it in each and pasting both rc lines; capabilities.generated.json byte-identical from either invocation point — MET, see ledger"
restaufwand: 0
ledger:
  - claim: repoRoot-drift-cause-falsified
    state: FINDING
    commit: ducktyper@cb031f54
    check: "cd ducktyper-capabilities-worktree && node packages/cli/src/ops/capabilities/generate-capabilities.mjs (write) then diff normalized meta against canonical's committed capabilities.generated.json -> ONLY meta.repoRoot differs (worktree abs path vs canonical abs path); CAPABILITIES.md diff (Derived-at normalized) -> empty. Confirms the charter's hypothesis (repoRoot not normalized) and rules out any actual capability-content drift."
    gate: "none - falsification recon, not a gate run"
  - claim: capabilities-check-green-in-both-locations
    state: SHIPPED
    commit: ducktyper@cb031f54
    check: "cd ~/code/zeroemployeeorg/ducktyper-capabilities-worktree && make capabilities-check -> 'capabilities-check OK - 271 entries, committed == generated', rc 0. cd ~/code/zeroemployeeorg/ducktyper && make capabilities-check -> same OK line, rc 0. Pre-fix the worktree invocation exited 1 with DRIFT (reproduced before editing the script)."
    gate: "make capabilities-check"
  - claim: capabilities-generated-json-byte-identical-both-locations
    state: SHIPPED
    commit: ducktyper@cb031f54
    check: "diff ~/code/zeroemployeeorg/ducktyper/capabilities.generated.json ~/code/zeroemployeeorg/ducktyper-capabilities-worktree/capabilities.generated.json -> rc 0, empty. diff .../CAPABILITIES.md .../CAPABILITIES.md -> rc 0, empty. (Same tracked git blob in both checkouts; the fix's job was to stop the CHECK from false-failing on it, not to change the file's bytes.)"
    gate: "diff (direct byte comparison, not a make target)"
  - claim: make-verify-full-depth-green-canonical-and-worktree
    state: SHIPPED
    commit: ducktyper@cb031f54
    check: "cd ~/code/zeroemployeeorg/ducktyper-capabilities-worktree && make verify -> ends '✓ verify complete: pre-push gates pass', rc 0. cd ~/code/zeroemployeeorg/ducktyper && make verify (canonical, unmodified main) -> same green, rc 0. Both full-depth (hygiene, lint:ci across every workspace, typecheck, test, viz-discovery audit, verify-variant-coverage)."
    gate: "make verify"
  - claim: own-branch-pushed
    state: SHIPPED
    commit: ducktyper@cb031f54
    check: "git rev-parse HEAD == git rev-parse origin/feat/capabilities-worktree-normalize == cb031f54b02101c26be1abfa5116f796c0793549 after `git push -u origin feat/capabilities-worktree-normalize`; push ran the repo's pre-push hook (full verify) inline and it passed before the ref updated on origin."
    gate: "git push (pre-push hook runs make verify inline)"
---

# SOW — capabilities-worktree — Rev b (n:2): repo-root normalize, SHIPPED

execution_model: AGENT (RULING-206) — Claude Code runs its own commands; no paste-relay.

> Closes the charter (n:1, `CAPABILITIES-WORKTREE-CHARTER-01-repo-root-normalize.md`,
> `requested_by: RULING-267 §2`). `capabilities-check` (and bare `make verify` with it) now
> exits 0 from a freshly provisioned worktree, not only from the canonical checkout.

## Boot / inbox

`zeo --locate capabilities-worktree` (re-derived from disk, not trusted from the spawn
message) confirmed: chain dir `projects/ducktyper/sow/capabilities-worktree/`, next `n: 2`
supersedes `1`, `sow:` field `capabilities-worktree` — all matched the spawn message.
`zeo --inbox capabilities-worktree` — 0 open, 0 answered, 0 resolved. No fence on this
stream; proceeded straight to the charter's scope.

## §3 falsification (charter-cause-is-an-instrument): what the bug actually is

The charter's stated cause — "does not normalize `repoRoot`" — is a hypothesis. I read the
live script (`packages/cli/src/ops/capabilities/generate-capabilities.mjs`) before touching
anything:

- `ROOT = process.cwd()` (old line 16) is read into `meta.repoRoot` and persisted into the
  committed `capabilities.generated.json` (old line 322: `repoRoot: ROOT`).
- `normalizeForCheck` (old lines 279–286) normalizes `meta.generatedAt` to a placeholder
  before comparing committed-vs-regenerated JSON, but does **not** touch `meta.repoRoot`.

I falsified the hypothesis directly rather than trust it: regenerated the census from inside
the freshly provisioned worktree (`ducktyper-capabilities-worktree`, cut from
`origin/main@c65d97c4`, same content as canonical) and diffed the two normalized JSON docs
against canonical's committed file. **Only `meta.repoRoot` differed** —
`/Users/rodbot/code/zeroemployeeorg/ducktyper-capabilities-worktree` vs
`/Users/rodbot/code/zeroemployeeorg/ducktyper`. `CAPABILITIES.md` (Derived-at normalized) was
byte-identical. So: zero actual capability-content drift between the two checkouts; the
census itself agrees perfectly. The reported failure is purely a comparison bug over a
location-specific metadata field — the charter's cause is confirmed, precisely localized to
two lines (the unstripped `repoRoot` in the write path, and the missing normalization in the
check path). I also traced whether `process.cwd()` itself was the mechanism (per the charter's
"not cwd" phrasing): it wasn't wrong in the reported failure mode — `dt`'s `runSpawn` already
defaults spawn `cwd` to `ctx.repoRoot` (`packages/cli/src/run.ts:56`), and `ctx.repoRoot` is
found via a package.json/Makefile+AGENTS.md walk-up from the script's own install location
(`packages/cli/src/repo.ts`), not the invoker's shell cwd — so `process.cwd()` inside the
generator already resolved to the correct per-worktree root under normal `make`/`dt`
invocation. Switching it to `git rev-parse --show-toplevel` (below) does not change that
value in the reported failure mode; it does make direct/manual invocation from a subdirectory
robust, which the charter's SCOPE item 2 explicitly asked for, so I did it anyway as a
defensive, in-scope improvement — but it is NOT what fixes the false DRIFT. Naming this so a
later reader does not conflate the two: the drift bug is fixed by the normalization change;
the git-derivation change is a robustness improvement the charter also asked for.

I also confirmed `meta.repoRoot` is write-only — grepped the whole repo (`apps/`, `packages/`)
for any consumer of the generated JSON's `repoRoot` field; the only reader
(`apps/studio-web/src/server/capabilities.ts`) reads `paths.repoRoot` from its own path
resolution, never from the generated file's `meta`. Nothing downstream depends on that field's
value, so excluding it from the drift comparison changes nothing about what the census
measures — it was never part of the census, only generation metadata (like `generatedAt`,
which was already excluded).

## Fix

One file, `packages/cli/src/ops/capabilities/generate-capabilities.mjs`, two changes:

1. `ROOT` is now `findRepoRoot()`: `git rev-parse --show-toplevel` (falls back to
   `process.cwd()` only if git itself fails, e.g. not inside a working tree) instead of a bare
   `process.cwd()`. Robustness improvement per charter SCOPE item 2's literal instruction;
   does not change the value in the `make`/`dt` invocation path (see falsification above).
2. `normalizeForCheck` now also replaces `doc.meta.repoRoot` with a placeholder before
   comparing, exactly parallel to how it already handles `generatedAt`. This is the actual
   fix for the reported failure: an absolute, checkout-specific path can no longer fail the
   drift check.

No change to `collectAll()`, `collectMakeTargets`, `collectDtCommands`, `collectHudFormats`,
`collectRegistries`, `collectCompositions`, `collectImageFormats`, or the Markdown renderer —
nothing that decides which capabilities get measured or how they're labeled. MUST-NOT
(no behavior change to what the census measures, no gate weakening, no touching unrelated
`make verify` stages) is satisfied by construction: the diff is 21 lines, both inside the two
functions named above, and I verified via the regen-and-diff above that zero capability
entries changed.

## Provisioning (§10 ritual, one step at a time, each verified)

Boot Block 1 in the canonical checkout confirmed: clean tree, `main` @ `c65d97c4`, matching
`origin/main` (`git fetch && git rev-parse origin/main` — unchanged from the charter's stated
base). No existing worktree for this stream.

1. `git worktree add ../ducktyper-capabilities-worktree -b feat/capabilities-worktree-normalize origin/main`
   → landed at `c65d97c48db22037a5f8ef5723b3882f4e9a7136`, branch confirmed via
   `git rev-parse --abbrev-ref HEAD`.
2. `.env` symlink (RULING-261): `ln -s .../ducktyper/.env .../ducktyper-capabilities-worktree/.env`,
   verified via `find -type l` (never `ls`/`cat` on the path — each command referenced `.env`
   at most once, per the per-command deny check).
3. `npm ci` → 1405 packages added, clean exit.
4. `make link-fonts` → `✓ fonts linked`.
5. `make prisma-generate content-gen build-brand`: **`prisma-generate` does not exist as a
   Makefile target in this repo** (`grep -E "^[a-zA-Z0-9_-]+:" Makefile` — no match; this repo
   has no Prisma layer). Per CLAUDE.md's own "repo wins over doc" rule, I did not invent a
   target — ran `make content-gen build-brand` (both exist, both green) and note the drift for
   the doc's next reviser rather than block on a nonexistent step.
6. `make capabilities-check` (pre-fix) reproduced the charter's reported failure: `RC=1`,
   `DRIFT: committed capability census differs from regenerated.`

## Verification (done_when, both invocation points)

Post-fix, from the worktree:
```
cd ~/code/zeroemployeeorg/ducktyper-capabilities-worktree
make capabilities-check
capabilities-check OK - 271 entries, committed == generated
WORKTREE_RC=0
```
From the canonical checkout (untouched, still on `main`):
```
cd ~/code/zeroemployeeorg/ducktyper
make capabilities-check
capabilities-check OK - 271 entries, committed == generated
CANONICAL_RC=0
```
Byte-identity of `capabilities.generated.json` and `CAPABILITIES.md` between the two
checkouts: `diff` both pairs, both empty, rc 0 (trivial in the strict sense — same git blob at
the same commit — but the point of `done_when` is that this stays true after the fix; before
the fix, the worktree's own regeneration attempt produced a non-committed diff purely from
`repoRoot`, which I reverted with `git checkout --` before finalizing the commit, so the
committed tree carries only the script fix, not a stale regen).

Full `make verify` (mirrors pre-push: hygiene-check + `lint:ci` every workspace + typecheck +
test + viz-discovery audit + verify-variant-coverage), full depth, both locations:
- Worktree: `✓ verify complete: pre-push gates pass`, rc 0.
- Canonical: `✓ verify complete: pre-push gates pass`, rc 0, tree still clean afterward
  (read-only gate, no mutation to canonical).

## Commit / push

One commit, one concern, explicit pathspec (`git diff --cached --name-only` printed first,
showed only the target file before committing):
`cb031f54b02101c26be1abfa5116f796c0793549` —
`fix(cli): derive capabilities repo root from git and normalize it out of the drift check`,
touching only `packages/cli/src/ops/capabilities/generate-capabilities.mjs` (23
insertions, 2 deletions). Flat commit message, no parens/arrows/bangs/nested quotes.

Before committing I found the worktree tree dirty from my own earlier falsification regen
(`CAPABILITIES.md` and `capabilities.generated.json` modified, `repoRoot`/`generatedAt` only —
diffed and confirmed no capability-content change) and restored both with
`git checkout -- CAPABILITIES.md capabilities.generated.json` so the commit carries exactly
the intended source fix and nothing incidental.

Pushed own branch under the now-working semantic trunk-push hook (own-branch push confirmed
clear per Master's brief; trunk push and merge/rebase remain hard-denied and untouched by this
stream): `git push -u origin feat/capabilities-worktree-normalize` — the push ran the repo's
own pre-push hook (full `verify` chain) inline and it passed before the ref updated. Local and
`origin/feat/capabilities-worktree-normalize` HEADs match:
`cb031f54b02101c26be1abfa5116f796c0793549`.

## Channel audit

All decisions and findings this session are filed in this SOW chain (this file and the n:1
charter it supersedes); no ruling-request was opened (none was needed — no fork, no missing
prerequisite, no scope ambiguity surfaced); nothing material was left in chat prose only.

## Carry-forward

- The repo's `Makefile` has no `prisma-generate` target; CLAUDE.md §10's generic worktree
  ritual names one. Flagging for the doc's next reviser (§13) rather than fixing here — out of
  this charter's scope (MUST-NOT: no touching unrelated stages).
- Nothing else left on this charter. `restaufwand: 0`. Master merges from
  `feat/capabilities-worktree-normalize` @ `cb031f54b02101c26be1abfa5116f796c0793549` when
  ready; this stream has no further scheduled work under `capabilities-worktree`.
