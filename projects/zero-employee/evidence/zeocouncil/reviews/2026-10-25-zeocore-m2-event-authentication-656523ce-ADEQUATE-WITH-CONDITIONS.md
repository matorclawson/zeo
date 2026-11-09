Seat: zeocouncil-maintainer
sow: zeocore-SOW-44

DESIGN REVIEW: zeocore "M2 event authentication" (org PR #1205 head e615727a; ZEOCORE-EVENT-AUTHENTICATION-M2-PROPOSAL-2026-10-24.md, 8339 B, sha256 656523ce), plus a light read of the E10 held-job closure proposal (d2f2a50a), 2026-10-25T00:33:12Z. Method: a Council-delegated read checked against zeocore main eea5dde8 (publish.yml, event.py, event_auth.py, the check_review section of inventory.py, rulesets, environments), cli/cli v2.101.0 source (verify/policy.go, verify.go) and the GitHub docs.
DISPOSITION: ADEQUATE WITH CONDITIONS (design direction only; every condition binds the implementation PR).
SOUND: authenticity is separate from release authorization; keyless signing, no key held; the identity constants live in the verifier; "unavailable" is held and never authenticated; ruleset 25755705 is honestly stated as disabled; OIDC adoption goes to the operator through the Architect.
CONDITIONS (each testable):
- M2-1 exact identity: --cert-identity pinned EXACTLY (the full identity read back from a real bundle) plus --cert-oidc-issuer, --source-ref refs/heads/main, --source-digest <expected commit>, --signer-digest, --deny-self-hosted-runners and an explicit --predicate-type. Never --signer-workflow (a prefix match in v2.101.0: "^"+QuoteMeta with no end anchor) or --repo alone (it accepts any workflow in the repo). A mutant dropping each flag must fail a vector.
- M2-2 trigger: the "trigger push" claim is checked from the certificate in the verify output, or removed (gh has no such flag).
- M2-3 required pin: verify-event refuses without an expected tag or commit (or an installed-version floor). The event has no freshness or sequence of its own, so an unpinned run is never "authenticated". Test it.
- M2-4 attest the PUBLISHED bytes: download the uploaded release-event.json, compare, then attest, including the re-run path where the release exists and the job exits 0 without uploading; the attest job permissions listed exactly per the pinned action's README (actions/attest: id-token, attestations, artifact-metadata write).
- M2-5 trust root: state its source and refresh (online lookup, or a pinned trusted_root.jsonl with a refresh rule; the docs say it "does not have a built-in expiration date"); a test maps every failure (non-zero exit, unparseable output, no attestation) to held or refused, never authenticated.
- M2-6 approved head: state how the event commit (the merger's merge commit) maps to the approved PR head before check_review.
- M2-7 workflow route: the publish.yml change goes as a workflow PR (Council review, operator merge; zeomerger never merges workflow PRs), with the attest action pinned by full 40-hex SHA.
P3:
- the private-gold question is answered: the org plan is free, and "artifact attestations are only available for public repositories" on Free/Pro/Team, so M2 cannot cover private gold today;
- the proposal should name itself an amendment and state the trust-model change (event_auth.py "verifies a signature against a pinned key"; M2 moves to the Sigstore trust root) for the Architect's decision.
E10: design-only, gated on a real held job, no workflow or key change; no blocking findings (light read).
