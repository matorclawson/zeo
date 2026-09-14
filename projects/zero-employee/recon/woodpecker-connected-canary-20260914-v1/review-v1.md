**Created:** 2026-09-14 · **Last-updated:** 2026-09-14 · **Status:** FINDING

# Issue703: connected Linux canary evidence

Two real GitHub pushes reached the local Woodpecker server and ran in the isolated Linux worker. The first executed the full Go corpus gate successfully; the second deliberately exited17 and produced failure. GitHub independently reports the corresponding success and failure on their separate immutable source SHAs. Neither used GitHub Actions as an intermediary.

This demonstrates the server-owned execution path. It does **not** complete Increment1: the new execution evidence is not yet imported into Runtime's signed-receipt path or published by the existing restricted check App. Woodpecker's OAuth-published status is not a replacement for the protected check. No branch rule or Actions setting was changed, and no migration acceptance is claimed.

## Actual source and outcome

| Observation | Positive canary | Negative canary |
| --- | --- | --- |
| Repository | rodriveracom/org-zeroemployeeorg, GitHub1271719396, Woodpecker3 | Same |
| Source | ba4dc2e0cd8d332199753e3ae3dab7d13c82d45c | f76c5e837024a939cacae5c2f868b1d496a0bfe5 |
| Event | Actual GitHub push | Actual GitHub push |
| Pipeline | number1, internal ID3 | number2, internal ID5 |
| Agent | 1, zeo-linux-canary-20260914-v1 | Same |
| Required steps | git; corpus-full-go-gate | git; deliberate-failure |
| Terminal states | Both success, exit0 | Clone success; deliberate failure, exit17 |
| Server timing | Unix1789385639 to1789385716,77seconds | Unix1789386048 to1789386073,25seconds |
| GitHub status | ci/woodpecker/push/owned-corpus-canary-v1: success | ci/woodpecker/push/owned-corpus-failure-v1: failure |

Positive pipeline: https://mac-mini.tail29b7b0.ts.net:8443/repos/3/pipeline/1 . Negative pipeline: https://mac-mini.tail29b7b0.ts.net:8443/repos/3/pipeline/2 . Both require the appropriate Woodpecker access.

Before enabling the agent, pipeline1 was observed pending with started=0. The server's stored configuration was decoded and compared byte-for-byte with the committed file; SHA256617f009f721414bd51e1f166215cbbe19af11c23f9bd9a944d082f9416b24752. Only then was the worker enabled. The negative configuration received the same exact-byte comparison before its execution. All required leaf states were enumerated; default exit_code0 on a pending leaf was never interpreted as success.

The positive command checks the checkout against CI_COMMIT_SHA, checks that host paths, Docker socket and named worker/publisher credentials are absent, verifies the pinned Go binary, switches to UID65534, and runs the org Makefile's complete make verify. The final log confirms every configured corpus gate passed. It includes full corpus identity/doctrine checks, actual Go behavior tests and the configured changed-work check. The latter reports no changed SOW/ruling markdown in the clean checkout; the full identity/doctrine gates still ran. This is not presented as independent proof that the historical Actions changed-range contract has been fully migrated.

The negative fixture intentionally exits17. It does not weaken the positive gate or become a production configuration. The selected config was restored to `.woodpecker/owned-corpus-canary-v1.yml` after failure and agent1 returned to no_schedule=true. The negative fixture remains at its versioned path for inspection. Subsequent pushes may queue the positive canary, but no unadmitted work is automatically enabled.

Old success was observed only on ba4dc2e0; the newer f76c5e83 had pending and then failure. These observations establish source separation in this canary. They do not substitute for the commissioned stale-evidence refusal tests of Runtime's restricted publisher, which remains unwired for these runs. The two fixtures also use different Woodpecker status contexts; same-context protected publication must still be qualified.

## Enrollment and authority

Operator enabled Funnel, supplied the OAuth client credentials privately, authenticated profrod-principal and supplied its Woodpecker API token. Initial enrollment returned403 because that GitHub account lacks repository administration. Through the supported user API, Principal admitted rodriveracom; Operator then authenticated the owner and activated repositories. No session was scraped and no user/grant/endpoint record was fabricated in the database.

The two priority repositories are Woodpecker2 / GitHub1328057021 for Runtime and Woodpecker3 / GitHub1271719396 for org. They are private; network, volume and security trust remain false; deployment remains false. Principal's own Woodpecker API can now manage both. This does not establish GitHub-admin authority to change protected rules or Actions settings.

The full server inventory also revealed additional owner-enrolled repositories: profrodai/zeotool, zeocore, zeocore-examples, zeocreator; rodriveracom/org-profrodai, org-ducktyper-ai, org-rasahq and profrod-site. Principal did not enroll or change those repositories in this execution. Their presence caused the initial global-worker activation guard to refuse. The worker was narrowed to repo=rodriveracom/org-zeroemployeeorg before being enabled. Enrollment of these additional repositories is not a billing-scope determination or permission to retire their workflows.

