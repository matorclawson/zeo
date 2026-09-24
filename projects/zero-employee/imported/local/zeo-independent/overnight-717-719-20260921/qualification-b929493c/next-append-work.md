# Next #719 work after record codec qualification

Implement actual durable, single-writer append and authenticated lane admission;
do not count a pure record codec as the work-ledger store. Preserve complete
#719/5745116008 scope and actual charter sequencing boundary.

The new codec is internal/workledger. Final layout is flat within the existing
projects/PROJECT/sow/STREAM directory, canonical SOW filenames whose slug includes
kind, sequence and digest. Do NOT reinstate per-record directories: they make
corpus.StreamIndex ambiguous. Record.Envelope.Sequence, not lexical filename
order, is authoritative; SOW n/kind appear before sequence in filenames. Existing
legacy files require explicit import/migration without duplicate n/rev claimants.

Trusted runtime must derive Scope/Seat/RecordedAt/Sequence/Previous/OperationID
under current organization binding/ownership admission. Caller seat strings,
caller paths and supplied record envelopes cannot grant authority. A stored lane
must bind exactly one work_repo and issue set. Use existing organization
binding/ownership fence ordering rather than a parallel auth model.

Journal intent before applying, bind complete payload hash and expected head,
serialize all writes to the runtime-owned org checkout across actual processes.
Publish one complete record without replacement; then derive indexes/receipts.
Lost replies must reconcile the same operation by retained bytes, never create a
second sequence. Operation ID uniqueness applies to all history, not merely the
adjacent-record check in VerifySuccessor. Keep files/git as source of truth; a
cache/index must be rebuildable. A failed or missing index cannot delete or
rewrite accepted records. Actual two-seat independent-process test must produce
two ordered records and no git conflicts, plus interrupted-commit/reply recovery.

Reuse existing temp+sync+link primitive where suitable. terminalactivation.
WritePrivateArtifact is immutable/replay-safe but requires private parent and
0600 records; org clone readers must support Git's 0644 mode without silently
changing control-plane custody. corpusmutation.exclusiveWrite exposes partially
written O_EXCL targets and is NOT an atomic publication primitive. authoring's
writeAtomic is unexported; avoid weakening its constraints merely to reuse it.

Live publishing must handle git index/commit ambiguity with exact record blob
readback and fixed admitted checkout/identity; disable hooks and hostile ambient
git config. No GitHub provider credential belongs in a ledger record. Outbound
mirror is separate from local commit, with immutable hash marker and independent
readback; incomplete mirror never makes local history unavailable.

Bound queries with cursors/pages while raw history can grow indefinitely. The
previous contextledger per-session cap is not the work-ledger growth design.
Ruling/message/learning/mirror records need their existing genre schema validators
and lineage, not pretend SOW documents. Fixed socket verbs and logged cross-lane
reads, offline clone flow, projection and distillation remain requirements.

Further inspection: corpus/views.go latest() already ranks numeric rev, but
corpus/relations.go GradeCorpus's SOW-resolution index chooses only updated date
(line ~99); same-day revisions can select an earlier document for ruling checks.
Before integrating ruling relationships, add a real same-day revision/resolution
fixture and use existing latest/rev ranking or explicit verified ledger tip. Do
not claim per-file or current two-record corpus tests cover that relationship.
