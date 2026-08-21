---
sow: rasa-episode
project: ducktyper
rev: m
n: 13
schema_rev: 17
incarnation: caa4b05d
created: 2026-08-21
updated: 2026-08-21
supersedes: l
requested_by: "rasa-episode#12 (Master directive: stand down, no further action -- Master checked the temperature question directly, found NebiusLlmClient's temperature is already per-call overridable (packages/llm/src/providers/nebius.ts:79), and is dispatching a small, separate, dedicated stream scoped to narrative-author's own suggester call (suggestion-provider.ts:123) rather than expanding this stream's scope into packages/narrative-author internals)"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
branch: stream/rasa-episode
last_host: matormini-01
last_head_sow_repo: 3eeafbac3e961495deb75cf10015dcbaa5437038
last_head_work_repo: 91d622fdb9daf82225e2720e0413f0cfd470891c
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "Master explicitly stood this stream down rather than authorizing further attempts, having found the temperature fix is narrowly scopable (per-call override, not a shared-default change) and dispatching a dedicated stream against packages/narrative-author/src/suggestion-provider.ts directly, citing this stream's SOW-11/SOW-12 evidence. Confirmed via git status in both worktrees (org and ducktyper) that nothing was left uncommitted or unpushed at stand-down"
next_three_acts: ["watch for Master's ping that the narrow temperature fix has merged to origin/main", "cd work_worktree && git fetch origin && git rebase origin/main (stream/rasa-episode is 3 commits ahead of its origin/main fork point -- bacb4d1c, ebd95c06, f9a054ec, 91d622fd -- all content-only under content/briefs/, no overlap expected with packages/narrative-author/**, same clean-rebase pattern as both prior dedicated-fix rebases in this stream's history)", "npx dt brief-derive --brief=004-skill-tool-boundaries --target=episode (one retry batch, same up-to-6-attempts shape as before; if it succeeds: verify Mator's registers in {default, confused, realising, excited} AND spokenText verbatim-match held for every beat, then freeze by commit -> dt episode-compile -> dt episode-materialize -> dt episode-render --ratio=9x16 --quality=social --brand=profrod (real render, never -fast, per RULING-338) -> dt episode-midpoints -> report the exact rendered MP4 path plus midpoint stills, ls/ffprobe-verified on disk)"]
restaufwand: 3
ledger:
  - claim: clean-standdown-nothing-uncommitted-or-unpushed
    state: SHIPPED
    commit: "ducktyper@91d622fd"
    check: "git status --short in both sow_worktree (org) and work_worktree (ducktyper) at stand-down time: ducktyper worktree fully clean; org worktree clean of THIS stream's own files (two other streams' untracked SOWs plus the two quackverse handover files restored in SOW-12's own incident, all correctly left untouched -- not this stream's to commit). git rev-parse HEAD in the ducktyper worktree (91d622fd) matches the last commit this stream pushed to origin/stream/rasa-episode in SOW-12's own record -- no local-only work exists"
    gate: "git status + git rev-parse (both run directly at stand-down, not assumed from memory of the prior rev)"
---

# SOW -- rasa-episode Rev M -- standing down clean, narrow temperature fix dispatched to a dedicated stream

## What happened this rev

Master read SOW-11's mechanistic finding and SOW-12's confirmation (content-shape rewrite
did not break the register attractor across two different phrasings, 12 consecutive
byte-identical failures) and, rather than accept this stream's own framing that the
temperature question was necessarily a large, cross-cutting change, checked the actual
source directly: `packages/llm/src/providers/nebius.ts:79` --
`temperature: req.temperature ?? 0.1` -- is already per-call overridable, not a hardcoded
global default. This means a fix can be scoped narrowly to the one
`llm.completeStructured(request)` call site in
`packages/narrative-author/src/suggestion-provider.ts:123`, without touching the shared
default `translator.ts`, `code-narrator.ts`, or any other `@sa/llm` caller relies on --
materially lower-risk than either this stream or Master's own earlier framing had assumed.

Master is dispatching a small, dedicated stream for this narrow fix, scoped to
`packages/narrative-author` internals -- correctly NOT expanding this stream's own scope,
since this stream has consistently stayed out of that package throughout its entire
history (the Nebius provider fix and the beat-0 suggester fix were both handled the same
way, by dedicated streams, not by this one). This stream is stood down: `status: HELD`,
waiting on that dedicated stream's fix to land.

