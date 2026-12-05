sow: zeoapp-SOW-34 rev15 / Runtime715.

A registered run reporter can submit an existing redacted result once, retaining immutable run/request/config digests before sending. Explicit retries require identical bytes and credential identity; uncertain responses remain UNKNOWN. The client executes no task and stays separate from the public discovery CLI.

Exact head: 9b12cb65bb24449c64f01496f533d28e11cadc42
Base: 10efd7cb7c6e8403e66d164fe243a03dc8e39e7d

Implements the agreed one-shot client boundary in RUN-REPORTER-CLIENT-DESIGN-R1-20261110 and Runtime ans_a73438331bf94ec0. Private owner custody, bounded strict schema reads, direct HTTPS with no redirect/proxy/automatic retry, immutable intent/receipts and synthetic negative fixtures. No new dependencies or server interface change.

Validation: make ci-static PASS (source-only). Candidate TypeScript/typecheck/fixture and whole gate NOT_RUN pending admitted ENG boundary; synthetic transport fixtures do not prove TLS or live registered ingestion. Dedicated reporter registration/expiry/rotation, actual private custody, server projection and attended consumer acceptance remain unproven. Draft for scoped source review, not merge/deploy.
