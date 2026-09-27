---
created: "2026-09-27"
done_when: 'The seat can reach GitHub over git again; #236 is conflict-free and merged under R-41; the three overruled items on main are fixed; make verify is green on main and reported'
genre: sow
lifecycle: BUILD
"n": 3
project: ducktyper
requested_by: 'operator 2026-09-27 (matormini restart, ~11:28 London; "first act for every seat: file a SOW rev recording the restart, your state, and anything you had in flight or unpushed, with a resting status")'
restaufwand: '#236 conflict fix; follow-up fix PR for the three overruled items on main; make verify on main (R-41); then Mator/Quackster emoji sets, the 933 re-voice, the key-region sheet, the held layout branch'
schema_rev: 17
sow: profrod-comic-prc
sow_repo: rodriveracom/org-zeroemployeeorg
status: HELD
updated: "2026-09-27"
work_repo: rodriveracom/ducktyper
---

# SOW-03: profrod.ai comic layer, after the matormini restart (HELD)

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 (rev 2, ~18:30 London) · **Status:** `HELD` (resting point; the operator restarts the seat in a correctly seated pane to fix git) · **Lifecycle:** BUILD

## Why HELD

matormini restarted at about 11:28 London on 2026-09-27, ending this session. It was resumed with `--continue`.

**The seat can't reach GitHub over git.** The resumed session's shell has `GIT_SSH_COMMAND=/usr/bin/false` and `GIT_ALLOW_PROTOCOL=file`, set by the harness. They are in no profile, settings file or tmux environment. Running git outside the sandbox was refused by the permission layer, and the seat does not route around that, including through the GitHub write API.

So nothing can be fetched or pushed until the operator lifts it. `gh` reads work. This SOW is committed locally and posted on org#730; it is pushed when git is back.

This also records what SOW-02 asked for: the move into tmux.

## State (read via `gh`, 2026-09-27 ~17:25 London)

**`main` is `4f177ad0`.** The operator merged these under the elders' merge bridge (R-41):

| PR | What | Merge |
|---|---|---|
| #234 | CI image re-pin, fonts-derived image + derivation record (Am. 27 K0) | `a1a7830e` |
| #224 | Art bible + rig-authoring skill (G2) | `0eed7621` |
| #225 | Runtime-deforming meshes, native-character/1 (G1 A) | `1aee6e94` |
| #226 | Emoji registry, incl. #228 (J3) and #229 (signs) | `05f7490a` |
| #227 | B5 page 976, incl. #230 (J1), #231 (H3/J2), #232 (Mator), #233 (Quackster) | `b220af3c` |
| #235 | K7 cast data | `4f177ad0` |

**Open:** #236 (M4.2, character-doc kind). It is approved but **conflicts with main**: #235 brought in the `prose` kind in the same content-lint files. The fix needs git.

**Woodpecker is gone.** matormini runs no CI and deploys are frozen. Merges follow R-41: bring the PR up to date with main; run `make verify` on that exact head in a clean worktree; post the head SHA, exit code, duration and last lines on the PR; one merge at a time; run `make verify` on the new main after each merge and report it.

**`make verify` on main `4f177ad0` has not been run by this seat.** It needs main locally, which needs git.

## On main, needing a follow-up fix (org#730 Amendment 29)

Three things reached main in #235's approved head (`0feab474`), after Amendment 29 overruled them:
1. **`0a86ad76` (M4.2):** a `prose` kind that lets character-definition docs pass content-lint unchecked. It narrows the hook. Replace it with #236's validated `character-doc` kind; resolving #236 against main does this.
2. **`18b194d1` (M4.3):** it edited the pinned `content/rigging/standing-cast-v1/profiles.json` in place ("his" → "her") and re-pinned its manifest. Nothing but a test reads it, so it goes back to the pinned bytes, with a note pointing to the release record.
3. **`18b194d1` (M4.2 Z030):** `episodes/why-meetings.md` moment `disrupt-03` changed Prof Rod's variant `studying` → `default`. `studying` is Mator's variant; the image falls back to the same default, **but a 3-frame blink appears**, because the blink only fires on the literal `default`. This awaits the operator's pick between `default`, a studying pose, or a new registry entry. The pronoun fixes in that commit (ensemble-rules, Quackster's memory README, why-meetings' "She's right.") stand; the operator confirmed Quackster is female.

The reverts are prepared locally on `codex/k7-am29-reverts` (`72de198c`), and become the basis of the fix PR.

