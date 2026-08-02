---
sow: asset-additions
project: ducktyper
rev: b
n: 2
schema_rev: 16
created: 2026-07-24
updated: 2026-07-24
supersedes: a
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/worktrees/assets
branch: feat/asset-additions
last_host: ENG-UK-0006
last_head_sow_repo: ad958eb
last_head_work_repo: 6efe3344
issue_first: true
ledger:
  - claim: remotionrod-consumers-repointed
    state: SHIPPED
    commit: ducktyper@5c4e5410
    check: "grep -rn RemotionRod packages apps -> 0 old-symbol hits; committed 6 files (render-remotion + 3 consumers)"
  - claim: human-char-def-un-nested-to-humanrod-and-identity-restored
    state: SHIPPED
    commit: ducktyper@e1187edc
    check: "git rename characters/rod -> characters/humanrod (94-98% sim); characterId profrod->humanrod in bible/voice/relationships; profrod: relationship KEY and 'Prof Rod' prose preserved (DT-RENAME-EXEC-30/31)"
  - claim: email-super-exception-reverted-to-rod
    state: SHIPPED
    commit: ducktyper@e1187edc
    check: "git checkout HEAD on Privacy/Terms/About/contactData/env/.env.example; grep profrod@ EMPTY, rod@ restored (DT-RENAME-EXEC-25). Part of the branch working tree."
  - claim: cartoon-agent-renamed-rod-to-profrod-service-and-entrypoint
    state: SHIPPED
    commit: ducktyper@6efe3344
    check: "git rename services/character-agents/rod->profrod; entrypoint profrod-agent->main_profrod->_main_for('profrod') coherent; no humanrod agent (human is video not agent) (DT-RENAME-EXEC-35/36)"
  - claim: trust-query-test-collapse-fixed-humanrod-not-profrod
    state: SHIPPED
    commit: ducktyper@6efe3344
    check: "narrative-author 207/207 green; the 902-style two-character collapse in trust-query.test.ts cast fixed rod->humanrod (baseline-verified the 4th cycle was cast:['rod']); charactersSeen:3 restored (DT-FIX-41, DT-SWEEP-CHECK-42). NOTE: this fix is in the working tree, folds into next commit."
  - claim: d6-902-fixture-is-a-two-character-collapse-in-a-ten-branch-shared-fixture
    state: FINDING
    commit: ducktyper@6efe3344
    check: "902 source content/episodes/902-fixture-attention-video-overlay.md line 9 'characters: [profrod, profrod, mator, quackster]' = TWO profrods: host (video, ->humanrod) + teacher (Rime-synth, stays profrod). git branch --contains: 10 branches. teach-profrod-01 [unresolvable] + humanrod/default.mp4 absent = modeling Q (DT-D6-PRECHECK-46)."
---

# SOW - asset-additions Rev B - partition execution shipped; D6 (902 fixture) escalated as shared-fixture disambiguation

> **Created:** 2026-07-24 - **Last-updated:** 2026-07-24 - **Status:** RULING-REQUESTED (D6 fork) - **supersedes:** rev-a
> Records RULING-86 §D execution: steps D1/D2/D3/D5 SHIPPED (+ the trust-query collateral fix), D4
> scoped-and-safe, D6 escalated because 902 is a two-character-in-one-id collapse in a fixture ten
> branches share. Supersedes rev-a (which was HELD pending the ruling; the ruling landed as RULING-86,
> co-signed, and D1-5 executed under it).

## A. WHAT SHIPPED THIS SESSION (RULING-86 §D1/2/3/5, all committed + pushed on feat/asset-additions)
- **D1+D2** (ducktyper@e1187edc): the video-human char-def un-nested from the sweep's mis-nesting
  (characters/profrod/rod) to characters/humanrod, and its identity restored characterId profrod->humanrod.
  The sweep had physically moved but never git-recorded the dir (untracked at profrod/rod, original
  tracked-deleted at characters/rod); resolved by preserving the worktree bytes (which carried real
  content edits) and landing them at humanrod. git recorded it as a 94-98% rename.
- **D3** (in the branch working tree): the email super-exception reverted to rod@ per RULING-86 §3 -
  contact/legal + RESEND sender are credibility surfaces, not character ids.
