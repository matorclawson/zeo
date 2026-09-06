---
genre: intake
id: 2026-09-06-zeocore-native-zeoconnect-managed-execution-profile
intake: 2026-09-06-zeocore-native-zeoconnect-managed-execution-profile
created: '2026-09-06'
updated: '2026-09-06'
status: PROMOTED
promoted_to: projects/zeocore/sow/native-zeoconnect-profile/native-zeoconnect-profile-SOW-01-native-consent-bound-zeoconnect-execution.md
project_hint: zeocore
stream_hint: native-zeoconnect-profile
---

WHAT:
Make Zeocore's existing hosted package the native, consent-bound managed execution profile: applications declare logical service operations once and resolve the same business code to fake, local, hosted, or governed placement.

WHY:
Zeocore 0.9.0 already has narrow hosted proxies, artifact verification, typed responses, and a local-or-hosted factory, but every hosted caller must manually construct a transport, connection IDs, and connector revisions. Missing connection state raises configuration errors, there is no pairing/session lifecycle, and fake/governed placements are absent. That makes ZEOconnect a bespoke downstream integration instead of Zeocore's managed execution profile.


DONE WHEN:
One Sovereign Agent Drive-read example declares a logical requirement and runs unchanged under deterministic fake, local, and hosted profiles; no import or default execution contacts ZEOconnect; missing hosted connection returns a structured, expiring pairing state; the hosted path uses a native authenticated transport and OS-held device session, verifies artifact digest, resumes once, and returns REVOKED after server revocation; governed selection cannot fall back to a device credential.


NOT THIS:
Do not implement provider OAuth, custody, tenant policy, ZEO Go authority, a generic HTTP client, automatic account creation, telemetry, import-time networking, local-credential upload, or a connector marketplace. Do not remove or silently reinterpret build_services(local|hosted) in the compatibility slice.


CONTEXT:
Design ruling msg_095e4926-281b-4abc-963f-dabf29cc42d4. Hard-byte comparison is against profrodai/zeocore 0.9.0 accepted head da5b10a0cb4208cd5f05e613dadcfb044b96aa76 and main merge 5d84344cbba3ff4752365bbc6e68eada1eac32f8. ZEOconnect remains private under rodriveracom by Operator decision; its server-side pairing and operation endpoints are a downstream dependency, not Zeocore code.

HARD-BYTE FINDINGS:
- `src/zeo_core/integrations/hosted/client.py:61-70` requires application callers to supply `connection_id` and `connector_revision`; `:108-136` publishes only a transport protocol and a delegating client with bounded artifact-size and SHA-256 verification.
- `src/zeo_core/integrations/hosted/services.py:31-54` exposes connection/revision bindings and hard-codes Drive, Docs, and Bluesky; `:232-261` defaults to local, recognizes only local/hosted, and raises configuration errors when hosted inputs are absent.
- `src/zeo_core/integrations/hosted/services.py:264-267` collapses every non-confirmed lifecycle disposition into a generic integration error.
- `tests/test_integrations/hosted/test_hosted_profile.py:205-234` proves local/hosted protocol equivalence and configuration refusal, but contains no fake, governed, pairing, resume, or revocation proof.
- `pyproject.toml:31-59` keeps `httpx` in the established optional HTTP extra rather than the normal installation, so a normal-install native transport needs an explicit packaging change.
- `src/zeo_core/integrations/hosted/client.py:73-105` already rejects credential-shaped response fields and bounds inline/artifact results; this boundary is reusable and must remain.

COMPATIBILITY DISPOSITION:
Add requirement resolution and lifecycle states above the existing client and proxies. Preserve `build_services(local|hosted)` and the current wire operation IDs. Map the first logical identity `google.drive/files.read@1` internally to the established `google.drive.file.download` wire operation instead of renaming the server contract. Treat `auto` only as deterministic resolution policy, never as a fifth authority mode. Governed placement requires a distinct port and cannot read or fall back to a paired-device session.