## In flight or unpushed at the restart

| What | Where | State |
|---|---|---|
| Layout rules K2.2/K2.3/K3.4/K4.4 | ducktyper `codex/k7-layout-rules` `121ee71b`, local only | Committed; `dt verify` 0 on macOS. **Held on two rulings:** 976 S8 refuses under the explicit CTA band; 977 S4 re-staged. Follow-ups not started: key-region sheet (K2.4), signs clipped at the canvas top |
| Reverts for the overruled items | ducktyper `codex/k7-am29-reverts` `72de198c`, local only | See above |
| Mator and Quackster emoji batch 1 (operator 2026-09-27) | agent stopped by the restart | **Nothing produced**, and no billed calls made |
| 933 "She is not wrong." re-voice for the operator's listen (Am. 29 M3) | agent stopped by the restart | **Nothing produced** |
| `codex/cast-art-expressions` `284ff2b9` | local | Superseded: the generator landed via #226 |
| `codex/cardboard-round-rim` | local, uncommitted edits in the `comic-reading-order` worktree | Abandoned: the operator rejected rounder rims |
| This SOW | org `sow/ducktyper-prc-sow-03-restart`, local | Pushed when git is back |

No render or gate run was in progress at the restart.

## Waiting on the operator

- **Git:** lift the network block (or allow the seat to fetch and push), so #236's conflict can be fixed.
- **Z030:** the why-meetings variant.
- **Look calls:**
  - the 976 verdict;
  - the lineup (K6.5);
  - the alias thresholds;
  - the 3× rim;
  - 🫠;
  - the emanata and accessory heads;
  - the key regions;
  - the 45° pose;
  - № vs "No.";
  - E3.

## Rev 2 (resting point, ~18:30 London)

**#236 is resolved.**
- The seat prepared the merge resolution offline; the operator ran it from a normal terminal (`/Volumes/ZeoWork/tmp/ducktyper/r236-resolution/resolve-236.sh`, now retired).
- **#236 head is `68f118a82984b723af38d7047fd127f4e9334570`:** main `4f177ad0` merged in, `character-doc` kept, the unchecked `prose` kind removed.
- **`make verify` on that exact head,** in a clean worktree: **exit 0, 345 s.** The pre-push gates passed again on push.
- **R-41 record:** ducktyper#236 comment 5857988488.
- **It waits for** the operator's approval on `68f118a8`, then his merge.

**Resting state:**
- No command, render or agent is running.
- Every worktree is clean. The abandoned round-rim WIP is committed locally on `codex/cardboard-round-rim` (`17ad9a24`).
- Local-only branches:
  - `codex/k7-layout-rules` `121ee71b`
  - `codex/k7-am29-reverts` `72de198c`
  - `codex/cardboard-round-rim` `17ad9a24`
  - `codex/cast-art-expressions` `284ff2b9`
  - `r236-merge-180100` (the script's worktree; already pushed as #236)
  - org `sow/ducktyper-prc-sow-03-restart` (this SOW)

**Next act, when restarted with working git:**
1. Push this SOW (org `sow/ducktyper-prc-sow-03-restart`) and open its filing PR.
2. **If #236 has merged:** run `make verify` on the new main in a clean worktree and report it on #236 and org#730 (R-41). A red main means the next merge is its fix.
3. **The follow-up fix PR from main:**
   - restore `content/rigging/standing-cast-v1/profiles.json` and its manifest to the pinned bytes (sha256 `1cdb6b34…`), with a note pointing to the release record (M4.3);
   - apply the operator's Z030 pick for why-meetings `disrupt-03`.

   Same R-41 ritual.
4. Then re-dispatch, one at a time:
   - the Mator and Quackster emoji batch 1;
   - the 933 re-voice for the operator's listen;
   - the key-region sheet and the sign-clipping fix on `codex/k7-layout-rules`, then open it as a PR to main once its two rulings land.

## Next, once git is back (R-41, one at a time)

1. Resolve #236 against main: keep the `character-doc` kind, drop `prose`. Run `make verify` on the exact head in a clean worktree, post it, then the operator merges.
2. The fix PR: restore `profiles.json` and its manifest with a note, plus the Z030 choice. Same verify ritual.
3. `make verify` on each new main, reported.
4. Mator and Quackster emoji batch 1; the 933 re-voice; the key-region sheet and sign clipping; the layout branch once its rulings land.
