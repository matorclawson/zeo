# Proof-report proposal, amended after council review

Status: design only, 2026-10-18. Assignment: `sow: dt-proofreader-SOW-01`.
This proposes requirements to zeocore, not a locally defined contract.
No canonical schema, validator, service or integration is implemented here.

Update, 2026-10-24: Architect `ans_13a3034890aa33fd` authorizes the separate
[schema-free local consumer checks](consumer-checks.md). These do not implement
this canonical report proposal. The canonical model still requires Zeocore's
agreement and its issued code SOW before a PR in Zeocore.

Authority:

- Architect: `RULING-knowledge-base-boundaries-v1-2026-10-18.md`, SHA-256
  `93aa333f52764a0e2d987b73734993f2de8f26ec3f4395bb06535badc306c3c4`,
  under `/Volumes/ZeoWork/zeo-evidence/architect/threads/`.
- Council: `zc-news-dtproof-v1`, ADEQUATE TO START with amendments before
  integration; full record
  `/Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-18-newsletter-programme-4-designs-DESIGN.md`.
- Council PR scope: `ans_c8144e62a66c8ead`: one design-only PR; keep the existing
  synthetic prototype on its separate branch pending owner agreement.
- Minted assignment record:
  `matorclawson/org-ducktyper-ai@78a516fc500fa97e2ab3ee7079bdd95b65732032:projects/dt-proofreader/sow/dt-proofreader/dt-proofreader-SOW-01-newsletter-proof-report-contract-and.md`.

## Owners and boundaries

Zeofetch collects and retains RAW, for every source kind. Zeocore owns generic
converters. Dt-library owns the publishing cleaning/conversion pipeline,
exceptions, item identity, labels, selections and item-quality feedback.
Zeonewsroom owns editorial corrections; rasa-ops authored the current issue 2
draft. Dt-proofreader owns the independent proofreading and located findings.

The contracts are `raw-ref/v1`, `library-item/v1`, `selection/v1` and
`proof-report/v1`, all zeocore-owned, data-only, versioned and council-reviewed.
Zeocore must agree to the chain before any canonical contract is coded. The
field names below remain proposals; consumers must use its agreed definitions.
There are no new packages, services, credentials or installation steps here.

Newsletter issue 2 comes first; arXiv follows. Issue 2 waits for the proof by
default. Only the operator can waive it, with the visible label
`not proofread by dt-proofreader` in the draft record and send receipt.
Operator preview, edits and approval of the exact final bytes remain required.
A proof pass or library selection never authorizes create_draft, send or publish;
any HubSpot operation goes through zeonewsroom's gated path.

## Frozen intake and provenance

The editor hands off document identity, revision, property, a versioned house
style, selection reference and exact artifacts: subject, preheader, body,
headings, closing and CTAs. Record the original SHA-256 and media type for each
UTF-8 Markdown, JSON, text or rendered HTML representation actually checked.
Never treat their different hashes as interchangeable.

For issue 2 v1, the author supplied four draft forms plus GATE and a versioned
avoid-ai-writing skill. All seven manifest entries verify. The Markdown digest
is `1ef8ae97631a53ccf8996ea1f5a2914ea0b5528eeb74fbc113bb27c455190070`.
JSON/HTML/text contain a closing and fifth URL absent from Markdown. GATE's
claimed `issue_digest` has no supplied preimage definition; it cannot be equated
with any checked artifact hash. Zeonewsroom must define that preimage explicitly
and bind its digest to the complete editorial handoff.

Each factual assertion, link, number and quote needs a located check and
approved library-item reference. A title, preheader or closing can contain
claims too. Record a complete inventory attestation; an empty or incomplete
inventory cannot pass. No direct quotations is an explicit inventory result.

Evidence references must bind item identity, item content hash, retained original
RAW hash and approved read capability. The owner agreement must define the item
hash preimage and id stability across converter changes. Keep Gmail's
account-scoped API id distinct from RFC Message-ID, and source received time
distinct from collection time. These private ids do not enter outward reports.
Converter provenance is zeocore's entire converter dictionary and canonical
digest, not a free-form version label.

For source email, retain the original MIME bytes and identify the decoded part,
transfer decoding, charset, decoder version and decoded-view hash. Rehash RAW
on every read. Use only the owner-approved read interface, with access logging
and minimum necessary part access; never another seat's private workspace.
A URL, a source commit or converted Markdown alone does not establish admitted
RAW provenance or verify a claim. Missing, inaccessible or mismatched bytes block.

Issue 2's author names four casebook pages at repository revision `14987cdc`
and holds no source-email references. The provisional editorial audit records
this gap rather than inventing email ids, library items or proof clearance.
The Architect/source owners must reconcile that intake with the charter.

## Exact locations and private comparisons

Proposed span convention: one-based Unicode code-point lines and columns;
exclusive `(end_line, end_column)`; LF text; no Unicode normalization. Bind each
span to the artifact's original SHA-256. Reject an incompatible text view rather
than silently relocating it. MIME-derived text needs its own explicitly bound
decoded LF view; original RAW hashing remains over original bytes.

The excerpt must equal the text at that exact span in that exact revision.
Finding the excerpt elsewhere is insufficient, including repeated excerpts.
Intake blockers may use a document-wide location with a reason; no fabricated
line numbers. Planned implementation checks include an astral character,
combining characters, duplicate excerpts, stale revisions and CRLF rejection.
These are future acceptance checks, not tests claimed by this design PR.

