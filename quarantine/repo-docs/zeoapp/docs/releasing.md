# Native distribution interface

Extraction does not establish a new live release route. The Operator build produces `app/build/Zeo.app` with ad-hoc signing. Qualification and human UI acceptance are distinct from release approval.

Retained `app/ZEOPlayground/package-release-v2.sh` documents the existing installer/signing interface, but packages the older Playground target. It must not be used as an Operator release command without a reviewed change. Its Developer ID identity, team and notarization profile are external references; no credentials are copied into this repository.

Before an Operator release: select the exact qualified commit and version, review bundle identity and installer target, qualify the signing/notarization worker, verify the installer on a receiving Mac, and coordinate the live route with Runtime ownership. This commission authorizes none of those live changes.

Runtime is separately distributed with its [supported v2 packager](https://github.com/rodriveracom/zero-employee/blob/df65a6c714497e45f1b7b7ed8f25824173de0caa/scripts/package-zeo-runtime-v2.sh). Retained [source release documentation](provenance/source-releasing.md) is historical provenance, not an app release command. See [cutover and rollback](cutover-proposal.md).
