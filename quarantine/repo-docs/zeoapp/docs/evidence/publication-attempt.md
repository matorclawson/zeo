# Destination publication attempt — 2026-09-18

Existing private repository: rodriveracom/zeoapp. Viewer identity matorclawson has WRITE permission. Destination main22f994b3c47b7fcfc41bec86796b6370a32271b7 contains only README.md. README remains byte-identical and initial history remains an ancestor.

Candidate extraction-only commit: dcea414. Attempted normal new-branch push to `codex/native-app-extraction-20260918`, using per-command gh credential helper and the configured identity; no shared configuration changes.

GitHub refused: `refusing to allow an OAuth App to create or update workflow .github/workflows/operator-native.yml without workflow scope`.

No branch was created, and draft PR creation consequently failed because its head ref did not exist. No review request, main mutation, live workflow, release or Runtime cutover occurred. No account switch, token refresh or alternate identity was attempted. Operator was asked for same-identity workflow access or the preference to publish CI only as an inactive template. Neither is assumed.

Native CI cannot be dispatched for this candidate until publication/activation is resolved. Even then, the pinned hosted image may be unavailable and its admission result must be retained honestly.

## Operator disposition

Rod explicitly instructed: “Publish CI as inactive template.” The current candidate therefore stores the definition at `ci/templates/operator-native.yml`; no active workflow is present. This authorizes publishing the extraction review branch, not CI activation, main merge, release or Runtime cutover. The earlier refusal remains historical evidence.
