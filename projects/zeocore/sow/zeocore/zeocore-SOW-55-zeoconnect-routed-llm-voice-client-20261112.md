---
branch: zeocore/router-client-s1-20261117
created: "2026-11-12"
done_when: S1 merged on zeroemployeeorg/zeocore main with fake-broker contract tests and make verify green on the ENG-UK gate; contract with zeoconnect and zeointegrations agreed in writing
genre: sow
last_host: Mac-mini.local
lifecycle: DESIGN-MEMO
"n": 55
project: zeocore
restaufwand: 4
restaufwand_unit: slices
requested_by: "operator directive 2026-11-12 20:58Z and 21:10Z via Architect msg-architect-architect-zeocore-router-client-sow-20261112"
rev: 2
schema_rev: 17
sow: zeocore
sow_repo: zeroemployeeorg/org
status: SUPERSEDED
updated: "2026-12-04"
work_repo: zeroemployeeorg/zeocore
work_worktree: ""
your_next: "Nothing: superseded; no slice of this design will be built in zeocore"
---

# zeocore-SOW-55 — ZEOconnect-routed LLM and voice client

sow: zeocore-SOW-55

## Superseded (rev 2, 4 December 2026)
This design is superseded by the OpenPassword router (stale-PR triage of 4 December, zeoarchitect-maintainer). ZEOconnect is down and sunset, and on 25 November the operator ruled that zeocore drops its hosted module and carries no OpenPassword or ZEOconnect code: apps call OpenPassword through its SDK or CLI. No slice below was shipped under this SOW and none will be built in zeocore. The text below is kept as filed on 12 November. The source-material registrations at the end are not reclassified by this note.

## Order
Every internal seat, app, benchmark and test calls LLM and voice providers through ZEOconnect with its own scoped app token. Provider keys live only in ZEOconnect. Core is the client only: no env fallback and no provider key in any client.

## Scope (src/zeo_core, fake-broker tests, no network, no live calls)
1. Broker LLM client: Moonshot first, then OpenAI-compatible; JSON and streaming; fits the LLMProviderProtocol and chat_once seams in integrations/llms/protocols.py.
2. Routed ASR/TTS through the Broker: reuse voice RoutedASR and RoutedTTS with a Broker engine factory.
3. App-scoped credential: tenant and seat binding, expiry, revocation, modelled on contracts/connections/authorization.py EffectAuthorization; the token comes from the caller, never from the environment.
4. Lifecycle: usage report, cancel, and an explicit unknown-outcome state (no silent retry of a call whose outcome is unknown).

Out of scope: Broker side (zeoconnect), provider definitions (zeointegrations), live provider calls, any key handling.

## Slices
- S1: contract, fake Broker, LLM JSON. First PR 2026-11-17, conditional on the contract agreed by 2026-11-14 (Architect accepted).
- S2: streaming, cancel, usage.
- S3: ASR/TTS.
- S4: Moonshot then OpenAI-compatible definitions wired.

## Gate
make verify on ENG-UK, both readers, Architect signs, zeomerger merges. Public-repo PR bodies start `sow: public`.

## Current seams (gold main c1851902)
LLM clients are synchronous with stream=True inside anthropic.py:319, openai.py:264, ollama.py:221; models.py:115 has response_format. No usage, budget, cancel or scoped-token contract exists in Core today.

## Open
- Contract with zeoconnect and zeointegrations; zeointegrations joint input v2 awaited.
- Id note: SOW-54 files carried by org PR 2170 use number 54; this SOW is 55.

## Source material
Local branch zeocore/voice-router-core-20261029 (tip 6f47d18354106116c59eb608cbd8139bc27ac5f6, not on gold main) is registered as LIVE source material for S3 (ASR/TTS), per Architect ruling 2026-11-12 21:53Z. It stays in the zeocore clone until S3 lands, then is reclassified. A verified bundle holding it: zeo-evidence/zeocore/junkgold-r2-20261112/zeocore-all-tips-20261112.bundle (sha256 1b0956f0097777611c9bc1d1d7d69252c8831e9a036dc9a19b8b2c6708400580).

Local branch rasa-bench/ax-core-consolidated-20261016 (tip 1a442b88747a2309948cf6cd849fd1aa1ebfaa12, not on gold main) is also registered as source material, for S1 and S2: a keyless model-operation client (execution, fenced execution, fenced receipts, docs, tests) bound to owner drafts that are not in this repository. It is kept until S1/S2 land or the contract supersedes it, then reclassified. Its owner is the rasa-bench seat. The sibling branch anthropic-pure-adapter-20261020 is a provider adapter and is held pending a decision on provider definitions belonging to zeointegrations.
