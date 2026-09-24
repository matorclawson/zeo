An Operator command could expire while its execution continued. Restoring the
conversation did not establish termination or authorize replacement work. This
commission adds durable Architect interaction, execution evidence and fenced
recovery of commissioned obligations while retaining uncertain outcomes.

Implemented behavior includes durable draft/reply reconciliation; project and
authority inspection; bounded provider startup, callbacks and shutdown; process
incarnation fencing; canonical checkpoint recovery; existing-journal policy
approval/revocation; and staged exceptional recovery. Native preparation now
reconciles retained allocation/acquisition/guest custody and applies explicitly
bounded diagnostic-window accounting without erasing historical charges.

This draft preserves the complete implementation in publication commit
`c2cfbfd129a3d59ff8ac8b015b14d1f19ea507fd`, projected from local development
`eab2b32b1b46989eee514de90f52275e72d21145`. All 234 changed code/schema/release
paths and 47 administrator scripts are unchanged. Seven technical documents and
an evidence/limitations summary are included. The original 198-commit history
and 504 operational evidence/custody-document paths remain private locally;
their raw contents are deliberately not reachable from this branch. This is
not a claim that the original operational history has been backed up remotely.

Validation is separated by scope:

- **Exact publication snapshot:** full isolated `make verify RELEASE_BASE=df65a6c714497e45f1b7b7ed8f25824173de0caa` passed on `c2cfbfd129a3d59ff8ac8b015b14d1f19ea507fd` (Linux arm64, 2026-09-19). Trusted controller request `cade32e5cb3599d327cb947621d2a290e841bd0b375d95c5bc1726eeb8531151`; plan digest `da2e646c711bfd20ffc504bdb0189271d3e49f5be0cda613ff2c0512613ea4ee`; log SHA256 `11236efd7aa186ca2b6d8e9fb62fc9fd8a736d4c2a4e4a3d977cecf722debca4`. The existing publisher verified the signed receipt and published this exact source. This does not establish Linux x86-64 or native macOS qualification.

- **Linux development:** source `730ff9b6b02c72511d092b6527effdd885347d48`
  passed focused race tests, full `make verify` and 13 memory-gate cases in the
  isolated development venue. The retained logs were rehashed during publication
  preparation. Production code is unchanged from that revision, but these results
  are not an exact-source signed publication receipt for this projection.
- **Darwin build:** cross-compilation passed at `730ff9b`; it is not native runtime
  verification.
- **Native diagnostic:** the retained guest returned `arm64` with the matching
  foreground-completion acknowledgement. Supported stop and Tart stopped readback
  were observed. Complete protected records were reconciled at `eab2b32`.
  Guest-wrapper normal exit and universal descendant cleanup remain unverified;
  that absence of receipts is not evidence of survival after VM shutdown.
- **Native containment qualification:** incomplete. Restricted transport, RPC
  closure, privilege/GUI behavior, tamper resistance and adversarial cleanup
  still require the existing eight-category qualification sequence.
- **Live activation:** not performed or authorized by this PR. No merge,
  deployment, qualification signing, authority change or automatic replay is
  requested. Main's runtime and native checks and human review remain required.

The exact-source signed receipt and original log are retained in private controller custody. Publisher receipt digest: `sha256:7bb5cb4261d63e798002d586a3e92e8ad3a33836302ab1bf3d731b563ba5c73b`. No passing check is inferred from the commit.

Suggested review passes, with dependencies, are documented in
`docs/architect-publication-review-20260919.md`:

1. Architect interaction and read-only projections.
2. Provider lifecycle ownership and bounded shutdown.
3. Standing recovery and canonical checkpoint fencing (depends on 1–2).
4. Exceptional recovery and production reservation (depends on 2–3).
5. Native controller/proof boundary and preparation (depends on 2).
6. Integrated evidence, exclusions and remaining deployment work (after 1–5).

Keep the aggregate branch preserved while reviewing these slices. Administrator
scripts retain historical machine/artifact pins; their presence is not new
execution authority. Do not run the expired diagnostics. The fresh-window policy
preserves exhausted history and monitors unattributed shared-parent space changes;
it does not measure commission writes or grant renewable allowance.

## Excluded explanatory references

The exact published snapshot retains three historical references whose targets
were deliberately withheld with private operational evidence. These links are
unavailable in this snapshot, not missing build/test dependencies:

| Referring document | Excluded target | Meaning for this review |
| --- | --- | --- |
| `docs/architect-operator-reliability-20260916.md` | `docs/acceptance/architect-20260916/venue.md` | Historical venue evidence; no current execution authority is conveyed. |
| `docs/architect-operator-reliability-20260916.md` | `docs/architect-independent-admission-20260916.md` | Historical admission explanation; this draft does not establish live admission. |
| `docs/architect-supervisor-shutdown-20260917.md` | `docs/architect-native-execution-prerequisites-20260917.md` | Operational prerequisites; native containment qualification remains incomplete. |

Required code fixtures and build/test scripts remain present. Native administrator
scripts intentionally require separately retained reviewed configuration, installed
artifacts and custody records; they are not standalone deployment instructions.
The `principal/` destination is the supported maintainer publication namespace;
the independent author and designated publication executor is matorclawson, with
no Principal-seat claim.
