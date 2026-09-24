# Remaining #719 distill implementation — source inspection, not completion

Re-read authoritative #719 comment5745116008 in this turn. It requires all ten fixed verbs over the private socket, canonical learnings shape, distillation over closed items with downward source pointers, scheduled seat packages, bounded boot-read and offline provenance. Live charter still waits SOW01 SHIPPED/SOW02 underway. No change to that boundary.

Current gap: workledger/admission.go ledgerVerb admits distill, but AppendGuardedCommand and service handleWorkLedger do not implement it. No distill source was edited in this turn.

Existing canonical corpus learnings linter: internal/corpus/lint.go gradeLearnings lines435ff, genre=learnings, YAML body entries date/stream/kind/lesson/ground; kinds craft/gotcha/doctrine-candidate, sow_ref/sow-ref recognized. Lesson <=3 sentences is an existing hint, not authority. Source pointers must be exact Scope+digest, not just unverified ground prose.

Implementation must be a distinct learning record in the global event chain, not a fake SOW revision or message. Reuse appendSOW private intent/checkout lock/GitCAS/replay and full-history offline validation. Required touchpoints inspected:
- record.go Envelope.validateIdentity rejects SOWPrevious on message; learning must likewise forbid it.
- record_reader.go dispatch; git_store.go appendSOW kind allowlist, fresh-clone replay reference check, index already stores non-SOW events with rev0 under EVENT prefix.
- mixed_append.go buildAppendRecord and validatePreparedRecord currently special-case message. Learning requires strict canonical codec and references to actual closeout records with status CLOSEOUT, excluding HANDOVER and open SOW snapshots.
- reference_closure.go currently counts/walks message references only. Must extend full graph, including cross-lane complete histories, bounded256 frontier, time/sequence ordering, exact target kind/status; do not merely validate sources at append and leave offline/tampered-history holes. Preserve current graph bounds and source resolution.
- service/work_ledger.go fixed verb list + canonical peer/endpoint/binding/session/lane fences. Distill uses existing explicitly admitted distill permission; no arbitrary seat/principal attribution. Read disclosures for source traversal need deliberate treatment (existing message append does not itself log source reads, while explicit query reads do).
- cmd routing is generic ledger request; inspect exact router/CLI allowlists before assuming automatic support.
- existing actual socket test work_ledger_socket_test.go calls close around239 and has grant verb list later. Add distill after successful CLOSEOUT, exact replay, unauthorized lane and source refusal, chain/document/offline read.
- storeFixture/openFixture and existing subprocess helper support real Git/process/reopen/clone tests.

Need retain canonical source lineage and existing SOW body; prove learning does not advance SOW rev and next SOW still links its prior SOW separately from global event predecessor. Prove no source pointers lost across replay/reopen/clone, missing/open/HANDOVER/foreign or corrupt sources refuse, incomplete history outside page refuses, unknown fields/noncanonical shape refuse, concurrent writes ordered, lost response replay stable. Initial verb does not itself complete scheduled distillation/doctrine promotion/bounded boot-read; those remain explicit.

No implementation or test claim from this note. It records next bounded work while exact ccf1b786 qualification runs.
