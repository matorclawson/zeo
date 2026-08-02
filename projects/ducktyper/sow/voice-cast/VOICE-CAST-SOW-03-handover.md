---
sow: voice-cast
project: ducktyper
rev: a
n: 03
schema_rev: 14
created: 2026-07-21
updated: 2026-07-21
supersedes:
status: HANDOVER
lifecycle: HANDOVER
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-voice-cast
branch: feat/voice-cast
last_host: riverar
last_head_sow_repo: 4ffcc04
last_head_work_repo: bb40ae91
issue_first: true
ledger:
  - claim: active-build-plan-is-SOW-02
    state: FINDING
    commit: 4ffcc04
    check: "VOICE-CAST-SOW-02-casting-rewire.md (org 4ffcc04) is the live build plan under RULING-037 Option B. Resume executes its 7 increments in order against the s2 bar, starting at increment 0."
  - claim: increment-1-shipped-but-hollow-until-SOW-02-lands
    state: SHIPPED
    commit: bb40ae91
    check: "1a bc2e6b34 / 1b 43ffc1e8 / 1c bb40ae91 on feat/voice-cast, verify-full green, DURABLE. HOLLOW: character voiceIds miss RIME_CASTING -> narrator fallback; TTSRequest has no modelId. Stands and becomes reachable when SOW-02 lands (RULING-037 s4)."
  - claim: casting-finding-and-ruling-are-filed
    state: FINDING
    commit: 33a8d35
    check: "SOW-01 rev-d (org 33a8d35) carries the byte-cited finding; RULING-037 rules the fix; diary at ducktyper/learnings/voice-cast/2026-07-21-voice-cast.md. All durable."
---

# SOW - VOICE-CAST - SOW-03 - HANDOVER (resume record; session + relay tools ended)

> Created: 2026-07-21 - Last-updated: 2026-07-21 - Status: HANDOVER. The session ended with relay tools degraded. This SOW is the resume pointer; a fresh voice-cast Claude reads it, then RULING-037 + SOW-02 + SOW-01 rev-d to EOF, and continues. It records state; it does not re-decide. A matching inline boot message was handed to the operator to spin up the successor.

## 0. RESUME POINTER (do this first)
Active charter is SOW-02 (org 4ffcc04): finish-forward the casting wiring per RULING-037 Option B. Execute its 7 increments IN ORDER, each behaviorally gated to the s2 bar. START at increment 0 (move audition output from the repo to $SA_MEDIA_ROOT + rm 3 stray profrod mp3s - pure in-lane, no contract change). Recon synth-references.ts before editing. Then inc1..inc6.

## A. Who / where
VOICE-CAST little-Claude, RELAY (you write sha-gated scripts; operator on host riverar runs them). sows: /Users/riverar/repos/profrodai/sovereignagents/org (branch main, BUSY SHARED TRUNK). engine: sovereignagents-voice-cast (feat/voice-cast). Vault: $SA_MEDIA_ROOT (media never in repo). Worktree provisioned + doctor green.

## B. Filed and durable
SOW-01 rev-d org 33a8d35 (recon + E305 + casting-hollow finding, full byte anchors). SOW-02 org 4ffcc04 (the build plan - EXECUTE). This SOW-03 (handover). Diary 2026-07-21-voice-cast.md. Engine: bc2e6b34/43ffc1e8/bb40ae91 (1a/1b/1c, verify-full green, HOLLOW until SOW-02 lands).

## C. The finding that governs (byte anchors - verify, do not trust the summary)
Character voices resolve to the NARRATOR (sirius@arcana); Coda unreachable. tts-rime.ts:96 (RIME_CASTING[req.voiceId] ?? narrator); rime-voices.ts:24-36 (keyed by character id, frozen const, no coda); router returns character.voice so routed.voiceId = voice.yaml voiceId = SPEAKER NAME -> misses -> narrator fallback (pre-existing); interfaces.ts:8-27 (TTSRequest has no modelId); registries/index.ts:117-119 (declares the voice-loader design, never wired); episode-materializer/materialize.ts:162 (same adapter in the real render). E305: 03-cross-validate.ts:257 + narratorMissing() :891-897 (existsSync on characters/_shared/narrator-palette.yaml, a path the palette never occupied; real palette at content/definitions/voices/narrator-palette.yaml). synth-references.ts writes auditions into the repo, must move under $SA_MEDIA_ROOT. BEHAVIORAL PROOF: make voice-audition character=profrod -> sirius, not egbert.

## D. RULING-037 (Master, stream-scoped) - what is ruled
Option B, finish-forward. Wire the voice.yaml registry as source of truth; TTSRequest gains modelId (shared-contract change CLEARED - do not re-escalate); adapter resolves request-facts first, RIME_CASTING for HUD/unknown only, FAIL-CLOSED on unresolvable character (no silent narrator fallback); RULING-036 s3a closes as DELETE (RIME_CASTING -> HUD-only); narrator from palette; s3 = bounded lane into episode-compiler for the narratorMissing stub ONLY; increment-1 commits STAND.

## E. Build plan (SOW-02, in order) + DoD
0 vault-path fix + rm strays. 1 additive TTSRequest.modelId. 2 wire caller from registry (makes recast real). 3 fail-closed adapter. 4 delete RIME_CASTING char rows. 5 E305 stub fix (s3 grant, 002 rc=0). 6 Coda end-to-end. DoD = s2 bar: committed resolution test (adapter speaker == voice.yaml speaker per character) + fail-closed proof + audition re-run producing CAST voices (operator listen = verdict) + 002 rc=0 + narrator/HUD byte-identical + verify-full twice.

## F. Trunk + delivery discipline
Content-address ALWAYS (git log -- <path>; git merge-base --is-ancestor <sha> origin/main); never narrate from prompt position (it goes stale mid-session). Stage ONLY your explicit path; pre-commit hook lints staged sow/ruling .md and fail-closes; NEVER --no-verify (route a hook block to Governance Master). Normal delivery is sha-gated downloads; this session ended tools-down, so inline ASCII heredocs (operator-side wc -l + shasum) are the fallback until tools return.

## G. Do-not-touch
STATE.md (operator's, generated). ducktyper/sow/arch-sep/arch-sep-SOW-45-* (another stream's, untracked). quackster stays astra (RULING-011 R1). episode-compiler beyond the single narratorMissing check.

## H. Channel audit
All decisions, findings, and the build plan are filed in the SOW chain (SOW-01 rev-d, SOW-02, this SOW) + the diary: yes. No exceptions in chat.

- VOICE-CAST, 2026-07-21. The listen is the verdict. Resume at SOW-02 increment 0; the finish line is the operator hearing egbert@coda instead of sirius.
