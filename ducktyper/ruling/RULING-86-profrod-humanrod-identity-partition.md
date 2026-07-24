---
ruling: 86
title: "The ProfRod/HumanRod identity partition — cartoon=profrod, human=humanrod, contact emails excepted"
authority: master
scope: program:asset-additions      # binds the asset-additions work + every worktree consuming its char-defs/IR
status: ACTIVE
supersedes:
requested_by: ducktyper/sow/asset-additions/ASSET-ADDITIONS-SOW-1-profrod-humanrod-identity-partition.md
created: 2026-07-24
updated: 2026-07-24
landing_commit: self
binds: [asset-additions, all-worktrees-consuming-character-defs]
genre: ruling
---

# RULING-86 — The ProfRod / HumanRod identity partition

## The fork as posed
A 116-file `\brod\b → profrod` sweep (asset-additions, SOW-1; scripts owned by the pre-schema
`guide-sweep` stream) conflated two distinct characters and four unrelated meanings of "rod". The
question: what is each identity's canonical id, and which of the sweep's substitutions stand?

## The bytes it is ruled against
- Two char-defs, both now `characterId: profrod`: the drawn teacher (`species: human, role: teacher,
  status: canonical`) and the video-human host (`species: video-human, role: narrator, status: draft`),
  the latter `git mv`'d under the former (DT-RENAME-HUMAN-06 [1][2], DT-RENAME-RECON-04 [4]).
- Code registries already split correctly in HEAD: `PROFROD_ASSETS` (cartoon sprites) vs
  `HUMANROD_ASSETS` → `media/recordings/humanrod/` (human clips).
- Compiled IR keys the video-human as `profrod` (`"id": "profrod"`, `VIDEO_ASSETS = { profrod:
  HUMANROD_ASSETS }`, `resolveVideoAsset(state.characterId,…)`).

## The ruling (imperative)
1. **The drawn cartoon teacher is `profrod`.** Unchanged; the sweep's alignment to `profrod` stands
   for this character.
2. **The video-human host is `humanrod`.** Its char-def dir is `content/definitions/characters/humanrod/`
   (un-nested), its `characterId` is `humanrod`, and all code/config keying it uses `humanrod`
   (consistent with the existing `HUMANROD_ASSETS` / `recordings/humanrod` split).
3. **The two contact/sender email addresses are a named exception and keep `rod@`**
   (`rod@dreamhuggers.com`, `RESEND_FROM_EMAIL` / `env.ts` `rod@notifications.profrod.ai`). Revert the
   sweep there. Rationale: these are externally-published / deliverability-verified identities, not
   character ids; aligning them buys nothing and risks silent contact-form and mail-delivery breakage.
4. **The recordings path is `recordings/humanrod`** — not the sweep's `profrod`, not the pre-sweep `rod`
   — pending vault verification once `SA_MEDIA_ROOT` is loaded.

## WHY (so this is not re-litigated)
`\brod\b` is not an identity partition; it is a string match. The correct unit of a rename is the
*meaning* (cartoon / human / sender-email / vault-path / agent-service), established before
substitution. This ruling records the partition the sweep should have started from.

## What this ruling explicitly does NOT rule
- **The IR-contract change is NOT closed here.** Retargeting the video-human's IR id `profrod →
  humanrod` regenerates compiled `.ir.json` fixtures and changes the `resolveVideoAsset` key —
  shared artifacts consumed by sibling worktrees. That execution + its cross-worktree sequencing is
  held for Sparring's consistency co-sign (below) before it lands.
- The `services/character-agents/rod/` agent's identity (cartoon vs human) — resolve against bytes,
  do not assume.

## Execution order this clears
SOW-1 §D steps 1–5 (dir un-nest, frontmatter restore, email revert, vault path, agent-service
resolution) are cleared to execute. Step 6 (IR regeneration) waits on the co-sign.

## Sparring co-sign requested
Per the operator's direction, this ruling is raised for Sparring's consistency attestation before the
IR-contract half executes. Sparring: does the partition (and the decision to fence the IR
regeneration as a separate, sequenced, cross-worktree act) read consistent with strategy-layer
directives? Co-sign clean / with caveats / withhold, in a filed artifact.