Woodpecker3.18.1's server/model/task.go ApplyLabelsFromRepo assigns the actual repository identity after workflow labels; pipeline/const.go defines the repo filter. The running agent reports this exact repository filter, platform linux/arm64 and pool zeo-canary-20260914. Other-repository adversarial execution still needs a dedicated acceptance witness; the source trace is not promoted into that behavioral claim.

## Infrastructure, capacity and isolation

Server runs in wp-control, with1CPU/2GiB RAM and8GiB root+8GiB data. Worker wp-linux-canary has2CPU/4GiB RAM and8GiB root+40GiB data, Docker29.5.2 and Woodpecker3.18.1. Both live under COLIMA_HOME `/Volumes/ZeoCI20260914/runtime-ci/colima`. No host mounts or SSH-agent forwarding are present. A host-owned SSH tunnel connects the worker's loopback49001 to the control-plane gRPC route; the guest does not receive host SSH keys. This temporary transport is not yet qualified for restart recovery.

Storage is the previously provisioned encrypted APFS image, UUID0CACC66A-796E-415E-9DA4-96EABE85136E, on parent media UUID8A5FA18C-96EE-3D0E-85CB-26CEF0389E85. The private runtime-ci directory is UID501 mode0700. Bootstrap and pre-enable checks bind both mount identities and require20-percent floors plus conservative growth:72GiB inside the image for control16+worker48+recovery8, and the full128GiB sparsebundle maximum on its parent. Previous actual missing-volume and wrong-UUID refusal evidence remains linked from the prior packet. This operational check is not yet a shared Runtime reservation ledger or integrated admission path.

A live corpus container was inspected: privileged=false, memory1610612736 bytes, CPU quota150000, network bridge, and its only mount a worker-local Docker workspace volume under /var/lib/docker. The agent has capacity1 and a separate512MiB/50-percent CPU control-process cap. Production actors, services and the existing native proof VM were preserved. The old zeoci guest was started only to export the existing toolchain image and stopped again at12:14:39BST.

The default Docker bridge initially allowed a container to connect to the worker guest's SSH port. A worker-only firewall now rejects container access to guest control ports and private address ranges, including tailnet ranges; IPv6 bridge forwarding is refused. DNS is allowed only to the measured guest resolver192.168.5.3:53. The first firewall revision also blocked that DNS endpoint because it traverses INPUT, not FORWARD; the correction preserves the narrow DNS exception. Behavioral probes then refused guest SSH while successfully fetching the exact public Woodpecker release ref. Firewall startup/restart integration and broader network adversarial cases remain open. No production endpoint was used as a probe target.

## Toolchain and observed failures

The existing Go-only image ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a was copied into the worker and its identity verified. Runtime source6ceb2389f2d823947300061ffa8dccbc3c3c5f06 came from the previously qualified bundle535cc0c57d64a9381d42111406c0f9404c9789901998bffa19e4fe0424c4466c.

The first corpus-image build ran make verify as root and correctly failed TestOwnershipRefusalSeparatesHeldFromUnwritable. Its complete failed log and original Dockerfile are retained. Dockerfile-v2 runs the unchanged full gate as UID65534. It passed, including the no-Python gate. No test was skipped or changed to obtain that pass.

The resulting corpus image is sha256:43960c68cf2debed5216951b435e0cace53d02b9a6bb6b57d70ce0f68bfac535; its Go binary is SHA25688aef461d57a761049747700725dd9fb024bbb38900fd9620600e71dcfce617d. The upstream clone plugin2.10.0 is pinned at digest0f06b03ec33137b556c77538563f66c400339052d0c5199d4c3ad1a2a37e1964. The resulting toolchain qualification is local execution evidence, not a newly issued Runtime signed receipt.

An empty agent list was returned as JSON null, requiring explicit empty-list handling before registration. An attempted label edit failed from shell quoting before replacing the environment; the subsequent count-checked installer preserved its line count and secrets. These operational failures were not treated as successful configuration or hidden by green summaries.

## Remaining commissioned boundary

1. Implement and qualify the Go integration from trusted Woodpecker execution evidence into Runtime requests, signed receipts and the existing restricted publisher. Independently verify exact source/base/plan/toolchain/venue and complete required leaves; refuse failure, stale, unknown and unavailable evidence. Existing GitHub required-check provenance remains enforced.
2. Integrate shared resource reservations, UUID-bound admission, startup fencing, worker/tunnel/firewall recovery, retention and independent publication custody. Present bootstrap checks honestly until actual Runtime caller paths exist.
3. Complete native Mac parity, release/signing/receiving and hidden Actions-courier replacement; preserve every original assertion and external effect.
4. Conduct reviewed freeze/cutover with exact rule snapshots and admin execution only after replacement qualification; then resolve remaining billed scope and complete seven actual UTC days and the required real-request/PR counts.

All100 commissioned acceptance/mutation cases remain NOT_RUN as full cases. The narrower observations in this packet are evidence toward them, not an independent acceptance verdict. Inference issue693 remains parked. Secrets, OAuth/API/agent tokens, databases and environment files are excluded from the explicit evidence allowlist and its byte/hash manifest.
