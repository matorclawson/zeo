# Future proposal: pinned PostgreSQL client inside Pomar

Created:2026-10-15. Status: PROPOSAL, NOT IMPLEMENTED or ADMITTED.
Requested by: Architect ans_def1ae3aacd59529, following the19:43 zeoconnect
backup capability question. Tonight's backup uses an existing native
matormini pg_dump according to Architect; this is not tonight's work and does
not request another backup, credential, host install or runtime action.

The product gap is a documented Pomar environment/profile that supplies a
PostgreSQL client matching the server's major version, without Docker or
Homebrew outside Pomar. Current catalogue/source gives no qualified client
profile or exact ready verb/path; that is absence of verified supported
capability, not a claim that no client exists elsewhere on either host.

Pomar owns the future client image/profile, pinned linux/arm64 executable and
libraries, CLI documentation and local synthetic qualification. Database owners
provide the non-secret server-major requirement, the intended backup scope and
their independently controlled connection/credential/output custody. Runtime
owns host placement/resource admission; a host name is not remote access.
Architect reviews any new dependency/pin and source/release sequence. Existing
host/admin/build/seat account separation remains; no legacy production class or
ordinary build credential becomes database authority.

The future profile must bind an explicit supported major to immutable package/
image bytes, retain local pg_dump --version and path readbacks, and supply its
runtime libraries inside the guest. Acquisition/build must use Pomar's existing
pinned image/package workflow rather than require host package managers. The
exact client path and supported product verb are outputs of qualification,
not placeholders presented as today's commands.

Acceptance starts with synthetic guest-owned data: dump using the client under
its declared resource/egress profile, retain stderr and original artifact hashes,
and restore into a separate disposable database to verify expected schema/data.
Client availability alone is not a complete production backup or restoration
receipt. Production connection/secret delivery and private output retention need
the actual owners' existing authority and a concrete adopted route; this note
creates neither. No secret belongs in argv, public source, ordinary job inputs
or shared logs. This proposal does not claim Supabase Storage/object coverage,
cluster roles or point-in-time recovery from a single database export.

Next step, after the current seat-health/source work: choose the required major
with the database owner, inspect the existing pinned-package/image mechanism,
and prepare one source/profile proposal with exact dependency pins and synthetic
qualification. Do not implement, provision or run it from this filing.

Primary client semantics: https://www.postgresql.org/docs/current/app-pgdump.html
