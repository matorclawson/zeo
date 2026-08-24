---
sow: rasa-hud
project: ducktyper
n: 12
rev: 2
schema_rev: 17
incarnation: dc0fc67e
created: 2026-08-23
updated: 2026-08-23
supersedes: 11
requested_by: "operator authorization of SOW11 q1 on 2026-08-23"
status: HELD
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-rasa-hud-sow10-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-rasa-hud-narration-pilot-20260823
branch: stream/rasa-hud-narration-pilot-20260823
last_host: rodbot
last_head_sow_repo: c0ad84852cd20beb397b14190e02bd734c6f4b41
last_head_work_repo: 749e87c3
issue_first: true
done_when: "A separately-authorized full 2026-08-22 ProfRod pilot has complete matched narration and forced alignment, dynamic retiring demo screens, no verbatim captions/mouth animation/speech bubbles, passing code/audio/layout gates, and operator eyes and ears acceptance."
restaufwand: 7
ledger:
  - claim: sow11-authorized-provider-calls-consumed-once
    state: FINDING
    commit: "ducktyper@749e87c3"
    check: "Exactly one Rime synthesis and one Speechmatics Enhanced Batch alignment completed. No provider retry occurred. Durable INVALID_PARTIAL manifest records client request IDs, unavailable provider response IDs, uncertain billing, hashes, audio facts, returned timings, rates, and estimated maximum USD 0.0508266667."
    gate: "durable paid-output ledger and no-retry audit"
  - claim: single-request-materialization-is-invalid
    state: FINDING
    commit: "ducktyper@749e87c3"
    check: "The request contained 920 characters while official Rime API documentation states 500 characters/request. Returned 43.44s audio and alignment end at 'between them.' while the authored 154-word script continues. Manifest status is INVALID_PARTIAL, renderEligible false, and no current pointer exists."
    gate: "source-to-audio coverage and official provider limit"
  - claim: future-single-rime-overlimit-requests-fail-before-network
    state: DONE
    commit: "ducktyper@749e87c3"
    check: "HUD provider planning now rejects 501 characters and accepts 500; full HUD package gate passes 14 files and 136 tests plus typecheck and strict lint."
    gate: "behavior test and package gates"
open_questions:
  - id: q1-semantic-chunk-rematerialization
    question: "Authorize a new plan only after its deterministic sentence-boundary chunks and concat probe are filed: at most two Rime Coda calls totaling the same 920 characters plus one Speechmatics Enhanced Batch alignment, additional hard ceiling USD 0.06, with the current partial never reused as valid audio?"
    status: OPEN
next_three_acts:
  - "Obtain the chunking and additional-spend ruling; make no provider call and no render while held."
  - "If authorized, prove deterministic <=500-character sentence chunks, seam-safe audio concatenation, exact full-script lexical coverage, and cost cap before any network."
  - "After a valid complete narration bundle and remaining dynamic-demo gates, request separate production-render authorization; SOW11 authorization explicitly excluded render."
---

# SOW — Invalid partial provider result held on Rime request limit

## Outcome first

The SOW11 authorization was consumed exactly once and did not produce render-eligible
narration. The paid MP3 and alignment are preserved as invalid evidence. No current
pointer was written, no render was started, and neither provider was retried.

The durable ledger is:

`SA_Media/store/hud-vo/2026-08-22/f7c116436b23680c6e4f3098ea91239eefc57f3228713628d1f8a3b90c8c3571/manifest.json`

It marks `status: INVALID_PARTIAL`, `renderEligible: false`, and records all facts the
existing provider ports expose. Both ports discard provider response IDs, so the ledger
records generated client request IDs and explicit null response IDs rather than inventing
them. Provider-side billing was not returned; the ledger therefore labels billing
uncertain and calculates a conservative maximum estimate from the authorized public
rates.

## Calls, evidence, and economics

- Rime client request ID: `b2ff22eb-b1b2-44bb-8190-a169790b3d63`
- Speechmatics client request ID: `b5b93d94-af43-4807-9562-42740726ff32`
- Rime calls: 1; Speechmatics calls: 1; retries: 0
- Audio: MP3, 24 kHz, mono, 160 kbps, 43.44 seconds
- Audio SHA-256: `6b8c44da7c272686dfa44409b1e3f09a77948e67562321a604cab42a0bd66842`
- Alignment SHA-256: `0b80fe941150262896b6b68c71df8b0dc2a11922b66e17c4d5ff02fc6b1f6b4a`
- Returned entries: 118; lexical: 108; zero-duration punctuation: 10
- Maximum estimated Rime cost: USD 0.046
- Estimated alignment cost: USD 0.0048266667
- Maximum estimated total: USD 0.0508266667, below the authorized USD 0.06 ceiling

Logs and offline diagnostics remain under
`SA_Media/tmp/rasa-hud-narration-pilot-20260823/`.

## Falsification diagnosis

Hypothesis: the existing one-request driver silently exceeded Rime's provider boundary.
Direct evidence: it submitted 920 characters; the current official Rime API page states a
500-character request limit; returned audio/alignment ends at the clean sentence boundary
`between them.` while the source continues through project memory, skill memory, and the
closing portability payoff.

Falsifier: audio or timings covering those remaining authored sentences. Neither exists.
Blind spot: the Rime port returns only audio bytes, not provider headers, response ID,
billed-character count, or an explicit truncation field. The exact server-side truncation
mechanism and charge cannot be claimed as confirmed.

The initial validator error at timing index 10 was a second, independent defect: the
Speechmatics adapter maps punctuation into `WordTiming`, yielding valid zero-duration
punctuation markers that the HUD lexical validator rejected. Filtering punctuation would
remove that false red but would not restore the missing narration, so no offline repair can
make this bundle valid.

## Forward fence

Commit `749e87c3` adds a pre-network 500-character single-request gate. A valid next design
must split at authored sentence boundaries into deterministic chunks no longer than 500
characters, preserve pauses without speaking stage directions, concatenate without a
click/gap/codec seam, align the complete combined audio once, and prove full-script
coverage. The invalid partial may remain evidence/cache provenance but must not be reused
as accepted narration.

That revised plan needs a new authorization because it changes the maximum Rime call count
from one to two, even though total synthesized characters remain 920. After a valid bundle,
a separate render authorization is still required: the operator's SOW11 approval said
`NO render`, and the dynamic-demo implementation and audio/perceptual gates remain open.