## Confirmed clean at stand-down

- `git status --short` in the org sow_worktree: clean of this stream's own files.
- `git status --short` in the ducktyper work_worktree: clean.
- `git rev-parse HEAD` in the work_worktree (`91d622fd`) matches the last commit this
  stream pushed to `origin/stream/rasa-episode` in SOW-12 -- no local-only work exists.

## Where this leaves the investigation, for whoever builds the temperature fix

The evidence a fix-author would want is concentrated in SOW-11 and SOW-12:

- **SOW-11**: the mechanistic finding -- every suggester call runs at `temperature: 0.1`
  (documented as intentional, "matches the voice services"), and at that near-deterministic
  setting, retries are not meaningfully independent samples. 6 consecutive byte-identical
  failures on Mator's original beat-1 line first surfaced this.
- **SOW-12**: the disconfirmation of the competing content-shape hypothesis for THIS
  specific attractor -- a real, substantial rewrite of the same line (same meaning, very
  different sentence shape, the exact pattern that fixed two OTHER issues in this same
  investigation) produced zero change across 6 fresh attempts. 12 total consecutive
  byte-identical failures across two different texts is the strongest evidence this
  stream has that the register mislabel is a low-temperature single-mode attractor on
  this content, not something a further brief rewrite is likely to fix.

Net across this stream's full history: 29 attempts, 0 episode files. The beat-0
verbatim-span issue (a separate, now-solidly-fixed problem) held clean across all 13
attempts since its own fix landed. The remaining obstacle is narrowly the beat-1 register
attractor, now with a real, targeted, low-risk fix path.

## Discipline ledger (Rev M)

- Filed this stand-down as its own SOW with `status: HELD` rather than letting SOW-12
  silently be the chain's last word while genuinely idle, per the sow-authoring skill's
  Rev 16 terminal-state rule -- same discipline as the earlier Nebius-fix stand-down
  (SOW-7).
- Verified clean state directly (both worktrees) rather than asserting it from memory.
- Did not use this rev to propose or pre-build anything against
  `packages/narrative-author/src/suggestion-provider.ts` even though this stream now has
  detailed knowledge of exactly which line needs a `temperature` override -- consistent
  with the standing practice already established for the two prior dedicated-fix
  dispatches (Nebius endpoint, beat-0 prompt callout) of not touching that package.

## What is NOT done -- restaufwand: 3 (unchanged from Rev L; nothing lost, nothing gained
this rev)

1. The narrow temperature-override fix itself (out of this stream's charter -- the newly
   dispatched stream's job).
2. A successful `dt brief-derive` run, freeze, and full pipeline (compile -> materialize
   -> render with `--brand=profrod` per RULING-338, real render not `-fast` -> midpoints).
3. Operator-eyes MP4 verification.

## Resume pointer

```bash
# once Master pings that the narrow temperature fix has merged to origin/main:
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
git fetch origin
git rebase origin/main          # expected clean -- this stream's 4 commits since the
                                 # last dedicated-fix rebase are all content/briefs/-only
npx dt brief-derive --brief=004-skill-tool-boundaries --target=episode
# if it succeeds: verify Mator's registers in {default, confused, realising, excited}
# AND spokenText verbatim-match held for every beat, then:
git add content/episodes/004-skill-tool-boundaries.md content/episodes/004-skill-tool-boundaries.labels.json
git commit -m "feat(content): freeze 004-skill-tool-boundaries episode from brief-derive"
npx dt episode-compile --episode=004-skill-tool-boundaries
npx dt episode-materialize --episode=004-skill-tool-boundaries
npx dt episode-render --episode=004-skill-tool-boundaries --ratio=9x16 --quality=social --brand=profrod
npx dt episode-midpoints --episode=004-skill-tool-boundaries --ratio=9x16
ls -la "$SA_MEDIA_ROOT/renders/episodes/004-skill-tool-boundaries/"
```

## Channel audit

All decisions across all thirteen revs are filed in this SOW chain. Master's stand-down
instruction and the narrow-scope temperature-fix dispatch are recorded here in full. No
side-channel decisions this rev.
