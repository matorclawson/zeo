sow: ducktyper-ops-SOW-1 (consumer evidence only; not source approval)
Patch: /Volumes/ZeoWork/zeo-evidence/ducktyper/sow07-qualification-v2-20261019/candidate.patch, 47820 B, sha256 ecf4f2ac20ae233398b56943b26c3f5b258b061fc639765aa7228c7be9c09019 (verified by me).
SCOPE READ: whole authoring-lifecycle.ts, producer-author.ts and producer.ts hunks, CLI test hunks, adapter test TITLES only (bodies of the 17 adapter tests not read). NOT RUN: nothing executed, no mutants run.

MEETS my checklist (by reading): wx exclusive claims; original .authoring bytes untouched; numbered immutable claim/terminal files; explicit retryAfter digest, no auto-follow; completed final; changed chain/intake refused; malformed/truncated fail closed; killed run stays fenced (no terminal -> no retry); cost chain with unknown liability kept.

GAPS (consumer view):
G1 Story A cannot use this patch: its marker is legacy (no attempt-1 claim) -> AUTHORING_LEGACY_TERMINAL_BINDING_REQUIRED by design. Story A needs the SOW-08 migration; the patch alone unblocks nothing for it.
G2 Prior cost not carried: initial prior = 0 and producer-author appears to pass no costs() callback, so every terminal records unknownCost:true. USD 0.0152825 (3 calls, 125,423 in / 9,134 out) of story A and any LLMaLS per-call receipt cost are not in the chain; the <= USD 5 arithmetic cap cannot be checked from the outcome file. Needs a seed for migrated legacy cost and a costs() source bound to the LLMaLS receipt digest.
G3 Half-state: first-attempt order is original marker, then mkdir history, then attempt-1 claim. A crash between marker and claim leaves a marker that reads as legacy -> fenced forever with no engine-owned way out. Fail-closed, but no test names it. Write the claim first or add a test and say the recovery path.
G4 sourceCommit comes from `git rev-parse HEAD` on the engine directory. An installed App/release (or a pinned copy without .git) would throw before any claim. State how an installed release provides it, and test the no-git case.
G5 Failure class is free text (detail, 2000 chars). My story review classifies provider failure / none-of-fit / check failure by hand; a small enum field would make that checkable. Also detail may carry provider error text; confirm it is scrubbed.
G6 Raw ENOENT when retryAfter digest is not in the chain or an earlier terminal is missing; no coded error. Minor.
G7 Draft packet says 8 mutants + control, NOT_RUN; kills must be assertion kills. I need the failing test names per mutant at exact head.
G8 Concurrency test exists by title ("two simultaneous processes"); confirm real processes and a kill -9 injection between claim and terminal, not only truncation.
