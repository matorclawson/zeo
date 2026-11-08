sow: dt-animated-comics-SOW-01

An owner could freeze a native tool closure against Node's original path, then ordinary Darwin session pinning would relocate the executable at Start. This change prepares the verified copy first, exposes its final path for owner binding/closure construction, and consumes an opaque one-use identity in the existing session lifecycle without relocating it again.

Source: `7afc03ee32e56008d88e72baaf8675c2c51c95d8`, tree `2856cf6058b44de0bda3e3aa7ee739cc88628ac8`, base `2761d89e82947289895323e9e824ba9f214c75af`. Delegations: Architect `ans_cd3436515538f6b6` for prepared pin/start and lookup custody; `ans_80ff71fc618cb2bd` for the exact shared-space test fixture amendment. DCO-signed commits. Receiving maintainer: Pomar; carrier: zeoarchitect's listed prefix, unchanged source SHA, following PR155's authorised route.

Exact path allowlist was prepared before the first source push and amended before push under the second delegation:

- `internal/seatterm/exec_darwin.go`
- `internal/seatterm/host.go`
- `internal/seatterm/session.go`
- `internal/seatterm/prepared_darwin_test.go`
- `docs/walking85-prepared-executable-integration.md`
- `internal/manager/classes_test.go`
- `internal/manager/result_test.go`
- `internal/manager/drain_test.go`

The prepared object freezes executable inode/size/bytes, final location and the owner's complete required lookup policy. Prepared Create copies argv/environment before journaling, so verification and Start use one invocation. Actual per-invocation PATH lookup must reach each selected canonical pinned executable; node/npm shadows beside Git, changed bytes and malformed PATH refuse. No global PATH mutation is used. The handle is unforgeable through JSON and copies share one consumption state. Existing ordinary entry-point behavior, including expected-pin/original-install-path refusal, stays unchanged; the new route still requires the exact nonempty expected pin.

Known Start failures and session Wait/process-group teardown clean the owned preparation. Replaced staging entries are retained with a cleanup error, rather than deleting a new occupant. This uses the existing lifetime and its known process-group boundary; escaped sessions remain outside it. The handle is in-process, not a durable original fence, authenticated admission, resource lease or whole-job cleanup proof. The adopting custodian retains those requirements and crash/unknown-start recovery.

The three manager TEST paths remove ambient live-disk dependence from two healthy-behavior fixtures that already model host CPU/memory. They inject a healthy **shared** Space through the existing callback before Open. A new full-shared-space negative must still receive the unchanged production fill-floor refusal. Every other signing-fixture caller keeps its existing default. No production capacity/security file or Product harness changes.

Validation ran on **eng-uk-0006**, nice10, fresh load1=6.1626 with no other Pomar run. The bounded job ran16:57:21Z–17:08:29Z; all stages EXIT0 at exact H with clean source before/after:

- Prepared/ordinary pinning controls, including a native child's observed final executable path, single-use/concurrent claims, replay, replaced inode, failed Start, aliases/JSON and explicit lookup refusal: [log](https://github.com/matorclawson/org-zeroemployeeorg/blob/ec9c745d50ccc020d736eff12385970c44ea5f61/projects/dt-animationstudio/sow/dt-animated-comics/evidence/pomar-native-adapter-20261026/prepared7af-prepared-controls.log), SHA256 `21199dffbd458934b587bfbf564730242f5f5bf47b44aff1d5b790782f43d5ee`.
- Healthy class/drain and full-shared-floor refusal controls: [log](https://github.com/matorclawson/org-zeroemployeeorg/blob/ec9c745d50ccc020d736eff12385970c44ea5f61/projects/dt-animationstudio/sow/dt-animated-comics/evidence/pomar-native-adapter-20261026/prepared7af-fixture-controls.log), SHA256 `f0212002cfc08388919da5fd3f5114b46524c02738afa1ee62780816cce23486`.
- Full `make verify`: [log](https://github.com/matorclawson/org-zeroemployeeorg/blob/ec9c745d50ccc020d736eff12385970c44ea5f61/projects/dt-animationstudio/sow/dt-animated-comics/evidence/pomar-native-adapter-20261026/prepared7af-full-verify.log), SHA256 `3fac52ffdb70f896cf5e686fec2e758d8e467a66a03c1a58e24306fcf0eee9f9`.
- Normal repaired pre-push hook running full `make verify` again, then exact source push: [log](https://github.com/matorclawson/org-zeroemployeeorg/blob/ec9c745d50ccc020d736eff12385970c44ea5f61/projects/dt-animationstudio/sow/dt-animated-comics/evidence/pomar-native-adapter-20261026/prepared7af-normal-push.log), SHA256 `3f3bbe83d457c27938b7b2f10037fc7d34191b17c610805535d56d93899540d8`.

[Whole receipt](https://github.com/matorclawson/org-zeroemployeeorg/blob/ec9c745d50ccc020d736eff12385970c44ea5f61/projects/dt-animationstudio/sow/dt-animated-comics/evidence/pomar-native-adapter-20261026/prepared7af-receipt.json). All Go race packages, static shim, locked clean Swift build/87tests and entitlement signing passed. Generic contributor hygiene only; the private denylist was not supplied. No mutation score claimed. Source fork ref was independently read back at exact H. Go packages were serial and pinned modules reused from cache; no new dependency/tool. Total owned post-run storage is2.65GiB under the20GiB limit. Scheduler grant/start and terminal release are recorded.

Native adoption must supply an explicit PATH reaching **all** selected lookup roles; a newly staged Node directory alone does not supply npm. The owner must freeze/qualify that final PATH, canonical npm lookup aliases, native package closure, target-UID access and actual request identity. The merged invocation-DATA mapper is not silently changed by this PR. Original platform-binary/resource-relative limits remain; no generic relocation compatibility is asserted.

No service install, deployment, enrolled native profile, new controller or Walking85 original occurred. The fixed engine c7 harness still requires actual52-original plus195-stanceSVG execution and complete motion review after owner adoption. Source gate success, this carrier PR and prior Council318 do not establish native acceptance; this exact new head needs fresh Council review and the Architect signature.
