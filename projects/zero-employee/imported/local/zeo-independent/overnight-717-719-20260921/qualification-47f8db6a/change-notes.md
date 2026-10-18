The new workledger record codec wraps existing SOW frontmatter-plus-body documents
with a closed runtime attribution envelope. It reuses corpus.ParseFrontmatter,
RenderFrontmatter and authoring.ValidateSOW/SchemaRev17; no alternative SOW status
or evidence-check validator is introduced. Existing sow-lint accepts the complete
result. Canonical SOW basenames are preserved under sequence/kind/hash record
directories inside the same project/stream ancestry.

The envelope binds organization, project, stream, SOW number, work/record
repositories, sorted issue scope, kind, sequence, predecessor hash, operation ID,
seat, recorded time and canonical source-document digest. Complete document bytes
supply the record's content hash; no recursive self-hash is embedded. First SOW
record is a revision-1 DRAFT/DESIGN charter with no predecessor. Subsequent SOW
snapshots explicitly supersede the predecessor hash. Supported SOW snapshot kinds
are charter, transition, claim, bind, finding and closeout; ruling/message/learning
record kinds and their existing genre validators are not implemented by this
codec yet.

Build/read refuse invalid paths or scope, caller-supplied envelopes, unknown
metadata fields, case-aliased authority fields, invalid schema/claim checks,
noncanonical bytes, changed source links and hash/path mismatch. Envelope integer
embedding does not round uint64 sequences through float64. Successor validation
re-parses both full documents rather than trusting mutable public Record fields;
it checks exact prior hash, sequence, increasing SOW revision, distinct operation
and nondecreasing recorded time. A changed filename hash cannot bless malformed
structure or source links.

Tests cover existing sow-lint compatibility, offline readback with a different
clone root and no writes/provider access, copied caller data, scope/schema/claim
refusal, tampering and rehashed invalid records, valid/invalid predecessor and
revision combinations, uint64 maximum sequence, and case aliases.

This is record encoding/verification, not durable append, authenticated seat
admission, socket verbs, live ledger activation or evidence that a claimed check
actually succeeded. Attribution and lane scope are trusted-runtime inputs, not
self-authenticating proof. Actual append must derive them under current admission
and serialize lineage/operation replay before writing. Rulings, mirrors, queries,
CLI/native projection and distillation remain work under the full #719 program.
No live org-repository charter was opened; that remains sequenced after SOW01
SHIPPED and SOW02 underway. Native runtime/power-loss behavior is not established
by Go tests or Darwin cross-compilation.
