---
name: Branch merge fixtures
overview: Commit vault-links hardening on three-surface, merge chalk-outro (which already contains multi-brand), cherry-pick the stale dt-cli commits, then author and ship a new profrod three-surface fixture set before opening a PR into main.
todos:
  - id: phase0-vault-commit
    content: Discard local 963; commit vault-links hardening on three-surface; clean tree
    status: completed
  - id: phase1-merge-chalk
    content: Merge cursor/profrod-chalk-classroom-outro into three-surface; resolve conflicts (chalk treatment + three-surface backpressure/vault win as specified)
    status: completed
  - id: phase2-cherrypick-dt
    content: Cherry-pick 10bab483, 179e9f23, f15abeef onto integration tip; resolve Makefile/eslint/cli conflicts
    status: completed
  - id: phase3-new-fixtures
    content: Author + lint + compile/materialize/render new profrod episode, HUD, comic-slides; commit sources + IR/cache only
    status: completed
  - id: phase4-gate-pr
    content: dt doctor + agent-smoke; push; open PR into main
    status: completed
isProject: false
---

# Integrate feature branches + profrod three-surface fixtures

## Decisions (locked)

- **Working tree:** Commit vault-links hardening now; discard local hold-only 963 — chalk-outro’s voiced 963 wins on merge.
- **Verification:** Author a **new** coordinated profrod set (episode + HUD + comic slides), compile/render, commit sources + staged IR/cache — not just re-run existing fixtures.
- **`multi-brand-studio-separation`:** No separate merge; it is fully contained in `cursor/profrod-chalk-classroom-outro`.
- **`dt-cli-absorb-scripts`:** Do **not** merge the branch tip (141 commits behind main). Cherry-pick its 3 unique commits onto the integration tip.

## Branch graph

```mermaid
flowchart LR
  main["main 53c0de81"]
  base["shared d93ac6a5"]
  three["three-surface + vault WIP"]
  chalk["profrod-chalk-classroom-outro"]
  dt["dt-cli 3 commits"]
  integ["integration tip"]
  fixtures["new profrod fixtures"]
  main --> base
  base --> three
  base --> chalk
  three --> integ
  chalk --> integ
  dt --> integ
  integ --> fixtures
  fixtures --> mainPR["PR into main"]
```

## Phase 0 — Clean three-surface working tree

On `cursor/three-surface-backpressure-fixtures`:

1. **Discard local 963** (source + IR + `.episode-cache`) so merge brings chalk’s voiced fixture cleanly:
   - `content/shows/profrod/episodes/963-fixture-profrod-chalk-outro-proof.md`
   - `packages/assets/public/episodes/963-fixture-profrod-chalk-outro-proof.{ir,actions}.json`
   - `.episode-cache/963-fixture-profrod-chalk-outro-proof.*`
2. **Commit vault hardening only** (one commit), including:
   - New: [`packages/cli/src/ops/media/vault-links.ts`](packages/cli/src/ops/media/vault-links.ts), [`packages/cli/tests/vault-links.test.ts`](packages/cli/tests/vault-links.test.ts)
   - Modified: [`packages/cli/src/commands/media.ts`](packages/cli/src/commands/media.ts), [`packages/cli/src/commands/meta.ts`](packages/cli/src/commands/meta.ts), [`apps/studio-web/src/server/doctor.ts`](apps/studio-web/src/server/doctor.ts), [`.gitignore`](.gitignore), docs/`AGENTS`/`Makefile`/`CAPABILITIES`/`README`/`capabilities.generated.json` as already dirty
3. Confirm `git status` is clean before merging.

## Phase 1 — Integrate chalk-outro into three-surface

```bash
git merge cursor/profrod-chalk-classroom-outro
```

Expect overlap mainly in brand/outro + staged IR for 959/960/963/gate2. Resolve conflicts preferring:

- **Chalk treatment / voiced 963 / ClassroomFaces / ChalkClassroomOutro** from chalk-outro
- **Backpressure content + HUD ship fixes + vault untrack + vault-links** from three-surface

Do not merge `multi-brand-studio-separation` separately.

## Phase 2 — Cherry-pick dt-cli (rebase onto current tip)

In order (oldest → newest):

1. `10bab483` — lint:ci for `@ducktyper/cli` ops/core  
2. `179e9f23` — Makefile scripts paths after ops absorb  
3. `f15abeef` — package-lock cleanup  

Likely hotspots: [`Makefile`](Makefile), [`eslint.config.mjs`](eslint.config.mjs), [`packages/cli/src/*`](packages/cli/src). Resolve against the post-vault / post-chalk tree; keep vault-links doctor behavior intact.

If a cherry-pick is empty/obsolete after resolve, skip with a note rather than force-fitting stale deletions.

## Phase 3 — New profrod three-surface fixtures

Author a coordinated set under a fresh numeric id (next free in the 97x fixture band, e.g. **974** / date **2026-08-19** — confirm no collision before writing):

| Surface | Path | Ship |
|---------|------|------|
| Episode | `content/shows/profrod/episodes/<NNN>-fixture-profrod-<name>.md` with `brandId: profrod`, prefer `audio.kind: hold` for no-VO gate | `dt episode-compile|materialize|render --episode=<stem> --brand=profrod --ratio=9x16 --quality=social` |
| HUD | `content/daily-posts/2026-08-19-<name>.md` with required `video.bgm` + Voiceover | `SA_ACTIVE_BRAND=profrod dt hud-render --post=2026-08-19` |
| Comic slides | `content/protocols/<NNN>-fixture-<name>.md` (legacy slides) | `SA_ACTIVE_BRAND=profrod dt comic-slides-render --protocol=<stem>` |

Prereqs: `SA_MEDIA_ROOT` set, `dt link-media && dt link-fonts`, `dt content-gen`, lint each source.

**Commit:** source `.md` + `packages/assets/public/episodes/<stem>.{ir,actions}.json` + matching `.episode-cache/<stem>.*`.  
**Never commit:** `$SA_MEDIA_ROOT/renders/**` or vault publicDir symlinks.

Theme: short profrod classroom acceptance (distinct from 963 chalk outro and 973 backpressure) so the merge tip is proven end-to-end.

## Phase 4 — Gates + land on main

1. `dt doctor` (vault links fail-closed)  
2. `dt agent-smoke` (and `dt verify` if time / before push)  
3. Push integration branch; open PR into `main` summarizing: three-surface + chalk-outro + vault-links + dt-cli cherry-picks + new profrod fixtures  
4. Do **not** force-push any of the source feature branches unless you explicitly ask later

## What not to touch

- No edits under `.content-collections/generated/` by hand  
- No committing machine-local `packages/assets/public/{media,anchors,compiled,music,recordings,sfx,fonts}`  
- No merging `dt-cli-absorb-scripts` as a whole branch  
- No separate merge of `multi-brand-studio-separation`
