# Pure continuation recovery codec source

sow: zeoapp-SOW-33

Schema: Council SCHEMA AGREE at 0b411270, ans_9876585a24c8475a. This is not
PR approval or implementation acceptance. Optional implementation clarifications
are respected where this pure layer can establish them.

OperatorNewsletterRecoveryCodec handles DATA only: exact ASCII envelope encoding,
strict closed decoding and byte equality, explicit-null observation, separate
component encoded/decoded and aggregate caps, canonical embedded v1 archives,
bound parent evidence and next-ID absence throughout the accepted index. It checks
rendered parent_version iff preceding row exists, but owner compatibility remains
unverified as Council stated. It does not claim to recompute a rendered digest
from Markdown; existing response validation checks owner rendering consistency.
Observations may retain bounded malformed response/index bytes without turning
them into a parent. Errors expose only fixed typed codes, not parser messages.

The new venue-pinned newsletter-recovery-codec-test target is strictly additive
to verify. Test SOURCE covers component round trips, explicit-null/missing-null,
fixed codes (structural only), name binding, malformed response retention,
unchanged parent, parent-version mismatch, reused historical ID, wrong response,
aggregate/component encoded-versus-decoded caps and nested noncanonical archive.
No tests or mutation controls have been executed. No compile success is claimed.
Local ci-static/diffcheck check source hygiene only.

NOT IMPLEMENTED: filesystem storage/root/catalogue/retention/reservation/deletion,
real F4 diagnostics capture, UI/history wiring, fresh owner exchange or retry.
No filesystem mutation is reachable from the codec; computed basename validation
does not prove an on-disk name or APFS identity. The required owner exchange is
still UNAVAILABLE, so the later retry surface must hold. Native admission refusal
remains. The pending original a7 is frozen, not replaced by this source.

Next source slice after review: extend MarkdownBatchFiles narrowly with dedicated
LocalFolder/root, capped readdir and durable private publication/reservation;
review that separately before declaring persistence usable. No install, GUI,
provider action or authority grant is included.

Council codec AMEND follow-up (ans_647dac8b64639235): test source now includes
isolated next-parent and both issue-binding contexts; distinct row versions2/3
with a positive preceding-version2 rendering and wrong earlier/tail refusals;
closed duplicate/escaped/extra/case-variant keys; exact canonical key/slash bytes;
base64 padding, pad bits, whitespace and URL alphabet; encoded-length and decoded
component bounds; observation aggregate bound; BOM/UTF8, null/non-string fields,
schema lexical/type/version, selected issue mismatch/grammar and embedded archive
canonicality. Prepared/Observation have private initializers with file-scoped
validated factories; prepare/observe wrap all non-Hold errors in fixed malformed.
These are source controls, NOT executed tests or mutation kills. Base64 grammar
may be rejected by Foundation before a later canonical guard; encoded and decoded
length checks can overlap. No sole-refuser or killed-mutant result is claimed for
those redundant controls. The structural fixed-code assertion remains labelled
structural, not real F4 capture.

The separate read-only catalogue at19c2998 needs its own review; codec review does
not approve filesystem behavior. Root ancestry, snapshot-versus-reservation and
incomplete-directory-byte limits remain explicitly documented there.

Council AGREE at643a9374 (ans_2f9b7f6967ed3221) is source agreement only.
P3 fixture follow-up uses an actual valid padded batch archive, alters only its
unused padding bits, and inserts whitespace, asserting specific typed refusals.
The encoded-length discriminant uses5,592,412 non-alphabet `!` characters,
not `A`: removing the predecoder bound changes bound to malformed rather than
hitting the decoded-size bound. Council corrected its earlier discriminant claim.
Both controls remain test SOURCE; no executed mutation result is inferred.

A v1 outer archive contains JSON keys/numeric schema and base64 DATA strings,
not raw body. Its restricted byte alphabet cannot generate `+` or `/` in the
next base64 layer. URL-alphabet substitution therefore uses a VALID observation
with raw binary response bytes251/255 (`+/8=`), changed to `-_8=`, rather than
claiming an unchanged archive exercises that branch. Observation schema wrong
version/type/null controls are added. Native Foundation decoding, specific error
codes and compilation still need exact-head execution; none is claimed here.
Catalogue source review remains separate from this codec agreement.
