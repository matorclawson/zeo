Read-only review found a corpus-level layout issue while the frozen gate ran.
recordPath currently creates one sequence/kind/hash directory per SOW snapshot.
corpus.StreamIndex (relations.go) groups by each document's immediate directory,
so two snapshots under separate record directories make the same stream ambiguous.
Single-file authoring.ValidateSOW does not cover that invariant. Do not publish
47f8db6a solely on the current full gate if it passes: fix layout and qualify a
fresh head with an explicit GradeCorpus/StreamIndex two-revision test.

Use the established single stream directory projects/PROJECT/sow/STREAM, with
canonical SOW basename including kind, sequence and hash as its valid slug.
CanonicalSOWFilename preserves an already canonical lowercase component slug,
so identities fit without a forbidden RevN suffix. All records remain distinct,
append-only and content addressed; corpus stream/stem resolution stays unambiguous.
Require both revisions accepted by GradeCorpus, one StreamIndex candidate, and
exactly distinct basenames while preserving existing n/rev semantics. Import or
migration of preexisting legacy SOW files is separate and must not create a second
claimant of the same n/rev. No live org checkout has been modified.
