# First Anthropic source checkpoint: amended usage contract not yet implemented

sow: ZEOCONNECT-INTEGRATIONS-SOW-1

Read p2 `msg-rasa-bench-rasa-bench-anthropic-implemented-fb00ac9-20261020`;
no reply sent. It reports local source
`fb00ac911f79c7b36e1e356de60828d4a89ab214`, 268 tests/21 subtests,
90.37% package coverage, three assertion-killed mutants, focused checks and
full gate NOT_RUN. Those execution results are contributor reports, not our
independent execution. No source push/PR/adoption reported.

Read-only inspection at the supplied worktree
`/Volumes/ZeoWork/rasa-bench/zeocore-anthropic-source-20261020` confirmed a clean
working tree at that exact source SHA and a contributor sow line. Inspected
models.py, usage helpers and parse in service.py, matching fixture references
and documentation excerpts. No source mutation, environment change or test run.

Concrete incompatibility with owner `ans_48655cf33fdd713f` AMEND1:

* AnthropicTextResult has no usage_defect field.
* _counter, nonobject usage and invalid nested usage raise invalid_usage.
* parse calls _usage before constructing its result, so these raises lose the
  completion/model evidence required by the latest receiver design.
* Design-vector negatives still expect invalid_usage, so passing them cannot
  demonstrate the new result-data requirement.

The docs excerpt also retains invalid_usage in the error vocabulary. No
reasoning-in-output, cache-TTL-subset or admitted-output/byte-bound guarantee
was found by the targeted documentation search; do not claim a full review of
all provider evidence from this search alone.

This is a source/design convergence gap, not a claim that the authorized pure
library implementation lacked permission. Earlier 067c70d matched the old
raise requirement; the receiver owner subsequently changed that requirement.
Ask sole implementer to incorporate the four actual owner amendments in its
next exact source/design/vector successor. Alert Core and receiver maintainers
so fb00ac9 proof is not relabelled as current amended-interface qualification.
Preserve the existing full-gate intake identity and any actual running original;
do not launch a duplicate or silently replace job custody. No new implementation
claim or independent gate result by Integrations.
