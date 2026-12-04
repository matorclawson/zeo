---
name: Fix SFX enum drift
overview: Cut a sibling worktree (never edit main), then resolve sfx-enum-check by aligning the local vault with the committed 34-entry curated set. Optionally harden pre-push on that branch.
todos:
  - id: worktree
    content: Provision a sibling worktree from origin/main via dt worktree-provision; all later git work happens there, never on main
    status: completed
  - id: uncurate-local
    content: Uncurate casino-audio/card_fan_1 in $SA_MEDIA_ROOT/sfx/manifest.json (Studio Vault toggle or manual edit)
    status: completed
  - id: verify-gate
    content: From the worktree, run dt sfx-enum-check then dt verify to confirm 34-entry parity
    status: completed
  - id: optional-pre-push
    content: (Optional) On the worktree branch, add npx dt sfx-enum-check to .husky/pre-push if team wants push-time enforcement
    status: completed
isProject: false
---

# Fix sfx-enum-check drift (card_fan_1)

## 0. Worktree first — never work on `main`

This checkout is on `main` (`90f44bd9`). Per [`.claude/WORK-REPO.md`](.claude/WORK-REPO.md): one worktree per stream, branch `<seat>/<topic>`, cut from `origin/main`. Do **not** edit files, run generators, or commit on `main`.

Provision before any other work:

```bash
# from the primary checkout
dt worktree-provision --path=../ducktyper-sfx-enum-drift --branch=ops/sfx-enum-drift
```

That creates the worktree, symlinks `.env` from this checkout, `npm install`s, and runs `link-media` / `link-fonts` (`docs/CLI.md`). Then move the session into that path (`move_agent_to_root`) so subsequent commands run there.

Two fields stay distinct:

- **Git** lives in the worktree on `ops/sfx-enum-drift` (or similar). `main` stays clean.
- **Vault** (`$SA_MEDIA_ROOT/sfx/manifest.json`) is machine-local and shared across worktrees. Uncurating `card_fan_1` is a vault edit, not a `main` commit — but verify and any hook change still run **from the worktree**.

If the optional pre-push hardening is skipped, the worktree still hosts `dt verify` so we never dirty or accidentally commit on trunk.

## Diagnosis

The gate compares **two sources**:


| Source                                                                                     | Role                                                                           |
| ------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------ |
| `[packages/episode-ir/src/constants.ts](packages/episode-ir/src/constants.ts)` (committed) | Generated `SFX_NAMES` / `SFX_FILES` block — **34 curated ids**                 |
| `$SA_MEDIA_ROOT/sfx/manifest.json` (local vault)                                           | Live manifest — **35 curated ids** on this machine (`casino-audio/card_fan_1`) |


`[packages/cli/src/ops/sfx/generate-sfx-enum.mjs](packages/cli/src/ops/sfx/generate-sfx-enum.mjs)` filters `curated === true`, renders the block, and `--check` byte-compares committed vs generated. Your local vault has one extra curation flag; origin/main is not broken — **this machine's vault drifted**.

Evidence the repo canonical set is 34:

- Committed `[sfx-sidecar.generated.json](packages/episode-ir/src/sfx-sidecar.generated.json)` has exactly **34** `"curated": true` entries; `card_fan_1` is `"curated": false`.
- `[sfx-resolver-failclosed.test.ts](packages/episode-compiler/tests/unit/sfx-resolver-failclosed.test.ts)` deliberately uses `casino-audio/card_fan_1` as the **uncurated vault sound** red fixture — promoting it would require changing that test.
- No authored content references `card_fan_1` ([932](content/episodes/932-fixture-sfx-library.md) uses `card_shuffle`; [933](content/episodes/933-fixture-room-with-the-answer.md) explicitly rejected card-slide sounds for narrative reasons).

