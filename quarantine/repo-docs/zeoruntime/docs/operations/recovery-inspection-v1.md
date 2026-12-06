# Offline recovery inspection

`zeo daemon inspect-recovery --runtime-root <existing canonical root> --org <organisation> --project <project> --operation <original operation>` produces a metadata observation before constructing launchd or a coordinator. Run it as the actual store owner. A missing root is a refusal; missing component stores are recorded without creating them.

The lifecycle projection uses the existing endpoint state, ownership-renewal, generation and run readers. It distinguishes the lifecycle generation from the Pomar association's message generation and provider incarnation. Recorded process identity and a free coordinator fence do not establish predecessor release. Pomar capability fencing requires the separate current owner observation.

Operator device revocation, expiry, revision, capabilities and requested scope are observations, not an enrolment grant. Existing operation state and input digest are shown; its result, error and body are omitted. Missing or reserved operations remain unresolved pending normal authenticated operation/history/message reconciliation. Neither journal absence nor provider unavailability proves nonacceptance.

Message-session inspection does not open `.secret`, issue tokens, settle a lease or renew its timestamps. It reports pending settlement separately from the recorded state. Expiry and revocation remain effective.

Reads reject aliases, hard-linked metadata, non-owner or non-private files/directories, duplicate JSON keys, oversized files and excessive traversal. Fixed store readers choose metadata paths; no credential reference or environment is read. The observer verifies sampled file/directory identities before returning. This is not an atomic snapshot, does not defeat an adversarial same-UID writer, and cannot authorise a later effect. The coordinator still uses its ordinary exclusive fence and provider-custody checks on actual startup.

For cold development startup, use the existing independent root and dedicated gateway identities with `daemon run --development-message-bootstrap`. Worker readiness and a controller credential are not prerequisites for hello or intake. Owner-configured provider routing, current enrolment and normal recipient admission remain separate from starting this cold coordinator. Do not reuse an expired grant or historical process release as current authority.

Native publication qualification retains the exact trusted `make verify-publish RELEASE_BASE=origin/main` command. Changed-package race tests run one package at a time to avoid competing native process/Git fixtures. The check set, package selection, race instrumentation and production deadlines are unchanged. A focused test pass does not replace the exact-head signed gate.
