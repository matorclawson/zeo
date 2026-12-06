Created: 2026-10-13. Status: source successor; program zeo-rt#358, phase zeo-rt#380.
Supersedes the compatibility note v1; its earlier bytes remain in the tree.

# Compatible authoring before the Rev18 header repair

New SOWs use the actual discovered supported canonical Rev17 or Rev18 and
report the revision written. A Rev18 record under canonical Rev17 is ahead
and refused. Historical Rev17 under Rev18 remains readable with its stale
warning. Missing or unsupported doctrine refuses authoring and doctor.

Sequence fields accept strict JSON arrays, with original bytes preserved on
refusal. next_three_acts contains strings. Extension sequences retain their
list shape. resolved_by remains a scalar comma-separated ruling citation;
binds retains its scalar citation form and explicitly requested list form.

This increment cannot infer whether a Rev17 document under Rev18 is newly
added or historical. Equality for added files at the approved base and the
added-era downgrade protection are deferred to the step2/6 source gates.
Before the canonical Rev18 header is flipped, those gates must be qualified
and installed alongside every compatible binary, CLI, hook and CI pin. Until
then the header repair is HELD. A stale warning is not the added-file gate.
No backfill or rejection of immutable historical Rev17 is implied.

The canonical header, installed pins and hooks stay unchanged in this PR.
Rev19 fields and Rev20 hard reference gates remain later ordered phases.
A source merge alone does not install a pin or satisfy the header-flip gate.
Tests cover both revisions, scalar ruling-closure grading and doctor, binds
forms, extension sequences, malformed/trailing arrays and missing doctrine.
