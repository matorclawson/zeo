# Recovery rc.3 operational delta

sow: pomar-SOW-87 recovery / Council P3-5 and P2-2 receiving

UTC observation cutoff: 2026-10-25T15:19:00.734902+00:00. Direct observations below; independent approval and administrator adoption remain pending.

Recovery source `6ccf6b1934d363c902fa7400b23e8a26548fdc79`, tree `bb89bc0b6b8dbb4ad94830986c34e6371419e8c6`, is clean. The [prior source packet](../CHECKPOINT.md) contains the exact-head full-gate PASS (14:43:49–14:49:15Z), actual baseline-2195 private-fixture restoration/omission/interruption controls, and five compile-valid P3-5 mutants killed by their intended filesystem-race assertions. No new source changes or repeated full gate occurred for this artifact.

## New immutable candidate

`v0.1.0-rc.3` built 15:02:07–15:05:38Z, EXIT0. Archive: 21,921,987 bytes, SHA256 `64a6195b3f91778f180b59be555937007568569f55803d3689f319445f571b8b`. Manifest: 3,537 bytes, SHA256 `bf6b10c10ee8dbe8d9fc39632d8958ec63e5663dd0790b13e561aa3993bada54`. All 21 manifest files and 22 regular archive members matched their digests; SHA256SUMS matched. See [artifact and smoke receipt](RC3-ARTIFACT-AND-SMOKE-VERIFIED.json) and [build receipt](RC3-BUILD-RESULT.json). The binary archive remains in the preserved local artifact directory recorded in the build receipt; this records publication does not publish a release artifact.

The installer succeeded once into a fresh owned temporary prefix, activated no service, and retained previous versions. Verification at 15:18:12Z returned the exact rc.3 version/source. The first verifier incorrectly assumed prefix/bin instead of the documented prefix/current/bin; that failed verification is preserved in its script and receipt, and installation was not repeated. The initial installation timestamp was not captured. Installed public manager/helper hashes remain at the previously observed 2195 identities. rc.2 is preserved and lacks these source fixes.

State: BUILT / manifest-verified / temporary-prefix smoke-tested / development ad-hoc signing only. Independent source/artifact review, trusted executable signing, release publication, administrator adoption and consumer acceptance are NOT claimed. Existing executable-signing authority of 23 October 18:23Z (certificate `093E02C58091461DDDC1320EC7F163B9854590B9`) remains received; no renewed authority request is needed. The authorized producer and independent verifier must bind the final signed bytes and designated executable identities before administrator adoption.

## Real-table condition remains held

Council P2-2 requires a custodian-supplied frozen COPY of the real installed table and evidence that this target's load/save preserves its complete history. No installed table was accessed, copied or modified here. The [private copy-only probe](table-copy-probe-v2/probe_test.go) runs target manager loadTable/save via an isolated Go test overlay without starting a manager or calling reconciliation. Its separately hashed harness is qualification tooling, not part of release source. It requires an explicit owned frozen-copy path and digest and retains its outputs.

[Synthetic controls](table-copy-probe-v2/SYNTHETIC-QUALIFICATION.json) passed: current-shaped data was HISTORY_UNCHANGED; unknown fields and legacy disk_full normalization each produced HISTORY_CHANGED_HOLD; all input copies remained untouched. These negatives show why the real-data check cannot be waived. The next executable custody action is for the authorized installed-table custodian to supply the frozen copy through its existing supported route; then independently review/run the copy-only probe with explicit input bindings. A drift result holds adoption and requires the smallest separately covered manager correction. No history normalization is accepted silently.

## Delivery and next acceptance

The full source review and exact-head repository gate are complete locally; P3-5 source receiving is requested from Council, not self-approved. Source PR publication still has the retained SSH publickey failure assigned to Seats; no alternate actor or authentication route was used. Source and artifact preparation continued despite that restriction.

The previous packet also records Architect-confirmed acceptance of Pomar's PG17.11 toolchain by Clipping, separate from the standalone PG7 CLI source and the unbuilt OpenSSL/GraphQL expansion. SOW-88 production stays sequenced after release adoption. Root/CC hook work and session715 remain separately owned; no completed author workload was replayed.

Next: independent exact-source/P3-5 review and actual-table copy qualification; existing producer signs the resulting reviewed immutable candidate; independent signed-byte verification then administrator adoption. No build, gate, provider attempt or restart is running after this checkpoint.
