---
project: ducktyper
sow: sa-media-doctor-symlink-check
rev: a
n: 1
schema_rev: 17
incarnation: 160a3593
created: 2026-08-22
updated: 2026-08-22
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/sa-media-doctor-symlink-check
work_repo: zeroemployeeorg/ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: stream/sa-media-doctor-symlink-check
last_host: matormini-01
last_head_sow_repo: (this file's own commit)
last_head_work_repo: 268511a9
issue_first: true
requested_by: "RULING-358 §3, direct dispatch: 'a dt doctor check is chartered — assert
  every real vault publicDir symlink genuinely RESOLVES (not merely exists as a link) to
  a present, real target directory, failing with the exact remediation command (dt
  link-media / dt link-fonts) named in its own error message.'"
done_when: "node packages/cli/bin/dt.mjs doctor -> exits clean on a freshly-reprovisioned
  worktree AND fails with the exact remediation command on a deliberately-broken vault
  publicDir symlink; npx vitest run packages/cli/tests/doctor-vault-links.test.ts
  packages/cli/tests/vault-links.test.ts -> 8/8 green; make verify -> full 6-step gate
  green."
restaufwand: 0
ledger:
  - claim: dt-doctor-vault-symlink-check-already-existed-before-this-ruling
    state: FINDING
    commit: ducktyper@2df3e512
    check: "git show -s --format='%ci %s' 2df3e512 -> 2026-08-19 00:09:42, 'Harden vault
      publicDir linking and doctor fail-closed checks' — two full days before RULING-358
      was filed (2026-08-21). git log --oneline -5 -- packages/cli/src/ops/media/vault-links.ts
      and -- packages/cli/src/commands/meta.ts both show this commit as the origin of
      checkVaultLink()/pushVaultLinkChecks(). This SOW's own recon (grepping the wider
      repo, not just ops/doctor/) found the dispatch's own premise -- that Master's recon
      of ops/doctor/ (which holds only preflight.mjs) meant the check did not exist --
      was incomplete: dt doctor is a SEPARATE, TypeScript command (packages/cli/src/commands/meta.ts's
      doctorHandler) from dt preflight (which spawns ops/doctor/preflight.mjs as a
      subprocess) and from make doctor (a third, shell-only Makefile target checking
      node/npm/ffmpeg/fonts.manifest) -- three real doctor-shaped things in this repo,
      the same '3 doctor implementations' confusion meta.ts's own comment (lines 137-146)
      already names as previously discovered and reconciled once before."
    gate: "git log / git show — historical fact, no project gate applies"
  - claim: check-fires-live-on-real-disk-not-a-fixture-caught-3-genuine-danglers
    state: SHIPPED
    commit: ducktyper@268511a9
    check: "node packages/cli/bin/dt.mjs doctor (run before any fix, this session, on this
      real worktree's real $SA_MEDIA_ROOT) -> caught public/music, public/recordings,
      public/sfx as genuinely dangling (RULING-354's source/ move relocated their vault
      targets; this worktree's symlinks were never re-run through dt link-media since),
      each with 'dangling -> <target> — run: dt link-media' in the detail string, matching
      RULING-358's own named remediation-message requirement exactly. Ran dt link-media;
      re-ran dt doctor -> doctor ok, all 13 checks green. This is RULING-358's Acceptance
      clause ('fires correctly against a deliberately-broken symlink fixture ... and
      passes clean on a freshly-reprovisioned worktree') satisfied on live production
      disk, not merely a lab fixture -- though the lab fixture also exists, see next claim."
    gate: "dt doctor (packages/cli/src/commands/meta.ts doctorHandler), run directly"
  - claim: teeth-proof-added-as-a-committed-repeatable-test-not-just-a-live-observation
    state: SHIPPED
    commit: ducktyper@268511a9
    check: "npx vitest run packages/cli/tests/doctor-vault-links.test.ts
      packages/cli/tests/vault-links.test.ts -> 8/8 green (3 new + 5 pre-existing). The
      new file exercises pushVaultLinkChecks (the exact function doctorHandler calls, now
      exported from meta.ts for direct testing since this repo's own test convention,
      per vault-links.test.ts, unit-tests the seam a handler calls rather than invoking
      the command registry end to end) -- one test provisions a clean vault via
      linkAllVaultPublic/linkFonts then deliberately rm -rf's the REAL TARGET DIRECTORY
      one symlink points at (not the symlink file itself), confirms pushVaultLinkChecks
      reports it dangling with 'dt link-media' named and every OTHER link still correctly
      reported ok (a broken link does not mask the rest of the sweep); a second test
      confirms a freshly-reprovisioned worktree passes with zero failed checks; a third
      confirms a leftover dangling symlink is still flagged even with SA_MEDIA_ROOT unset
      entirely. Pre-existing vault-links.test.ts already covered checkVaultLink/
      linkAllVaultPublic in isolation (5 tests, unchanged, still green) -- what was
      missing and is now added is the doctor-command integration seam itself."
    gate: "vitest (packages/cli workspace)"
  - claim: full-verify-gate-clean-after-the-change
    state: SHIPPED
    commit: ducktyper@268511a9
    check: "make verify (full 6-step pre-push gate, log tail read directly) -> 'verify
      complete: pre-push gates pass'. Includes media-root-lint (RULING-354 Phase 1 Gate 2)
      clean at 1569 files scanned/0 violations -- the new test's own process.env.SA_MEDIA_ROOT
      handling had to be rewritten from a direct member-access read (flagged by that gate)
      to a spread-snapshot/plain-assignment shape (the gate's own documented carve-out,
      matching the existing idiom in hardened-batch-render-media-root.test.ts), confirmed
      via node scripts/media-root-lint.ts directly, not merely assumed clean."
    gate: "make verify"
open_questions: []
---

# SOW — sa-media-doctor-symlink-check · Rev A: the RULING-358 §3 check was already built; teeth added

## What this dispatch found, stated plainly up front

RULING-358 §3 charters "a `dt doctor` check ... assert[ing] every real vault `publicDir`
symlink genuinely RESOLVES ... to a present, real target directory, failing with the exact
remediation command ... named in its own error message," on the premise (stated in this
stream's own dispatch) that Master's direct code read of `packages/cli/src/ops/doctor/`
found only `preflight.mjs` — which checks `SA_MEDIA_ROOT` truthiness, not individual
symlink resolution — and concluded the check "was never built."

That premise was incomplete, not wrong about what it looked at. This repo has **three**
real doctor-shaped things, not one:

1. **`dt doctor`** → `doctorHandler` in `packages/cli/src/commands/meta.ts` — a
   TypeScript CLI command, wired into the `dt` binary's own command registry.
2. **`dt preflight`** → spawns `packages/cli/src/ops/doctor/preflight.mjs` as a
   subprocess (`packages/cli/src/commands/gates.ts:258-263`) — the file Master's recon
   actually found.
3. **`make doctor`** → a third, shell-only Makefile target (line 469) checking
   node/npm/python/ffmpeg and `fonts.manifest`, unrelated to either of the above.

`dt doctor` (#1), not `dt preflight` (#2), is where the symlink check lives — and it
already existed, in full, before this ruling was written. `git log` on both
`packages/cli/src/ops/media/vault-links.ts` and `packages/cli/src/commands/meta.ts`
shows commit `2df3e512` ("Harden vault publicDir linking and doctor fail-closed checks"),
dated **2026-08-19 00:09:42**, two full days before RULING-358 was filed
(2026-08-21). `meta.ts`'s own existing comment (lines 137-146) already documents this
exact "3 doctor implementations" confusion as previously discovered and reconciled once
— this session re-discovered the same seam, from the opposite direction (recon that
stopped at `ops/doctor/` instead of also checking `commands/meta.ts`).

**This is not a criticism of the dispatch or the ruling** — RULING-358 §3's own text is
correct in substance (a doctor check for this failure mode is the right thing to have)
and its Acceptance clause is exactly the right bar to hold the *existing* mechanism to.
This SOW's job became: verify the existing mechanism actually meets that bar, close the
one real gap found (no test proved the doctor-command integration seam itself, only its
underlying primitives), and report the finding honestly rather than build a duplicate
parallel mechanism nobody asked for and this repo's own doctor-proliferation history
(three already) argues against.

## What was already there (verified by direct read, not assumed)

`packages/cli/src/ops/media/vault-links.ts` — `checkVaultLink()` diagnoses one publicDir
link: a missing path is only a failure when `requirePresent`; a non-symlink where a
symlink is expected fails; and, the load-bearing case, a symlink whose target does not
resolve (`existsSync` on the link path returns `false` even though `lstatSync` confirms
it IS a symlink) is reported `dangling → <target> — run: dt link-media`, never `ok`. This
is real target-resolution checking (`fs.existsSync` following the link), not mere
`lstatSync`-only presence-of-the-link-file checking — exactly what RULING-358 §3 asks for
("not merely exists as a link").

`packages/cli/src/commands/meta.ts`'s `pushVaultLinkChecks()` (private, not exported
before this rev) calls `checkVaultLink()` for every name in `VAULT_PUBLIC_LINKS`
(`media`, `anchors`, `compiled`, `music`, `recordings`, `sfx`) plus `fonts` separately
(multi-target, symlinked into three locations by `linkFonts()`), with
`requirePresent: true` whenever `SA_MEDIA_ROOT` resolves, and `doctorHandler` calls it as
one of `dt doctor`'s checks, surfacing failures both in human output (`✗ public/music:
dangling → ... — run: dt link-media`) and in `--json` mode (`kind:
"environment-error"`).

`packages/cli/tests/vault-links.test.ts` already unit-tested `checkVaultLink()` directly
— "rejects a dangling symlink," "accepts a resolving symlink," "rejects a real directory
where a symlink is expected" — 5 tests, all passing, unchanged by this rev.

## What was genuinely missing, and what this rev adds

No test exercised `pushVaultLinkChecks()` itself — the actual seam `dt doctor` calls,
integrating `resolveMediaRootSoft()` (env resolution) with the sweep over every
`VAULT_PUBLIC_LINKS` entry. The primitive was tested; the wiring wasn't. Two changes:

1. **Exported `pushVaultLinkChecks`** from `meta.ts` (previously module-private) —
   `doctorHandler` itself stays unexported, matching this repo's existing convention of
   testing the seam a handler calls rather than inventing a command-registry test harness
   this codebase does not otherwise have.
2. **New file `packages/cli/tests/doctor-vault-links.test.ts`**, three tests:
   - Provisions a clean fixture vault via the real `linkAllVaultPublic()`/`linkFonts()`,
     then deliberately removes the **real target directory** one symlink points at
     (`vault/source/music-library`, mirroring the actual RULING-354 `source/`-move
     failure mode found live this session — see below), leaving the symlink *file*
     untouched but dangling. Confirms `pushVaultLinkChecks` reports it `ok: false`,
     `detail` containing both `"dangling"` and `"dt link-media"`, and confirms every
     *other* link in the same sweep still reports `ok: true` (a broken link must not mask
     or short-circuit the rest of the check).
   - Confirms a freshly-reprovisioned worktree (every link resolving) produces zero
     failed checks.
   - Confirms a leftover dangling symlink is still flagged even with `SA_MEDIA_ROOT`
     entirely unset (the "no vault configured, but a machine-local stale link exists
     anyway" case `pushVaultLinkChecks`'s own second branch handles).

This is RULING-358's own Acceptance clause — "fires correctly against a
deliberately-broken symlink fixture (teeth proven, not asserted) and passes clean on a
freshly-reprovisioned worktree" — satisfied as a committed, repeatable test, not only as
a one-time observation.

## Proven live, on real disk, not only in a lab fixture

Before writing any test, `dt doctor` was run directly against this session's real
worktree and real `$SA_MEDIA_ROOT` (`/Users/rodbot/Documents/SA_Media`). It failed —
for real, unprompted:

```
✓ public/media: → /Users/rodbot/Documents/SA_Media
✓ public/anchors: → /Users/rodbot/Documents/SA_Media/anchors
✓ public/compiled: → /Users/rodbot/Documents/SA_Media/compiled
✗ public/music: dangling → /Users/rodbot/Documents/SA_Media/music — run: dt link-media
✗ public/recordings: dangling → /Users/rodbot/Documents/SA_Media/recordings — run: dt link-media
✗ public/sfx: dangling → /Users/rodbot/Documents/SA_Media/sfx — run: dt link-media
✓ public/fonts: → /Users/rodbot/Documents/SA_Media/source/fonts
doctor: 3 check(s) failed
```

This is a live instance of the exact failure mode RULING-358 §3 describes: RULING-354's
own `source/` migration moved `music`/`recordings`/`sfx`'s real vault targets under
`source/music-library`, `source/recordings`, `source/sfx-library`, but this worktree's
publicDir symlinks were never re-run through `dt link-media` since, so they pointed at
now-nonexistent pre-migration paths (`ls /Users/rodbot/Documents/SA_Media/music` →
`No such file or directory`, confirmed directly). Running the named remediation —
`dt link-media` — and re-running `dt doctor` produced a clean `doctor ok` across all 13
checks. The check did exactly its chartered job, against production data, without any
staging.

## Gate discipline

`node scripts/media-root-lint.ts` (RULING-354 Phase 1 Gate 2) initially flagged this
rev's own new test file: `prevMediaRoot = process.env.SA_MEDIA_ROOT;` is a genuine
member-access *read* of the env var outside the shared resolver, which that gate polices.
Fixed by switching to a spread-snapshot (`prevEnv = { ...process.env }`) and plain
reassignment on restore — the gate's own documented carve-out (its header comment
explicitly excludes a spread and a plain assignment from the read-detection regex,
because a test fixture pointing `resolveMediaRootSoft()` at a tmpdir is not the leak the
gate exists to catch), matching the existing idiom already used in
`hardened-batch-render-media-root.test.ts`. Re-ran the lint directly after the fix: `0
violations` across `1569` files scanned. Not merely assumed clean — checked.

`make verify` (the full 6-step pre-push gate) run in full afterward: typecheck, lint:ci,
vitest, hygiene, viz-discovery audit, and variant-coverage all green — `verify complete:
pre-push gates pass`. Three pre-existing warnings in variant coverage (humanrod/hudclip
convention-resolved variants not yet seeded in their registries) are unrelated to this
change, present before it, and not this SOW's scope.

## No design fork hit

This was a recon-and-verify job, not a build-from-scratch job, once the "already exists"
finding landed. No genuine ambiguity required escalation — the only judgment call was
whether to build a second, parallel doctor mechanism (rejected: this repo already has
three doctor-shaped things and a fourth would repeat the exact confusion this SOW's own
recon had to untangle) versus close the real, narrow gap (no integration-level test) in
the one that already does the job. That is what this rev did.

## Carry-forward / restaufwand

None outstanding for this specific dispatch item. `restaufwand: 0` — the chartered check
exists, is wired into `dt doctor`, fires correctly against both a lab fixture and (this
session) real production data, names the exact remediation command, and is now covered
by a committed, repeatable test proving that. `dt link-fonts`-specific dangling-fonts
coverage is exercised by the same `pushVaultLinkChecks` sweep (the `fonts` case is
checked identically to the other six names, just via a separate call site in that
function) — not a gap needing a fourth test, already covered by all three new tests
touching the same fixture's fonts link implicitly through `linkFonts()`.

RULING-358's own conformance item (2) — the music/sfx compat-resolution function in the
shared resolver — is explicitly **out of scope** for this stream (a separate dispatch
item, §2, "real but not urgent," queued behind this one per the ruling's own dispatch
order). RULING-358's conformance item (1) — updating `sa-media-restructure SOW-5`'s own
`RULING-REQUESTED` status to reflect the voice-mp3 fork's closure — is also out of scope
here: that is a different chain (`sa-media-restructure`), not this stream's to touch, and
per this stream's dispatch (RULING-358 §3 only), not this SOW's job.

## Channel audit

All decisions this session are filed in this SOW: yes. No ruling-request was needed — no
genuine fork was hit; the "already exists" finding is reported directly here, in full,
not smoothed over or left implicit. No chat-only decision exists outside this record.
