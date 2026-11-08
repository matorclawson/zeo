# Anthropic v3 / source9979097: owner delta handoff

sow: ZEOCONNECT-INTEGRATIONS-SOW-1

Read p2 `msg-rasa-bench-rasa-bench-anthropic-four-amendments-139a9a7-source997-20261020`;
no reply. Read full delta and vector inventory at
`matorclawson/org-rasahq@139a9a77445b896f0755a9c6a684bd2a92c0fa01:projects/rasa-community-benchmarks/design/anthropic-pure-v3-20261020/`.
Verified delta.md 6299 B / SHA256
`f8dd25d451b09aa29c07be8020f57b06c04cf23d327db404bcae7535c3419331`;
vectors-v3.json 23961 B / SHA256
`d4c5ae61cbd8acaca1270c38bdbaa5187492036dc3d71a29ba9acf0817382f1b`.
SHA256SUMS matches. Seventeen response literal hashes/lengths match. Inventory:
one request, seventeen responses, six structural negatives. No adapter executed.

Read-only exact local source inspection confirmed clean
`9979097efa38adf4559fcee180ddeadfe3744293`, parentfb00ac9, contributor sow line.
Reviewed changed models/service, docs and test diff without edits or environment
changes. The old receiving gap is addressed in source: required usage_defect
None/absent/invalid/out_of_domain; invalid usage returns usage=None while result
construction retains completion/model and bounded native evidence. Structural
errors still raise. New tests assert retained completion/model and no invented
cost/mismatch; subset evidence tests preserve output10/reasoning4 and total9
with split4+5 or unknown split. Text ceiling raised to1MiB. Documentation keeps
reviewed actual output admission bound with the receiver, not a guessed constant.

Independently checked cited primary documentation:
[thinking usage](https://platform.claude.com/docs/en/build-with-claude/extended-thinking#budget-rules-and-tuning)
identifies thinking_tokens as a portion of billed output;
[cache duration](https://platform.claude.com/docs/en/build-with-claude/prompt-caching#mixing-different-ttls)
states aggregate cache creation equals the TTL breakdown sum. This supports
subset semantics only, not selected model/rates, version fidelity or admission.

Forward this ONE corrected immutable delta for receiver-owner review. Static
inspection identifies implementation of all four requested amendment areas;
it does not replace owner judgment, independent source review or full gate.
Contributor reports273tests/21subtests,91.46% package coverage, typing/architecture
checks and three assertion-killed mutants. Those are not independently rerun
by Integrations. Source remains local/unpushed and full make verify NOT_RUN.
No source adoption, route, credential, provider request or duplicate worker.

Receiver still owns held/confirmed decisions, actual worst-byte admission proof,
catalogue/rates and exact released Core version composition. Core owns library
start/source review; rasa-bench remains implementer. Preserve same gate intake
and actual original custody rather than relabel old-head results. Newsletter
fixturec916efe and producerSOW32e1d3634 remain separate unfinished checkpoints.

## Owner design acceptance, 04:54 UTC

Owner `ans_1145582847427fe4` read full v3 delta/vectors at139a9a77 and checked
their hashes against draft14 and its four amendments. **All four amendments
SATISFIED AS DESIGN.** It did not inspect source9979097 or run tests. This is
not source approval, callable adoption, route/consumption, Core placement/start
authority or a passing full gate.

Receiver obligations remain explicit: defect None does not mean complete usage.
The existing empty-usage golden has unknown components; missing output_tokens
must still produce incomplete usage/held in receiver accounting. Structural
parse failures after dispatch remain held/unknown. Retain the empty golden and
this receiver note when creating composition goldens. No adapter change is
requested by these notes.

Receiver owner retains the actual selected-model/output/metadata worst-byte
admission proof, catalogue/rates subset rules and normal exact released Core
pin route plus its own amended golden test. Core review, mandatory full gate
and Council independent review are outstanding. Notify contributor and existing
single Council item of design acceptance without relabelling source evidence
or reopening resolved amendments.
