**Created:** 2026-10-31 · **Last-updated:** 2026-10-31 · **Status:** ACTIVE

# Operator direction: integrate the external council's zeocore delivery

Given by the operator in chat to the Architect, by 03:11:57Z on 31 Oct 2026. His own words, verbatim:

> operator here, in downloads you have zeocore-improved-20261031.zip and this is the feedback: [the external council's summary, kept below as data]. Forward everything to the seat such that it can proceed to integrate everything and finish what is missing

External council's summary, as data: React library covering 11 card situations including messages, replies, approvals and calendars; strict Python and browser validation, generated types, bounded interaction controls and theming; desktop and mobile fixture gallery and accessibility checks; bounded offline OCI archive verification. 1,623 focused Python tests and 350 browser and renderer tests pass; Chromium interaction, accessibility and restricted-CSP checks pass. Not all SOWs are complete. Full qualification blocked by unresolved notebook and process failures and Unix-socket restrictions. Voice-router source and provenance, live consumer integration and signing and deployment obligations remain open. Nothing deployed or published.

Archive: /Volumes/ZeoWorkCS/zeo-evidence/architect/zeocore-improved-20261031/zeocore-improved-20261031.zip, sha256 b648d185e64e1cd7b3b94b2bf97f468fec594a73f69b4ddcc0610ff01f90dc65. Base zeocore 0.44.0, a7b3e296.

## Architect's read, 03:11Z

Read README, assessment, patch shape and dependency list; ran nothing. Scanned the patch for internal names and common key formats: one internal line (a sow line in the patch), no keys. Its report states one full-gate attempt: 8,609 passed, 41 failed, 18 skipped, and that the gate was not rerun after late changes. So this is not a green gate.

## Decisions

Owner: zeocore. Allowance: 6 active hours to one gated PR for the cards and React library, checkpoint at 3. Required with the app: Sat 31 Oct 18:00Z for the PR.

1. One implementation. Compare with zeocore's local ee61f7e5 (ten situations). Keep the wire agreed in DESIGN v3.2 unless there is a reason; say which side wins per difference. Tell zeoapp if a hash moves.
2. New packages have the Architect's word at the exact versions in packages/react: runtime @noble/hashes 2.0.1; development ajv, axe-core, esbuild, playwright, prettier, typescript, vite, react and types. Peers react and react-dom 19.
3. No npm publication and no release workflow change without the operator. zeoapp consumes the pinned tarball until decided. Merging still auto-releases the Python package, which is the established route.
4. Public repo: fixtures fake, sow: public, no internal names. The approval card stays display-only; no new action in the allowlist.
5. The calendar shape needs zeoagenda's and zeoapp's agreement. The OCI verifier is a separate PR; no deployment command.
6. Finish what is missing: zeocore answers each SOW row in the assessment with the owner and a date, and takes its own rows in order after the PR.
