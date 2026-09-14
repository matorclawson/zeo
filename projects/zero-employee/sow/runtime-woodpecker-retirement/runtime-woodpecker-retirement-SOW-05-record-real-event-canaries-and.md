---
sow: runtime-woodpecker-retirement
n: 5
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: "2026-09-14"
updated: "2026-09-14"
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator issue703 implementation continuation
---

Real GitHub pushes now reach the local Woodpecker server and execute through its scheduler on the isolated Linux worker. Org pipeline1 at ba4dc2e0cd8d332199753e3ae3dab7d13c82d45c ran clone plus the full Go corpus make verify and both returned success/exit0. Server times1789385639 to1789385716 give77seconds. Pipeline2 at newer f76c5e837024a939cacae5c2f868b1d496a0bfe5 cloned successfully and intentionally exited17; server times1789386048 to1789386073 give25seconds. GitHub independently reports success and failure respectively on those separate SHAs. No Actions intermediary was involved in these pipelines.

Before worker activation, pipeline1 was pending with no started timestamp and its server configuration bytes matched the committed YAML exactly, SHA617f009f721414bd51e1f166215cbbe19af11c23f9bd9a944d082f9416b24752. Pipeline2 received the same source/configuration check before activation. All required leaf states were enumerated; pending exit_code0 was not success. The older successful status remains on its older SHA; current negative head reports failure. This narrower canary does not complete same-context stale refusal at the restricted publisher.

The first toolchain Docker build failed the unchanged ownership test because Docker RUN executed as root. Full failed log is retained. Version2 used UID65534 and passed the unchanged full Runtime make verify, including no-Python checks. Source6ceb2389f2d823947300061ffa8dccbc3c3c5f06 is from qualified bundle535cc0c57d64a9381d42111406c0f9404c9789901998bffa19e4fe0424c4466c. Final corpus image43960c68cf2debed5216951b435e0cace53d02b9a6bb6b57d70ce0f68bfac535 holds Go binary88aef461d57a761049747700725dd9fb024bbb38900fd9620600e71dcfce617d. Clone plugin2.10.0 is digest-pinned0f06b03ec33137b556c77538563f66c400339052d0c5199d4c3ad1a2a37e1964.

Default Docker bridge initially exposed the canary guest SSH port to containers. Worker-only firewall now rejects guest control ports/private destinations/IPv6 forwarding while allowing the measured guest DNS endpoint. The first firewall also blocked DNS; measured guest eth0 owns192.168.5.3, so an exact INPUT DNS exception corrected that without reopening control ports. Behavioral checks then refused guest SSH and successfully fetched public GitHub release128113e5efa7272a057b41288baf1d02f11de57b. The live corpus container was unprivileged, limited to1536MiB and150-percent CPU, with only a worker-local Docker volume. Shared Runtime admission and firewall/restart integration remain unimplemented.

Server inventory revealed ten owner-enrolled repositories, not only the priority pair. The initial all-repositories activation guard refused. Agent1 was narrowed through its supported repo label to rodriveracom/org-zeroemployeeorg before enablement. Actual server code applies repository labels after workflow labels; running agent readback confirms exact filter. No other enrolled repository was changed. A shell label-edit attempt failed before replacing the environment; the subsequent versioned count-checked script succeeded. No credentials were printed, copied into jobs or included in this packet.

Resting state at2026-09-14T11:41:55Z: agent1 no_schedule=true; org repository3 config_file explicitly restored to .woodpecker/owned-corpus-canary-v1.yml. Negative fixture retained under .woodpecker/fixtures/owned-corpus-failure-v1.yml but deselected. Worker and control VMs remain local/running under the encrypted external COLIMA_HOME; agent host autostart remains disabled. Host-owned gRPC tunnel process session36877 remains required. Existing zeoci guest is stopped; production/native proof services preserved. No branch rules, Actions settings or protected App bindings changed.

Flat review and26 allowlisted evidence artifacts are in projects/zero-employee/recon/woodpecker-connected-canary-20260914-v1/review-v1.md with byte/hash manifest-v1.json. Includes both complete toolchain build logs, four complete bounded pipeline step logs, two terminal server records, two independent GitHub status responses, pending/configuration proofs and operational recipes. Credential-value exclusion passed before copying. Private environment/database/registration files remain excluded.

Important boundary: these statuses are Woodpecker OAuth-published ci/woodpecker contexts, not Runtime signed receipts or restricted App4796237 protected results. The next work is the Go observer/admission/receipt/publisher integration with exact source/base/plan/toolchain/venue and complete leaf validation, failure/stale/unknown/unavailable refusal and independent qualification. Native/release/receiving migration, shared reservations, guarded startup/recovery, protected freeze/cutover, remaining billing scope and seven actual UTC days remain in scope. No full acceptance case is marked passed from this partial path; inference remains parked. No further Operator credential handoff is currently needed for this connected server/worker path.