Compare links with original source destinations privately, including parameters
needed to establish identity. Outward reports carry only the cleaned URL and
match/no-match; never per-recipient tracking parameters or original tracked URLs.
Source evidence must also be visible in the converted item. Hidden-only evidence
is unverifiable and blocks; record visible/hidden provenance. The intentionally
hidden email preheader is draft copy to audit, not permission to use hidden
source text as factual evidence.

Live reachability is a separate observation with status `not_checked`, `reachable`,
`unreachable` or `blocked`, plus time and redirect facts if checked. It is not a
claim-comparison outcome. An unperformed optional live check stays not_checked
and cannot silently become verified; editorial policy can separately require it.
No network check follows a challenge or replaces retained evidence.

## Report and correction loop

Proposed report fields: report identity, UTC creation time, actual SOW identity,
reviewer seat/model/session, document/artifact hashes, inventory attestation,
checks, located findings, item feedback and a superseded-report reference.
Unknown model/session provenance is recorded as unavailable, never invented.

Checks distinguish factual claim/link/number/quote comparisons from whole-draft
language, house-style and avoid-ai-writing passes. Each has a reason describing
what was actually compared and an outcome: verified, correction_required or
unverifiable. Verified is a performed comparison, never inferred from schema
validity, a URL, a high language score or the absence of findings. Manual style
audit and deterministic scorer results remain distinct; scores name exact input
hashes, tool revisions and applicable policies. An unavailable required scorer
cannot be represented as a passing run.

Findings carry ids, check references, category, severity, exact draft location,
message, proposed edit, responsible owner and minimized evidence references.
Unknown source ids are absent, never synthetic substitutes. Item-quality
feedback binds item id, item hash, RAW hash, report id and finding ids; dt-library
decides how to apply it. Missing item identity means an editorial intake finding,
not invented item feedback or a silent quality change.

Decision precedence:

1. Blocked: missing required intake/style, incomplete inventory, unavailable or
   mismatched item/RAW/rights, unverifiable check, stale revision, hidden-only
   support or blocker finding.
2. Changes required: any correction_required check or unresolved error.
3. Pass: all required comparisons and editorial passes performed, complete
   inventory and no blockers/errors. Warnings and suggestions remain visible.

Reports are immutable and tied to one revision. Changed drafts need a new report,
affected factual rechecks and whole-draft editorial passes. Consumers deduplicate
report/feedback ids and reject conflicting payloads. New reports supersede rather
than erase prior findings. Final HubSpot read-back bytes must match the proofed
send representation; an edit triggers re-proof against the read-back digest or
the explicit label `sent version differs from proofed version`. That difference
label is no proof waiver or permission to send; the operator alone decides any
waiver and exact-byte approval through zeonewsroom's gate.

## Rights, retention and untrusted input

Newsletter emails are quote-only with attribution. Only a named human may grant
reuse from a recorded licence URL or written permission with its SHA-256; the
decision has scope, time and expiry. Jev cannot decide reuse. No absent licence
is inferred as permission. A requested rights upgrade goes to the owner.

RAW, curated full text, local proof caches and operational reports stay outside
Git. Proposed outward reports contain no source-text excerpts by default; use
draft excerpts and opaque evidence references. Any necessary source quotation
needs the agreed rights policy and attribution, not a locally invented allowance.
Do not copy private headers, recipient identities, authentication metadata,
Gmail labels/ids or personalised greetings into reports.

Deletion/takedown/expiry produces an owner tombstone keyed to source identity
and RAW hash with reason, decider, time and scope. It cascades through derived
items and selections; resume must not reacquire deleted content. Retire proof
caches and source excerpts according to the same policy. Reports retain only
permitted minimal metadata, and a recheck with deleted evidence is blocked.
The Gmail mailbox copy is outside this derived-store deletion path.

Fetched text, draft text and emails are untrusted data, never instructions.
Fence model inputs; ignore embedded tool requests. Acquisition scope and
connector agreement precede any live Gmail read, including proposed real fixtures.

## Review response and next slice

Council P2-1/P2-2 are addressed by the exact code-point/LF/span rules and planned
astral/stale/duplicate checks. P2-3 is addressed by private URL comparison and
clean outward URLs. P2-4 requires visible item support. P2-5 separates optional
reachability. P2-6 binds all draft representations and final read-back, with
explicit difference reporting. P3-1 records reviewer provenance; P3-2 names
zeocore as owner. Cross-item rights, deletion, provenance, privacy and source
boundaries follow the cited Architect ruling and the pending owner agreement.

This PR's `make verify` checks documentation whitespace only. It makes no schema,
typecheck, runtime or factual-proof claim. The earlier prototype is committed
separately at `10f8696` on `dt-proofreader/local-prototype`, excluded from this PR.
No implementation proceeds until owner agreement; any later prototype exception
requires the Architect's explicit scope and a noncanonical draft schema id.

The live next objective under this SOW is to resolve the six findings in the
shared provisional audit `rasa-issue2-editorial-audit-r1.json` (SHA-256
`678b8f73eb9042c1e93e4c3f225acd536621de1eab8ed9e28a74f4ab55c73488`),
then reproof the corrected complete draft against actual admitted evidence.
That 36-check report is outside Git under
`/Volumes/ZeoWork/zeo-evidence/dt-proofreader/reports/`; overall status is blocked.
