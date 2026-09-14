**Created:** 2026-09-14 · **Last-updated:** 2026-09-14 · **Status:** FINDING

# Local Woodpecker deployment and PR122 recovery

This is an implementation update under issue703 comment5661049394. It does not claim the required end-to-end pipeline or Actions retirement. Inference remains parked.

## Protected merge restored for PR122

The existing qualified receipt `46cd6b22d4312753901a40f4bef48bbedeb936f0f5807c4cc983e3aa3e5492e9` applies to PR122 head `6ceb2389f2d823947300061ffa8dccbc3c3c5f06` and base `c77a44a220deb242d8146c6ac3c7f8360a712d24`. The trusted controller verified its signed receipt and full log. Plan digest: `54c899100f97afbf8d47393b215575355acfd9a93a412f2bbb48ea46b46f95d6`; source bundle digest: `535cc0c57d64a9381d42111406c0f9404c9789901998bffa19e4fe0424c4466c`; 207084-byte log digest: `5b37f891ee12fd583ca05a99d24886e6d53bf306a427ce1589434f6f5b4380d1`.

The supported `ci local publish` operation used the existing delivery policy and App4796237; provider readback shows `ci/zeo/runtime` success at 08:19:54Z on that exact head. With independent approval and the existing native check, normal protected merge succeeded at 08:21:24Z, merge commit `bbed09f36c8d8a7c9c4311792959bc8e8e6f8e33`. No admin bypass, rule change or Actions rerun was used. Historical Actions evidence still participates; this is not an Actions-disabled acceptance merge. Raw provider check and merge readbacks accompany this report.

## Bounded local discovery and first deployment

The host identifies as Mac-mini.local, with Tailscale DNS `mac-mini.tail29b7b0.ts.net`. Bounded inspection of the host processes/listeners, known local deployment configuration and existing CI-owned zeoci guest located CLI artifacts and historical CLI container volumes, but no Woodpecker server or agent deployment. The zeoci guest contained stopped clean-root receiver and zeoconnect database containers; none was started for this work. No server was inferred from the names of old Woodpecker CLI volumes. The existing zeoci guest was stopped again after inspection. Production services and the existing native proof VM were preserved.

Under the elders' first-deployment disposition, Woodpecker3.18.1 now runs inside a new local control-plane VM, `wp-control`. Its Colima home is `/Volumes/ZeoCI20260914/runtime-ci/colima`, with one CPU, 2GiB RAM, 8GiB root disk and 8GiB data disk. No host directories or SSH agent are mounted. It is not a candidate-code worker.

Official server and agent release archives were pinned to GitHub release digests and source commit `128113e5efa7272a057b41288baf1d02f11de57b`. Server binary digest is `48e6c996d77fbc7f6ef886364fc0942775187dd0143e303386463e41627a6022`. The agent archive is retained but no agent is enrolled or started.

The server runs as UID501 under `zeo-woodpecker.service`, with persistent SQLite state and persistent private gRPC/agent secrets, closed registration, no privilege escalation, a private temporary directory, read-only system/home except its state directory, 512MiB memory cap and 75-percent CPU quota. HTTP listens on loopback48000; gRPC on loopback49000. The unit is enabled within the VM. A controlled service restart completed; health returned200 and anonymous user access401. Host reboot/autostart, backup recovery and pipeline recovery are not yet qualified.

The initial unit incorrectly treated the guest home suffix `.guest` as a username, producing217/USER. Actual identity was verified as UID501; the new version of the unit uses that UID. The complete retained journal includes the failed starts and correction. No pipeline ran during either state.

## Storage custody and refusal proof

Parent media `/Volumes/AIPEMedia1` has UUID `8A5FA18C-96EE-3D0E-85CB-26CEF0389E85`; it ignores POSIX ownership. Its existing global policy was preserved. A private AES-256 encrypted APFS sparsebundle, maximum128GiB, was created on it. Before creation, observed parent free538705260544 bytes exceeded the full image maximum137438953472 bytes plus the20-percent parent floor. This reserves the possible image growth, not merely its initial allocation.

The image mounts at `/Volumes/ZeoCI20260914`, APFS UUID `0CACC66A-796E-415E-9DA4-96EABE85136E`, with ownership enabled. Runtime CI directory `/Volumes/ZeoCI20260914/runtime-ci` is UID501 mode0700. Encryption secret custody is a mode0600 file inside the private mode0700 runtime root; no secret values are included in this packet.

The bootstrap instrument accepted the actual mount, refused a wrong UUID, refused the actually detached image without creating a fallback root, and accepted the same UUID after remount. Only the owned image was detached; parent media was untouched. This is real bootstrap refusal evidence, not yet an integrated Runtime workload-admission claim. The image remains mounted for the running control VM. Runtime admission must still bind these identities, account for scratch/recovery reserves and concurrent reservations, and prevent service startup on an absent mount. No candidate workload has been admitted here.

## Exact external prerequisites

Tailscale Funnel is disabled for the tailnet. Attempting the selected HTTPS8443 route returned an authenticated enable request at `https://login.tailscale.com/f/funnel?node=nE185K2BNX11CNTRL`. No existing Funnel route was overwritten. Proposed public URL is `https://mac-mini.tail29b7b0.ts.net:8443`; it is not yet claimed externally reachable. Operator tailnet authorization is required to enable this route.

Woodpecker's supported GitHub forge integration also requires an OAuth2 application client ID and secret, which are not configured. Register `ZEO Woodpecker matormini` with homepage `https://mac-mini.tail29b7b0.ts.net:8443` and callback `https://mac-mini.tail29b7b0.ts.net:8443/authorize`. The existing restricted check-publisher GitHub App remains separate. The official3.18 documentation explicitly specifies OAuth2 and warns that GitHub App user tokens are not refreshed correctly: https://woodpecker-ci.org/docs/administration/configuration/forges/github . Credential values must be placed in private local custody, never in an issue or chat. Principal cannot manufacture this provider authorization through SQLite writes or substitute publisher credentials.

Repository-admin access remains a later protected-cutover prerequisite; current Principal has push but no admin permission. No provider setting was changed. These external grants do not justify delaying source implementation or weakening checks.

## Remaining execution within the commission

Complete Runtime storage/resource admission and guarded startup; establish the supported OAuth session and repository webhook enrollment; configure a distinct isolated Linux agent; trace actual GitHub event to Woodpecker scheduling to exact-source evidence and the existing restricted publisher. Exercise failed, stale and unavailable-worker cases before claiming Increment1. Candidate jobs must never receive server OAuth credentials, agent-wide authority, receipt keys or publisher keys. Continue native parity, release/receiving and courier migration, enforced-freeze protected cutover, remaining billed scope and seven actual UTC days of acceptance. All100 acceptance cases remain NOT_RUN; these bootstrap observations are not promoted into pipeline acceptance.

This packet contains an explicit non-secret allowlist with byte/hash manifest. It does not copy the private runtime root, database, environment file or volume passphrase.
