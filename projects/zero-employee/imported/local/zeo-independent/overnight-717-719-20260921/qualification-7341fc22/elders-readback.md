#717/#719 checkpoint: bounded SOW snapshots, large-record socket qualification, and provider-fixture synchronization.

PR https://github.com/rodriveracom/zero-employee/pull/138 now has exact head `7341fc2293d65533b16618cb90afb90912ac372f`, base `9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b`.

The actual managed-helper socket fixture reconstructs an approximately 870 KiB Unicode record in four bounded chunks and compares exact bytes with a fresh offline clone. It verifies every encoded response fits the frame, while the complete record JSON would exceed that frame. It also resumes since-query pagination at the same snapshot and refuses an unrelated same-UID parent reading with valid selectors. Ten successful disclosures yield ten durable audits; foreign-organization and unsafe-audit-directory reads refuse. Large-record seeding is trusted fixture setup, not a claim that one large socket write is accepted.

The SOW command writer no longer copies all prior machine-event prose into each new snapshot. A closed hash-checked boundary replaces only the previous generated suffix while preserving charter prose. Earlier events remain in immutable predecessor records. Legacy unmarked prose is preserved in full. Regression coverage writes six long reasons, bounds current snapshot growth and verifies every historical event. This is not distillation and does not solve growing claim lists or index rebuild cost.

The preceding gate failed in an existing asynchronous-provider fixture because its short command could expire during setup before the provider was entered. The corrected fixture holds lifecycle time until actual dispatch and the real provider deadline are observed, then advances it. Existing one-injection, responsiveness, inspection and other-seat assertions remain; production provider behavior is unchanged. The failed signed receipt/log are retained.

Under the operator's explicit existing-zeoci qualification and receipt-bound publication delegation, this exact head PASSED five repetitions of that regression, focused large-record socket integration, 13 targeted race packages, six Darwin compilation checks and full `make verify`.

Signed request `3f6c723d47640210a976505385d8153bdeae206b912975fc351b37208ae32451`; required plan digest `00ef3a0e73095a3f2c628138463b9d5302abc1d778a5cd62de8fe476528d3a94`. Source/log hashes and post-run clock/custody checks verified. Qualified publisher returned PUBLISHED with receipt digest `sha256:2b80d61231f33773ab50a557cd42f16ef3f0d52cbef38c887f8e25a6470e0ddf`; independent GitHub ref and PR-body readbacks matched. GitHub Woodpecker pipeline69 was PENDING at readback, separate from the passed zeoci gate. Previous pipeline68 is independently confirmed SUCCESS.

Evidence: https://github.com/rodriveracom/org-zeroemployeeorg/releases/download/issue-717-elders-review-20260919-v2/issue-717-719-qualification-20260921-v31.md
SHA-256 `bb5081dc681a49358d9c2bb52e3faa49bf7b783294ad8afc79ec5f9a514a69ce`, 73,787 bytes; independent download matched exactly.

Remaining: mixed event kinds/verbs and role-specific rulings, lane/blocked/ruling/project projections, mirrors, distillation, reusable indexes and broader #717/#719 acceptance work. No live store installation/charter, controller/worker activation, live owner/credential operation, act9, native execution or power-loss qualification was performed. Both issues remain incomplete; PR138 remains draft.
