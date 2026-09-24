# Qualification readiness: 9fbc4694

State: PREPARED, NOT RUN. No receipt, qualification claim or publication exists for this head.

Candidate: 9fbc4694014407d11b4ce87b9e9cc52ee6e8a404 on codex/review-execution-20260922.
Published predecessor: 71ee022f571069bfb5dd20339ffdb3652b06dba2.
Gate plan: ci-review-9fbc4694-v1. File SHA-256: 71cc2c07ceba082c79076099e57b049f1d3396425a6c682d5fa8f4f9db5ec4d4 (file hash, not CLI-installed plan digest).
Source delta SHA-256: ebe9c547993186cb03a803a83a27a2b894ac371d0cbb521540bcf0e06525b5a2.

The plan preserves every command from the qualified predecessor and adds focused scheduling-lane, observation, queue and mid-admission lease-expiry tests before the existing full race suite, Darwin compilation and make verify. Darwin compilation is not native execution qualification. Tests have not run. Formatting and git diff --check passed.

Host capacity currently fails the established 3145728 KiB minimum; see host-capacity.txt. Do not register, prepare or launch until fresh host and guest capacity plus clock/capability checks pass. The primary qualification checkout is intentionally still at 71ee022f. Fast-forward it to this exact candidate only after capacity passes and its clean state is verified. Recheck pinned colima/worker/image and qualified CLI before use. Follow the previous full qualification, terminal archive, retirement and receipt-bound publication sequence. Do not publish this source based on the predecessor's receipt.

Prepared source covers: binding-expiry revalidation before claim source/attempt writes and successful replay; scheduling identity separating independent policies/reviewers; durable ordered pre-fetch reservations; completion only against the latest reservation; source-bound initial queue admissions that preserve ACTIVE/UNKNOWN execution evidence. Queue replay refuses missing/corrupt/noncanonical/aliased/public/multiply-linked retained evidence without repair.

Limitations: no production observer or queue promotion/coalescing/project budget integration yet. Initial queue admission supports generation one only; later observations have distinct admission IDs but retain the same exact attempt ID for exclusive execution deduplication. The source evidence digest is a trusted caller's reference, not independently verified forge evidence. Existing direct BeginReviewAttempt is not a queue-aware dispatch path. These primitives do not complete A6 or the broader #717/#719 scope.

Capacity investigation was read-only: canonical local-ci requests retain source bundles and evidence, including large bundles belonging to other work. The 1.47 GiB uv cache is unrelated tooling. Neither was modified. No venue was provisioned, borrowed, started or resized, and no candidate code ran on the host.
