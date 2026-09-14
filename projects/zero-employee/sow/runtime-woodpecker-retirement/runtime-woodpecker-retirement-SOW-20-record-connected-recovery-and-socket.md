---
sow: runtime-woodpecker-retirement
n: 20
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: "2026-09-14"
updated: "2026-09-14"
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Elders issue703 comment5666229249
---

Pipeline16, provider id42, qualified org sourceb55f786065b5b8f5558dc87b203756a4e2b8c6ed against565b491ac1155f1c7842a943de8503670edc8e8e. The actual required governance graded19 changed artifacts with19 passed, zero failed and zero cannot-grade; full corpus make verify passed. Before admission, a stopped worker with no containers produced ci.server_outcome_unavailable and no receipt. Subsequent execution used the supported Go worker admission at39352f8. Observer52acd7e imported request1db21a97ef3ea28766996ba987e911674902dc407e8f446b5868e525cf6126be at17:16:17.745004Z, distinct from provider execution. Signed log digest93ee783bd720d90f582e9a477443d0d11f8bb1a9fe4fee00cd772225a4816198 covers31059 bytes. App4796237 published ci/zeo/org success as check104075700260, independently read back, with receipt digest sha256:a5c7a4257eea38eec6cba9113a651a458a8b601e224bc75f27a875ed4403ce25.

A new recovery finding remains separate from that successful execution. Unloading the owned canary launchd service after terminal success recorded ci.worker_guest_observation_failed and ci.worker_tunnel_reconciliation_required. Supported reconciliation refused. Direct guest observation showed MainPID0, inactive service, no containers and no49001 listener. Both exact owner control sockets still existed and direct Unix connection probes returned errno61, connection refused. The stale socket diagnosis would be falsified by an active listener or changed inode; the exact origin of the earlier guest-observation failure is not established by these probes. No socket or ownership record was manually removed.

The Go correction in19a3bf579f57c9653a84eefc560c211733e29436 permits recovery only after a connection-refused probe, unchanged socket identity and live context; live, replaced or uncertain handles remain blocked. Behavioral tests use real Unix sockets. Full isolated make verify passed with log digest2561e6fb316c7e03eebe286c188ef7ed48a307686786f6876bc3bb686dde8a7a; all three changed files were compared byte-for-byte against the tested overlay before commit. The gate ran in the separate zeoci qualification VM because the isolated worker retains its unresolved reservation. Exact-source signed qualification aef8064a5f81728d66d6a245ba3a9e9cdcb6455d06ea63f24f483d7ca83b090c is running. No execution or publication of this new Runtime source is claimed yet.

A temporary private test proxy at127.0.0.1:18001, reached through additional Funnel10000, reads the actual pipeline16 responses with the existing observer credential. It is GET-only, restricted to that repository and pipeline, authenticated, and separate from the existing8443 service. Independently installed fault-observer plan org-server-fault-probe-20260914-v1 has digeste3d6e02686971d279d978776702f563dcd2c98d3e0593d12112433cd2bc41b92. Its same-source requestd4216196e3206e026fb79e49fc1d62fdc2b1f1e9a7c48f9067ea5409215292b2 names a different admitted observation route. These are explicitly injected response faults, not claims that Woodpecker originally emitted malformed evidence.

At17:23:22.568151Z, the owned observer was killed after the proxy fetched a real provider log and before delivery to the observer. Exit was minus9, stdout empty and no receipt existed. Observing the same completed pipeline again recovered a PASSED receipt without re-executing work. At17:26:18.829712Z, independent GitHub observation proved check104075700260 contained the recovered receipt digest sha256:5d4dfe7a947714ba6a1217ad4a95ed272f03615566e3c04a2878567353a64275. Before the publisher returned, its owned process was killed; stdout remained empty. This established an actual ambiguous publication window. The temporary CONNECT proxy delayed encrypted traffic to api.github.com without decrypting it or handling bearer tokens in plaintext. Supported direct publication was then repeated successfully; final duplicate-effect readback is next.

All temporary tools and raw evidence remain under /Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1, including connected-fault-probe-v1. They are actor tools, not installed Runtime dependencies. The additional proxy routes must be removed after these connected cases. Next: finish qualified socket recovery, duplicate notification/publication disposition, remaining connected policy and credential negatives, then the consolidated acceptance and protected-cutover prerequisites. This intermediate finding does not close issue703 or authorize changing protections. Production services and inference remain preserved.
