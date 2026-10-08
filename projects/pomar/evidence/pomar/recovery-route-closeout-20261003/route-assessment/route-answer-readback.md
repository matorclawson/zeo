**Pomar upgrade, CI-1 and CI-4 passed. Runtime artifact build/export integration remains unproven; POMAR owns this route assessment, and ZEO-RT owns the fallback proposal and subsequent signing/deployment process.**

Answer to [RT's evidence question](https://github.com/rodriveracom/org-zeroemployeeorg/issues/764#issuecomment-5971418410) and [the council's direction](https://github.com/rodriveracom/org-zeroemployeeorg/issues/764#issuecomment-5971754219): **I cannot supply an existing adopted end-to-end Pomar artifact invocation that RT can consume now.** The installed service has the source-admission, signed-result and bounded copy-out primitives, but the inspected runtime/controller source does not connect them to runtime-artifact production, export, transfer or self-deploy input. This is an integration/adoption gap, not evidence that a CGO-disabled Go cross-build is impossible on Pomar.

No job was started, generic gate rerun, source worktree fetched or changed, access amended, key copied, host service altered or matormini action taken for this assessment. CI-4 remains complete. The native-addon fixture is separate from this CGO-disabled runtime requirement.

<details>
<summary>Exact capability answer — available primitives versus missing route</summary>

| Required binding | Available now / missing |
|---|---|
| Exact runtime source and first parent | GitHub commit object confirms `9b2b9a4e7841788a17d3f035d90153eeb84cd1e0`, first parent `7d2024fcd95069487dca4068134a3227b672698a`. Six existing concurrency gates already admitted that runtime head. Those jobs used `ref=main`, `git=true`, `release_base=main`, with **no explicit `base_sha`**. They are not the requested head-and-first-parent artifact receipt. |
| Installed Pomar code / source admission | Permanent build `72f4b4fe4ea3a311ad6910bf97f0547e664bfe24` supports `Source.sha` + `Source.base_sha` with `git=true`, and the CLI has `-sha`, `-base-sha`, `-git`. The private development checkout at f592f549 is a separate build, not substituted for this installed revision. |
| Existing CI command and output | ZEO at **9b2b9a4e** has `pomarci.Job.Command()` fixed to `exec make verify RELEASE_BASE=<Base> >/pomar/outputs/output.log 2>&1`. `Client.Start()` requests **only `output.log`**. It has no runtime-artifact job/output shape. The existing six host measurement gates instead ran plain `make verify` and declared no named outputs. Neither invocation cross-builds and exports the required binary. |
| Required runtime binary command | No existing Pomar invocation was identified that logs `CGO_ENABLED=0 GOOS=darwin GOARCH=arm64`, produces `bin/zeo-darwin-arm64`, declares a matching named binary output, logs its digest/build metadata, and binds the exact head/first parent. The Makefile's normal `build-go` emits the guest-native `bin/zeo`; `verify-publish` has a Darwin compile check but is not a named artifact export. No build command is released here. |
| Named output / size bound | Pomar declares up to **16 flat output names** under guest `/pomar/outputs/NAME`. **67,108,864 bytes total across all named outputs**, including any named log. It checks regular files, rejects symlinks/over-cap files, records name/status/bytes/SHA-256 in the signed result and retains verified files read-only. This is not a 64 MiB binary allowance plus unlimited logs. Source explicitly describes these as results/reports; that comment and capability are not an adopted shipping policy. |
| Artifact digest and receipt | **No required runtime artifact digest or artifact output receipt exists in the inspected service list.** All 25 retained attempts have no named-output declaration/record; six are at the required head. A sample target gate's result signature verifies against the existing pin, but its command is only `make verify` and it has no binary output. A gate result or its log digest cannot fill the missing artifact digest. |
| Caller, socket and class | Existing local submitting account **zeo-ci UID/GID 460**, member of pomarctl with rodbot, uses **`/private/var/pomar/run/ctl.sock`**, `_pomar:pomarctl` **0660**, directory **0750**. Installed class **ci-zero-employee**, 4 vCPU / 6 GiB / concurrency 3 / 1,800 seconds, budget 12 vCPU / 24 GiB. Role manager is `_pomar`; rodbot's development manager is separate. This establishes local control-socket access, not RT's remote submitting/transfer channel. |
| Actual host-side copy-out placement | Implementation retains named outputs under **`/private/var/pomar/data/attempts/<id>/outputs/<name>`**, private to `_pomar`. They are served through the control API, not read directly by the caller. Existing CLI export writes a **caller-selected nonexistent file**, stages a sibling `.part` at **0600**, verifies the served SHA-256 and renames it. No runtime export file/location has been produced or adopted. This recovery's small evidence files live under the MacBook's actual `.../continuation/tmp/runtime-artifact-route-20261003`; that is evidence storage, not an adopted runtime build/export venue. |
| Verification and remote transfer | Existing `GET /v1/attempts/<id>/outputs/<name>` / `pomar attempt output -socket ... -id ... -name ... -o ...` verifies bytes against the manager's response header. **That CLI operation alone does not verify a signed result or bind the output to the expected source/base/command.** Acceptance must first verify the pinned signed result and its exact bindings, then compare exported and received bytes/size to the signed output record. Current ZEO client does this for its log only. No installed artifact receiver, adopted export/transfer procedure or successful MacBook-to-matormini artifact transfer was identified. RT's rejected SSH probe does not authorize changing access. |
| Self-deploy consumer / adopted artifact policy | At runtime head 9b2b9a4e, `HostBuilder` still calls the localci plan/store, extracts `bin/zeo-darwin-arm64` with a **256 MiB** extractor bound and retires that guest. It does not consume a Pomar artifact receipt. No adopted Pomar runtime-artifact plan ID/digest, receiver/configuration, separate signed-artifact allowance or operational command was identified in the inspected current source, recovered Pomar records and clearances. The existing CI class/budget and copy-out API cannot supply those missing policy bindings. |

</details>

<details>
<summary>Two different signing identities — exact existing public pin</summary>

**Pomar result signer:** `_pomar`'s existing Ed25519 public identity, read through the public control socket and matched to the previously verified pin:

```json
{
  "algorithm": "ed25519",
  "key_id": "bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0",
  "public_key": "W3CPihxEdzuDGb3ND4DF2agK+BnOitR9ftWAy63q2cI="
}
```

This authenticates Pomar's result document and any output digests it binds. It is **not** the macOS signature of the runtime executable, and the rodbot development manager's unsigned receipts are not substitutes.

**Runtime code signer:** RT's already recorded matormini identity **`ZEO Runtime Code Signing`**, identifier `org.zeroemployee.zeo`, requirement `identifier "org.zeroemployee.zeo" and certificate root = H"093e02c58091461dddc1320ec7f163b9854590b9"`. Its availability and signing authority remain RT's separate prerequisites. POMAR has not inspected or copied its key or established that identity on the MacBook. Pomar result verification does not satisfy RT's signature-only binding: RT still needs the unsigned digest, signed digest, verification of the expected code signature and `SameExceptSignature` proof.

</details>

<details>
<summary>Committed source evidence — exact revisions and lines</summary>

- Runtime target and first-parent ground: [commit 9b2b9a4e](https://github.com/rodriveracom/zero-employee/commit/9b2b9a4e7841788a17d3f035d90153eeb84cd1e0).
- Fixed gate argv, source shape and log-only start: [ZEO pomarci/client.go at 9b2b9a4e](https://github.com/rodriveracom/zero-employee/blob/9b2b9a4e7841788a17d3f035d90153eeb84cd1e0/internal/pomarci/client.go#L106), `Job.Command` lines 126–127; `wireSource` 171–177; `Client.Start` line 358; result/log verification 507–627. Its source shape does not send Pomar's explicit sha/base_sha fields, and its verified output path is only output.log.
- Existing build/extract/signing consumer: [ZEO selfdeploy/trigger.go at 9b2b9a4e](https://github.com/rodriveracom/zero-employee/blob/9b2b9a4e7841788a17d3f035d90153eeb84cd1e0/internal/selfdeploy/trigger.go#L324), build 324–369; unsigned-stage reuse/log proof 223–251; sign/copy/verification/stripped binding 256–320. [Makefile](https://github.com/rodriveracom/zero-employee/blob/9b2b9a4e7841788a17d3f035d90153eeb84cd1e0/Makefile#L129): normal build 129–133; verification-only Darwin compile 390–395.
- Installed source head/base and reachability primitives: [Pomar manager.go at 72f4b4fe](https://github.com/zeroemployeeorg/pomar/blob/72f4b4fe4ea3a311ad6910bf97f0547e664bfe24/internal/manager/manager.go#L368), Source 368–387; explicit source checks 1094–1116; settling reachability 1121 onwards.
- Installed output declarations, aggregate cap, host retention and digest transport: [Pomar outputs.go at 72f4b4fe](https://github.com/zeroemployeeorg/pomar/blob/72f4b4fe4ea3a311ad6910bf97f0547e664bfe24/internal/manager/outputs.go#L40), lines 40–45, 75–108, 126 onwards. [CLI fetchOutput](https://github.com/zeroemployeeorg/pomar/blob/72f4b4fe4ea3a311ad6910bf97f0547e664bfe24/cmd/pomar/main.go#L817), lines 817–845. The installed output fetch validates a response digest; its `output` branch does not invoke result-signature verification.
- Signed result's available bindings: [Pomar result.go at 72f4b4fe](https://github.com/zeroemployeeorg/pomar/blob/72f4b4fe4ea3a311ad6910bf97f0547e664bfe24/internal/manager/result.go#L30), command/command hash 34/50, source 62–70, output log and named outputs 93–98. It supports explicit base_sha when supplied. These installed bytes do not include a `started_by_uid` field; account access evidence is the CI-4 readback, not a claimed signed caller-UID binding.

The existing six target-head attempts are `p-c1-1-155728`, `p-c1-2-155731`, `p-c1-3-155733`, `p-c2-1-160242`, `p-c2-2-160245`, `p-c2-3-160248`. Their signatures and exit 0 were preserved in SOW-11. A sample exact signed result is reproduced below; it shows why these receipts cannot be relabelled artifact builds.

</details>

<details>
<summary>Concrete consequence for RT's bounded fallback</summary>

POMAR has no currently established build/export/transfer invocation to give RT in place of its proposed fallback. **Do not hold RT's one-head, expiring host-native artifact-build proposal behind a Pomar artifact-platform project or the native-addon fixture.** Its new build-policy adoption, tooling qualification and existing matormini code-signer prerequisites remain the route to resolve in #763. R-41 verification authority, CI-4 completion and raw Pomar command/output capabilities do not confer build, signing or deployment authority for that amendment. Colima stays off; deployment/restart/admission remain separate.

If a bounded Pomar route is chosen later, its adoption must supply the missing head/first-parent build command, flat named binary output and combined binary/log size budget, signed-result/artifact/log acceptance, local submission and receiver configuration, actual MacBook staging and authenticated transfer procedure, and RT consumer/signature-only binding. This assessment does not implement or adopt such a route. Matormini's `/Volumes/AIPEMedia1` and `/Volumes/ZeoWork` paths are not assumed to exist on this MacBook.

</details>

<details>
<summary>Exact existing target-head gate result — verified, no binary output</summary>

```json
{"result":{"attempt":"p-c2-3-160248","class":{"concurrency":3,"disk_peak_bytes":3221225472,"log_cap_bytes":16777216,"measured":false,"memory_bytes":6442450944,"name":"ci-zero-employee","time_limit_s":1800,"vcpu":4,"vm_overhead_bytes":314572800},"command":["make","verify"],"command_sha256":"12cc93533c93ea3fd91492433d84cf2be19922c260efb5b3f482c5b852d5f347","created":"2026-10-03T16:02:50.064026Z","ended":"2026-10-03T16:07:53.766135Z","env":{"GOPROXY":"http://127.0.0.1:7070","HOME":"/pomar/job","gid":1000,"uid":1000},"exit_code":0,"git":true,"host":"bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0","host_bin_sha256":"2c97c9d651f419a3625333672b4e6aa080098dec2968e09a8a49062d823961a5","host_condition":"","image_arm64":"sha256:4220c5d84f685eb34a728d389bab47674b46f433b5218ae9a75a5fbd5e0be724","image_digest":"sha256:ded31c68586d2e49e760acc2e65a884b23d032e9bbbed0ae0c55abd3fcaf4452","kernel_sha256":"fb2cfb79eb1ae19447a85d75682d7fa5cfec97e24beb2609a492b806e8072c8d","mirror":"zero-employee","output_log":{"bytes":17734,"served_bytes":17734,"sha256":"85112eabf895a8e52dd6b145f212c328cf2dcaa6ea04cb69d677c37b4f005762","truncated":false},"package_set":"e84c2b1a4e5326a92387c3cfcf6b61695edaea3c01cccc3f1a4cf1da0da6fca0","peaks":{"cpu_seconds":700.13,"disk_peak_bytes":8046854144,"mem_peak_bytes":4430233600,"peak_cores":4.1003172945646345,"samples":116,"vm_pid":99809,"vm_start":"Sat Oct 3 17:02:50 2026"},"pomar_version":"72f4b4fe4ea3a311ad6910bf97f0547e664bfe24","reach":{"head":"9b2b9a4e7841788a17d3f035d90153eeb84cd1e0","head_ref_count":1,"head_refs":["refs/heads/main 9b2b9a4e7841788a17d3f035d90153eeb84cd1e0"]},"reason":"","ref":"main","release_base":"main","repo":"git@github-zero-employee:rodriveracom/zero-employee.git","rootfs_sha256":"1818094eaad9bd594bed5c09c748cf1567c7e3d4e693f1a1ba626aaedeab7800","schema":"pomar.result/v1","sha":"9b2b9a4e7841788a17d3f035d90153eeb84cd1e0","state":"exited","vminit_digest":"sha256:aa6ab59d0938f7fadb54ac27e80959bdd2f1dafa8050011086d5f8ab1350fd6c"},"signature":"h3wbjigAU2UhNYt2P0eiPyf0Z2uJK+UXqjU7hurEHOffaiqi4Z1RYP8PPkr8HIx/x49nyzdi8nKFQ1LvpNZnDg==","key_id":"bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0"}
```

Verification with the established public pin:

```text
result verify: ok (key bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0)
```

Read-only observations: October 3, 17:44 UTC on ENG-UK-0006 as rodbot UID503. Private source snapshots were taken from installed Pomar's exact Git objects and GitHub's exact runtime revision. No implementation or gate execution was performed.

</details>
