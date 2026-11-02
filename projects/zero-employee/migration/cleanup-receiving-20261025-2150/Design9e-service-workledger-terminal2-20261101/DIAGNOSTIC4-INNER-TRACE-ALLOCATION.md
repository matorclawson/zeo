# Diagnostic4: exact inner proof/guard attribution

sow: Runtime715101 / Design11, same contributor envelope. Root owner disposition; additive diagnostic scope only. Sole writer remains profrod-site-design actor 01a15760-eb2e-79c1-bdd4-91e128549128, same isolated branch. No concurrent Root edit or run.

Base observed over supported ENG SSH: clean head 0cf8b2bc46099032863ceec3b29e5e71d951c4af, tree 57c23550267a5d7f0f593d9b9493d516a1bea3e8.

| Path | Exact preimage Git blob | SHA256 | Permitted hunk |
|---|---|---|---|
| internal/service/ruling_completion.go | a359bd109c1da265a46b5010f790c1d05a181f65 | 143f46327b6cb75e7a26cec53f9d449aead30cf43a5a5fef50015aa7e133b661 | Context-opt-in in-memory diagnostic spans in rulingCompletionProof and completeObservedRuling; minimal unexported diagnostic types/helper in this file only |
| internal/service/ruling_delivery_test.go | 9aab955c2b19097025207fd5c66c2cf9575efb82 | e599f18c38fc4a8e96fadc70d1ebe01161688c33cc943e1bdb9f7c371ecebbf2 | Install recorder only for corrupt-observation mode and emit captured spans after each existing timed pass; verify inactive recorder does not alter ordinary behavior |

The prior test-only allocation could not observe inner operations. This explicit addition permits instrumentation in the first production file; it does not permit a behavior repair or deployment. Register these two exact paths/hunks in the same envelope before editing; preserve earlier diagnostic paths unchanged. If preimages changed, return the actual delta before overlap.

Instrument source selection, historical-request read, authorization read, answer-origin read, initial proof, each guard invocation and its endpoint-current checks, and the journal Finalize call. Record nesting/guard ordinal, elapsed, entry/exit remaining budget, error class and context error. Distinguish initial proof from repeated guard proofs. This identifies where the first deadline occurs and whether repeated proof cost consumes the budget. No organization/workledger source changes in this increment.

Use a context-carried unexported, test-installed recorder, absent by default. No global hook, environment switch, user option, logger or file I/O in timed calls. Recorder only appends fixed-size metadata to a capped buffer (at most128 events per pass, explicit truncation), never returns authority or errors, launches work, acquires external locks, reads source data or changes flow. Reset per pass and print only after the timed call. Record no bodies, credentials or native paths. Preserve return values, proof comparisons, call order/count, endpoint checks, durable operations, locking and contexts. No additional proof reads, cache, warming, retry, authorization skipping, or deadline widening. Account for tracing overhead when interpreting results; no pass alone establishes cause.

Independent source review runs in parallel through existing Review02/zeoreviewer. One new unique owner service-only race/count1/-p1/GOMAXPROCS2/package4m original under unchanged360s bound with drain reserve, after exact claim registration and existing controls; no full gate or learning replay. Keep actual functional failure if it recurs. No fixture workaround. No production installation.

Acceptance: exact source/delta and raw span evidence identify the earliest exhausted inner stage and repeated guard costs, with terminal/custody evidence. Then return a narrowly demonstrated behavior repair proposal with path/preimage/hunk. This diagnostic allocation is not approval for that repair.
