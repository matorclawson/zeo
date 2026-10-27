**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** ACTIVE · **Given by:** the operator, about 00:52Z · **Written by:** the Architect at 00:47Z

# DIRECTION: the voice router leaves rasa-community-resources; zeocore takes the router, zeo-integrations the vendors

## The operator's words, verbatim
> operator here, we also have in rasa-community-resources a voice router that we implemented and is lost there, it will be better served if instead it is absorved by zeo-integrations and zeocore and thus, we can also have those integrations there

## What exists (read by the Architect at 00:47Z)
- **Code:** RasaHQ/rasa-community-resources, patterns/voice-vendor-router/: about 8,300 lines of Python, with tests, uv.lock and a Makefile, under Apache-2.0. The design note is docs/VOICE_ROUTER.md, by Rod Rivera, 2026-09-02. Last changes 2026-09-30 (PR 55, the fix for Rasa 3.21).
- **Router core:** voicerouter/: contract, base, routed_asr and routed_tts, failures, health, metrics, bench, audio, utterance.
- **Vendors:** voicerouter/providers/: assemblyai, aws, elevenlabs, google, neuphonic, neutts_native, openai, speechmatics, vosk and whisper, plus shared HTTP, SDK and local helpers.
- **Mantle glue:** agent.yml, integrations.yml, skills, native and examples.

## Decided
- **zeocore takes the router core**: the vendor-neutral contract, routing, failover, health, metrics and bench. It stays dependency-light.
- **zeo-integrations takes the vendor providers**, one module per vendor in the one zeo-integrations package. No PyPI project per vendor.
- **rasa-community-resources keeps only a thin Mantle example** that depends on the published zeocore and zeo-integrations. The pattern there points to them, so nothing is left lost.
- **Keys:** vendor keys follow DIRECTION-api-keys-in-zeoconnect-2026-10-27. Calls go through ZEOconnect, never through .env keys.
- **History:** the move keeps the authorship and the Apache-2.0 notices, and cites the source commit.

## Owners and times
- zeocore: the core module.
- zeointegrations: the providers.
- rasa: the RasaHQ side, as a PR in the company repo, with the council's approval as a PR comment and a manual merge per the RasaHQ rule.
- A joint plan, with the split by file, the tests carried over, the order and the dates, by 27 Oct 12:00Z. It does not displace tonight's Rasa issue or the Kimi route.
