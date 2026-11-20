# dt-postit scheduling — current instructions

Current as of the Architect SQLite correction approval at 19:10 UTC on November 20, 2026.

1. Agenda is the ONLY scheduler. All Buffer/Postiz/third-party scheduling proposals, including day1 fallback and provider-native scheduling stopgaps, are WITHDRAWN. Historical v1-auth/day1 Buffer paragraphs are superseded; do not implement them.
2. The proposed v1 Agenda job/callback contract remains the target. The current minimal slice and dated conditional checkpoints are in dt-postit-agenda-only-minimal-plan-20261120.md. It is new implementation work, not a service already deployed.
3. dt-postit may hold its OWN Connect paired-device credential, under its own macOS user and never logged. It may not hold social-network credentials or storage keys. No token exemption or borrowed identity. The device credential does not create an Agenda inbound/callback verifier automatically.
4. No unattended public-post approval class is granted. Automatic job timing/callback and permission to perform a social write are different. Current Connect approval requirements stay until the operator explicitly changes them.
5. Builders must use actual named operations and received bindings. Source mocks, contract acceptance, passing gates, installation, callback receipt and confirmed social publication are separate milestones.

6. The minimal jobs source is SQLite ONLY, one database and one daemon writer. SOW-18 rev35 supersedes the unqualified JSON proposal in SOW-17 rev34. Legacy JSON state is not opened in jobs-only mode and is not cleared for a parallel production service. Source commit 1bc37b322ac4c02290da607f8fb1dc2ca256105a is pushed draft source, not formatted, tested or installed. The immutable callback/service-credential profile still needs owning acceptance and actual provisioned bindings.

Originalv1 and earlier addendum bytes remain historical inputs for audit; this index records which policy is current. No deletion, history rewrite, provider call, installation or new gate is authorized by this document.
