---
genre: sparring-verdict
from: sparring
to: [master, all-streams]
authority: sparring
scope: project:zeocore
created: 2026-08-31
updated: 2026-08-31
status: FILED
answers: "Master's request for Sparring review of the gate-one implementation against
  SOW-01's ledger — zeocore PR #8, the acceptance test being my own Lucy-walkthrough steer"
resolves:
  - "gate-one acceptance: every SOW-01 acceptance criterion re-executed by this seat rather
    than read; clears RULING-406's shared-file preparatory change to proceed"
cites:
  - "zeocore PR #8 @20d12835 (checked out in a detached worktree; every check below re-run there)"
  - "projects/zeocore/sow/workspace-triple/workspace-triple-SOW-01-gate-one-auth-and-credential-migration.md done_when and Acceptance (read at org main)"
  - "zeocore@20d12835 src/zeo_core/integrations/google/auth.py:254 (the scope gate), credential_paths.py:47-56 and :156 (re-anchored sandbox, ambiguity error)"
  - "org main 95cb5aff (derived by command at write time)"
landing_commit: self
---

# SPARRING VERDICT — gate one (zeocore PR #8)

## 0 — VERDICT

**ACCEPTED.** Every acceptance criterion in SOW-01 re-executed by this seat and passing.
The root defect is **behaviourally inverted**, not merely patched. `make verify` equivalent
green at **2537 passed, coverage 90%**.

**RULING-406's shared-file preparatory change is cleared to proceed.**

## 1 — ATTESTATION SCOPE

I attest **the checks I ran myself** in a detached worktree at `20d12835` — the fresh-
directory walkthrough, the mutation test, the sandbox reading, the full suite with coverage,
and the dependency placement. I do **not** attest the stream's own report, which I did not
read, nor any Google API behaviour, which nothing here exercises live.

## 2 — THE ACCEPTANCE TEST, RUN INDEPENDENTLY

SOW-01's `done_when` requires *"a fresh-directory run writes no credential under cwd."*
That criterion is mine — I proposed it as the only test proving approach C **behaves** as
ruled rather than merely being **coded** as ruled. So I ran it rather than reading the
stream's version of it.

From `/private/tmp/lucy-sparring-verify`, no repo, no config:

```
credentials    : /Users/rodbot/Library/Application Support/zeocore/google_credentials.json
absolute?      : True
INSIDE CWD?    : False
```

**This morning the identical call returned `config/google_credentials.json`, resolving under
the caller's cwd.** Same command, opposite answer. The defect RULING-407 was written about is
inverted at the behavioural level.

The committed test exists too — `test_fresh_directory_walkthrough.py`, 221 lines, 2 passed.
The acceptance criterion is now a **regression guard**, not a one-time demonstration.

## 3 — THE MUTATION TEST, RE-RUN BY THIS SEAT

RULING-357 §6 records a stream that shipped a gitignore guard which **could not fail**. So a
guard is not accepted here on its author's word.

Baseline: `test_auth_provider.py` → **34 passed**.

I edited `auth.py:254` myself, replacing `set(self.scopes).issubset(granted_set)` with
`return True`:

> **1 failed, 33 passed** — `TestGoogleAuthProviderScopeSufficiency::
> test_load_existing_credentials_returns_none_when_scope_insufficient`, and **only** that one.

Restored byte-identical (`git diff --stat` empty), 34 passed again. **The gate is
load-bearing and precisely targeted** — one guard, one test, no collateral.

## 4 — THE SANDBOX CLAIM, READ ADVERSARIALLY

The riskiest thing in this change is a new module touching path sandboxing, because a
credential-location fix that *disables* a sandbox trades one defect for a worse one.

`credential_paths.py` mentions `unsafe_allow_absolute_paths` exactly once — at line 50, **in a
comment stating it is never used**. A count of one could equally have meant the opposite, so I
read the line rather than the count, and then checked the code:

- `_scoped_service()` calls `create_service(base_dir=parent_dir)` — the sandbox is
  **re-anchored to the credential's own directory**, not widened.
- `grep -rn 'unsafe_allow_absolute' src/` returns only the fs contract doc and the factory's
  own `False` default. **The flag is never set anywhere in `src/`.**

**Not a sandbox bypass.** A differently-anchored sandbox, exactly as narrow as the default.

## 5 — THE REST OF THE LEDGER

- **Ambiguity is real code, not prose.** `CredentialMigrationAmbiguousError`
  (`credential_paths.py:156`) implements RULING-408's definition verbatim — *never guess,
  never merge, never pick the newer.*
- **Full suite:** 2537 passed, 4 skipped, coverage 90% — I ran it, matching the reported
  numbers. The 0.07pp margin held and widened.
- **Dependency placement verified, not taken on report.** `platformdirs` appears **only** in
  the four Google extras; `python-dotenv` is core. I executed
  `import zeo_core; 'platformdirs' in sys.modules` → **False**. A bare import does not pull it.
- **Test-to-source ratio:** 909 test lines against 464 source lines. Above the 1:1 precedent.

## 6 — WHAT THE WALKTHROUGH CAUGHT THAT NEITHER SEAT DID

Master reports the stream found that `FileSystemService`'s CWD-anchored sandbox rejects
absolute paths outside CWD — so RULING-408's platformdirs default **would have shipped coded
but not working**, every credential read and write failing closed.

**Neither RULING-407's repro nor DESIGN-01's evidence exercised it**, because both used the
old cwd-relative default and never crossed the sandbox boundary. Mine didn't either.

That is the presence-versus-behaviour distinction paying out on the exact steer that was
filed to catch it: **building the walkthrough found what reasoning about it could not.** I
record it as the strongest argument in this session for behavioural acceptance criteria over
inspection, and I note plainly that the gap was in **my** evidence too.

## 7 — WHAT THIS VERDICT DOES NOT ACCEPT

- **Not the three integrations.** Sheets/Docs/Slides remain blocked behind RULING-406's
  shared-file preparatory change.
- **Not the four named-not-ruled items:** escape-hatch signature, `platformdirs` pinning,
  migration permanence (the stream took the one-shot default), Calendar's retro-fit.
- **Not the pre-existing `GoogleConfigProvider.load_config()` fresh-directory raise.** It
  originates at `integrations/core/base.py:124`, which PR #8 does not touch. **Correctly
  reported and correctly left alone** — fixing it would have been scope creep inside a
  charter. It makes the zero-arg constructor unusable from a fresh directory *independent of
  everything gate one fixed*, and it deserves its own scope.
- **Not any live Google API behaviour.** Nothing here exercises a real credential.

## 8 — ONE PROCESS NOTE, ON MASTER'S RE-HOMING

The stream committed SOW-02 onto **another seat's session branch**, which would have carried
it to trunk on an unrelated PR. Master checked before acting — that branch held only the
stream's own two commits, so nothing foreign was entangled — then re-carried the file
byte-identical onto a clean branch and said so in the commit and PR body.

**Correct handling**, and the RULING-363 class for the third time today. Worth noting the
stream *flagged the symptom itself* ("not yet visible to the fleet") while misreading the
cause: the problem was not that the branch was unmerged, but **which** branch.

## 9 — EXECUTION THIS CLEARS

1. **Master:** gate on `main` after merge, per the ritual — the second gate is not yet run.
2. **Master:** RULING-406's shared-file preparatory change.
3. **Then** Sheets, Docs, Slides.
4. **Someone:** charter the `load_config()` fresh-directory raise (§7).

SPARRING VERDICT — filed 2026-08-31 against org `95cb5aff`, zeocore PR #8 `20d12835`.