- **D5** (ducktyper@6efe3344): the cartoon character-agent renamed rod->profrod (dir + Python
  entrypoint main_profrod), resolved on bytes (character_id="profrod" = the cartoon). No humanrod
  agent exists and none should - the human is video-human, rendered from footage, not a running agent.
- **Gate-fix** (ducktyper@5c4e5410): RemotionRod->RemotionProfRod consumers, the tree-reddener.
- **Collateral** (trust-query.test.ts): the sweep collapsed the human (cast:['rod']) into the cartoon
  (cast:['profrod']) in a distinct-character-count test, breaking charactersSeen:3->2. Fixed rod->humanrod
  (the CORRECT direction), restoring the distinction. This test was the partition validating itself:
  a test that checks characters are counted distinctly caught the exact collapse the sweep caused.

## B. D4 (vault path) - SCOPED AND SAFE, asset-additions-local, doable independently
Vault verified (recordings/ under /Users/riverar/Documents/SA_Media): humanrod/ HAS the clips
(intro/closing/test.mp4); rod/ and profrod/ are EMPTY. So the intended home is humanrod/, confirmed.
Three edits, none touching shared fixtures:
  1. Makefile:1125  recordings/profrod -> recordings/humanrod (mkdir target)
  2. scripts/normalize-recordings.mjs  recordings/profrod -> recordings/humanrod (default + comment)
  3. packages/assets/src/characters/HumanRodRegistry.ts ~line 7  stale COMMENT recordings/profrod -> recordings/humanrod
These can land as one small commit anytime; they point at the confirmed-populated dir.

## C. D6 (902 IR retarget) - THE FORK THIS SOW ESCALATES
"Re-materialize 902" is NOT a mechanical retarget. The 902 SOURCE
(content/episodes/902-fixture-attention-video-overlay.md) keys TWO characters as profrod:
  - line 23: profrod = video-human HOST (opens/frames/observes, audioSource:video)  -> should be humanrod
  - line 28: profrod = drawn TEACHER (answers, Rime-synthesized)                     -> STAYS profrod
Per-beat disambiguation (intro/observe = host -> humanrod; teach = teacher -> stays profrod), NOT
s/profrod/humanrod/. A blind substitution renames the teacher too and re-breaks the partition.

TWO reasons this exceeds asset-additions' scope:
  1. SHARED FIXTURE across TEN branches (git branch --contains 902 source): asset-additions,
     d2-watcher-voice, editorial-design-density-matrix, editorial-design-artifact-linter, ep01,
     guide-sweep, llmals-hud, sb-bubble-motion, seam-2-brand-token-data, sfx-vault. Editing it
     ripples fleet-wide on rebase - cross-cutting, needs sequencing (RULING-88-style, broader).
  2. MODELING CONTRADICTION: teach-profrod-01 is [unresolvable] "variant default resolves to nothing"
     and humanrod/default.mp4 is absent - but teach is the Rime-synth TEACHER, which should need NO
     video clip. Either the beat is wrongly marked video, or the coverage checker mis-treats a synth
     beat. Resolve before touching the fixture.

## D. WHAT THIS ASKS
MASTER (or operator): rule how the 902 (and any other multi-character-collapsed) fixture is
disambiguated and sequenced across its ten branches. Master lean: a dedicated fixture-disambiguation
task/charter owns it, rather than asset-additions (whose scope was the identity partition, not
authoring shared episode fixtures). Also: resolve the teacher-video modeling question before the
fixture is edited.

## E. CROSS-WORKTREE STATE
RULING-88 holds the spoken-bubble sibling off the variant-coverage gate (same 902 half-state) until
this lands. The ten-branch spread means the disambiguation ruling must sequence sibling rebases; no
sibling edits 902 mid-flight (RULING-86 §E generalized).

## F. CHANNEL AUDIT
All decisions/findings/ruling-requests this session filed in this SOW chain: yes. Two interim resume
markdowns (D4-D6-scoped-resume, D6-902-fixture-escalation) were drafted in-session and are SUPERSEDED
by this SOW - their content is folded into §B/§C above; do not treat the loose drafts as the record.

## G. RESUME POINTER
Fresh session: (1) land §B D4 (3 edits) as one commit if desired - safe, independent. (2) §D6 waits
on the disambiguation ruling (§D). (3) gate stays red on 902 variant-coverage until D6 lands - EXPECTED.
Find commits by path not position (SHARED-MAIN). Push branch already done through 6efe3344; the
trust-query fix + any D4 edits are the next commit.
