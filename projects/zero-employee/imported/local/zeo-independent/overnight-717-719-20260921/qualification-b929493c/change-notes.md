The new workledger codec wraps existing SOW frontmatter-plus-body documents with
a closed runtime attribution envelope. It reuses corpus.ParseFrontmatter,
RenderFrontmatter and authoring.ValidateSOW/SchemaRev17, preserving the existing
SOW status and claim-check validator. Complete record documents retain canonical
SOW basenames in the single project/stream directory; the filename slug contains
kind, sequence and full content hash. Frontmatter rev remains the SOW revision.

The envelope binds organization, project, stream, SOW number, work/record
repositories, sorted issue scope, kind, sequence, predecessor hash, operation ID,
seat, recorded time and canonical source-document digest. Complete bytes supply
the record's content hash; no recursive self-hash is embedded. First SOW record
is a revision-1 DRAFT/DESIGN charter with no predecessor. Subsequent SOW snapshots
explicitly supersede the predecessor hash. Supported snapshot kinds are charter,
transition, claim, bind, finding and closeout. Ruling, message, learning and mirror
event codecs remain to be implemented using their corresponding record genres.

Build/read refuse invalid paths or scope, caller-supplied envelopes, unknown
metadata fields, ambiguous Unicode/case aliases (including nested fields), invalid
schema/claim checks, noncanonical bytes, changed source links and hash/path
mismatch. Embedding never rounds uint64 sequences through float64. Successor
validation re-parses both full documents, checking exact prior hash, sequence,
increasing SOW revision, distinct operation and nondecreasing recorded time.
Public Record fields cannot substitute metadata independently of stored bytes.

Tests cover sow-lint compatibility, offline readback under a different clone
root without writes/provider access, caller-data ownership, scope/schema/claim
refusal, tampering and rehashed malformed records, predecessor/revision checks,
uint64 maximum sequence, case aliases and full corpus stream/revision identity.
The corpus regression demonstrates that per-record directories would produce an
ambiguous stream, verifies the corrected single-directory chain passes the whole
corpus grader, and verifies duplicate SOW revision claims still produce n-collision.

The earlier 47f8db6a gate passed but did not contain that corpus regression. It was
retained, not published; read-only inspection of StreamIndex exposed the layout
gap. b929493c corrects it and requires its own full qualification receipt.

This is record encoding/verification, not durable append, authenticated seat
admission, socket verbs, live ledger activation, or evidence that a claimed check
actually succeeded. Attribution and lane scope are trusted-runtime inputs, not
self-authenticating proof. Append must derive them under current admission and
serialize lineage and operation replay. Rulings, mirrors, queries, CLI/native
projection and distillation remain under the full #719 program. No live org-repo
charter was opened; that remains sequenced after SOW01 SHIPPED and SOW02 underway.
Native runtime and power-loss behavior are not established by these tests.
