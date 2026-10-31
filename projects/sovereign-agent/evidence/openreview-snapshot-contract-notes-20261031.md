# Public snapshot contract: verified field pitfalls

sow: sovereign-agent-SOW-01 rev12

Read-only interface investigation, 31 October 2026. Only official documentation was inspected; no paper, submission, PDF, credential or private review was acquired. This proposes adapter requirements, not an implemented ingestion route.

OpenReview distinguishes acceptance (`pdate`) from first public visibility (`odate`). Its API2 field reference also distinguishes venue-settable dates from immutable creation/modification timestamps (`tcdate`, `tmdate`). `content` values have field-level access controls; a public Note does not imply that every field is public. [Official API2 fields](https://docs.openreview.net/reference/api-v2/entities/note/fields), [official public-date explanation](https://docs.openreview.net/getting-started/frequently-asked-questions/how-do-i-locate-the-date-a-submission-is-made-public).

Consequences proposed for the existing acquisition owner's manifest:

- Do not select newly public submissions by acceptance date or copy acceptance/review fields into scoring input. Preserve discovery observations separately.
- Record observed access, API generation, note ID, exact source revision metadata and retrieval time. Require actual permitted attachment/extraction digests and stable span locators; IDs and timestamps alone do not identify assessed bytes.
- Check actual field visibility before projecting an allowlisted input. Keep missing or inaccessible material explicit. No author lookup or identity inference for anonymous work.
- A changed byte/rubric/input digest creates a new assessment identity and invalidates old review eligibility. This is a proposed receiving invariant, not an API guarantee.

Implementation owner, existing manifest path, rights/extraction provenance and concrete missing adapter remain unknown pending Zeofetch/Library receiving. No SDK, fetcher, watermark migration or native job is introduced by this note. Scientific entailment and novelty still require substantive assessment and review; protocol checks cannot prove them.
