Index changes add parent transaction ID and ordinal columns while preserving unique
per-record operation IDs. Root ruling discovery recognizes runtime envelopes and
reserved runtime filenames, validates them, skips valid other-lane records, and
leaves legacy unattributed documents outside runtime history. SOW lineage uses rev>0
with explicit kind recognition, not every non-message record.

Before any callback: membership SQL requires adjacent opposite ordinals with the
same parent, exactly two records per parent, and no ordinary operation reusing that
parent. Pair validation re-reads both bounded records, enforces exact transaction
links, resolves the request in the same index before the answer, selects the prior
SOW, recomputes the exact closure using its retained question and compares the full
record. Both content-addressed paths must have the same last introducing Git commit.
No streaming partial records leave the callback before this validation completes.
The private commit primitive also refuses an incomplete first/last transaction part.

Tests use trusted storage fixtures and deliberate imported malformed histories.
They do not establish canonical Architect execution, v2 durable intent/receipt replay,
actual process death, power-loss recovery, number allocation, or provider delivery.
Those remain required; the public ledger.rule writer is not enabled.