```mermaid
flowchart LR
  vault["SA_MEDIA_ROOT/sfx/manifest.json"]
  gen["dt sfx-enum"]
  constants["constants.ts SFX block"]
  check["dt sfx-enum-check"]
  vault --> gen --> constants
  vault --> check
  constants --> check
  check -->|"byte-equal"| pass[verify step 1b OK]
  check -->|"drift"| fail[verify RED]
```



**Why push succeeded:** `[.husky/pre-push](.husky/pre-push)` runs content-lint, hygiene-check, lint-ci, typecheck, test — **not** `sfx-enum-check`. Only `[make verify](Makefile)` (step `[1b/6]`) runs it.

## Recommended fix (elegant + bulletproof)

**Do not run `dt sfx-enum` and commit** for this drift. Regenerating would bake your machine-local vault curation into a shared file that other operators (still on 34 curated entries) would then fail against — trading one machine's drift for everyone else's.

Instead, **revert the local curation act** (after the worktree exists):

1. **Uncurate `casino-audio/card_fan_1`** in `$SA_MEDIA_ROOT/sfx/manifest.json`
  - Studio Vault UI: Vault → SFX → find `casino-audio/card_fan_1` → toggle off **Curated** (`[setSfxCurated](apps/studio-web/src/server/vault.ts)` writes the manifest)
  - Or manual edit: set `"curated": false` (or remove the key) on that entry
2. **Confirm the gate from the worktree**
  ```bash
   cd ../ducktyper-sfx-enum-drift
   dt sfx-enum-check   # expect: "34 curated ids, committed == generated"
   dt verify           # full gate including step 1b
  ```
3. **No repo commit required** for the uncurate path — committed `[constants.ts](packages/episode-ir/src/constants.ts)` already matches the canonical 34-entry set. Keep `main` untouched.

This preserves the design contract from the generator header:

> *Promoting a sound is a CURATION act — flag its manifest entry curated, run `make sfx-enum`, commit*

Curation without the enum commit (or enum commit without team-wide vault sync) is exactly the drift the gate is meant to catch.

## Optional hardening (closes the pre-push gap)

If you want this class of drift caught before push (not only at `dt verify`), do it **on the worktree branch**, then PR — never edit `.husky/pre-push` on `main`:

- Add one line to `[.husky/pre-push](.husky/pre-push)` after hygiene-check:
  ```sh
  npx dt sfx-enum-check
  ```
- Tradeoff: every push requires `SA_MEDIA_ROOT` set and vault linked (`dt link-sfx`); pushes fail if vault manifest ≠ committed enum. That is intentional for a bulletproof gate, but heavier than today's pre-push.

Recommend doing this **only if** the team agrees all pushers maintain a synced vault locally.

## Future: if card_fan_1 should ship to everyone

Only pursue when there is an **authored need** (episode/daily post names the sound) and **team vault sync**:

1. Ensure `sfx/library/casino-audio/card-fan-1.ogg` exists in the **shared** vault (not just this machine).
2. Set `curated: true` on that entry in the **shared** manifest (Studio Vault or ops script).
3. Run `dt sfx-enum` → updates only the marked block in `[constants.ts](packages/episode-ir/src/constants.ts)`.
4. Update `[sfx-resolver-failclosed.test.ts](packages/episode-compiler/tests/unit/sfx-resolver-failclosed.test.ts)`: replace `casino-audio/card_fan_1` with another sound that remains uncurated (e.g. `casino-audio/card_fan_2`, also `curated: false` in sidecar).
5. Refresh sidecar if needed: `dt sfx-sidecar` (informational metadata; separate from enum gate).
6. Update fixture copy in [970](content/episodes/970-fixture-sfx-package-resolve.md) if it hardcodes "34 curated" counts.
7. `dt verify` → commit constants.ts (+ test/fixture touch).

Sidecar notes for when you evaluate promotion: `card_fan_1` is 0.72s, `loud_enough: true`, under the 2s dispatcher cap — technically usable, but unused in content today.