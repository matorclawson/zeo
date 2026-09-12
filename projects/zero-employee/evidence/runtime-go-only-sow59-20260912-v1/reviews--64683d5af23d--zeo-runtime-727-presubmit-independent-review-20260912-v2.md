**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

Independent review of the actual source727 presubmit packet finds no remaining concrete blocker within the stated finite signing scope. This revision closes F1 from the prior review and replaces its intentionally incomplete-template disposition with the actual bindings below. It is a source and inert-data review, not an execution receipt or Principal admission. No signing, credential access, candidate execution, mode promotion, package creation, install or service action occurred during this review.

## Exact reviewed execution inputs

| File | Bytes | SHA256 |
| --- | ---: | --- |
| `/tmp/zeo-runtime-727-package-presubmit-admission-20260912-v1.json` | 29810 | `bfd386a95783cfd9813e008cb1279cab75ee552ae25b6a19375a16a76534501e` |
| `/tmp/zeo-runtime-727-package-presubmit-supervisor-20260912-v1.rb` | 16915 | `dbf1c5280f71cc4fbae04d14beaa0f4d59b269625fba7d1dde9a32dc1aef2f20` |
| `/tmp/zeo-runtime-727-package-presubmit-outer-20260912-v1.json` | 1580 | `40ba0551964ab2ca5a8476b7382c58d5bf53d15533305358292fd5ea749860c4` |

The entire admission and outer invocation records were read. The complete preceding supervisor was read in revision1, and the complete final delta was read: only its truthful bound-header/admission path/hash and F1 correction changed. Exact source is `727ac7cb32e70bfea4220a7c90a38fa6f324ae2c`; version is 0.13.0, without an invented release tag. The outer specifies `/usr/bin/ruby`, SHA256 `4d57327e7abe67e1c3f84a0869f4239b3324a3d7ea20a70077450e688282fe4f`, one argument, fixed cwd, cleared environment, null stdin, exclusive0600 captures and one attempt. It is an invocation specification; Principal's actual launcher must implement those conditions. Reading the JSON does not itself enforce an outer invocation.

## F1 correction and meaningful control

The final runner tests the monotonic deadline before `waitpid2`. If a completed child is returned, it first stores the status and marks it reaped, then tests the deadline again before permitting success. This closes the expired-completion acceptance path while preventing cleanup from signaling a reaped leader.

Corrected template v4 SHA256 is `aee8669220abae76787c1cf2ecef078be7fdf801481889c33ff90c72f3960ec2`. The exact extracted-helper control was read in full: `/tmp/zeo-runtime-727-presubmit-deadline-control-20260912-v1.rb`, SHA256 `49667a3e60c7b6151c9e0595476af79325b9412fbcfbd6e30328b1743b361ba1`. It executes only `/usr/bin/true`, intercepts the clock observation immediately after an actual successful wait, and records signals. Existing result `/tmp/zeo-runtime-727-presubmit-deadline-control-execution-20260912-v1/result.json`, 1507 bytes, SHA256 `567e80573e82aa491a3c9febae6b0e4026542bb391c8c38486b76b34437bc903`, records at 20:48:04Z: within-deadline zero exit accepted; zero-exit completion observed at the deadline refused; no signals in either case. This is an actual narrow control supplied by tooling and independently read, not a fresh reviewer execution or broad signing/cleanup qualification.

## Independent source and artifact binding checks

A new inert reviewer instrument executed only regular data reads, hashes and trusted Git source reads. `/tmp/zeo-runtime-727-presubmit-independent-binding-check-20260912-v1.rb` is 5559 bytes, SHA256 `0868821f210549224b495068db6af937cfe6f85fa17142f9e3c8c753ecf4eeaf`. Its actual result `/tmp/zeo-runtime-727-presubmit-independent-binding-result-20260912-v1.json` is 4869 bytes, SHA256 `fe97305a4f870129a35955bbbbb34c3bc1c06b9e061e293dcb0381f94851d79b`. All checks passed:

- All 23 received regular bodies matched the exact packet/index hashes and lengths and were still owned0600. The sole separate alias was `sow-lint -> zeo`. No binary was executed.
- Receiving index SHA256 `949f7490ed9af0776b89fe3d9c05c3f7902cff3697c333b0a687fa6485042023` and result `8bc1a97c3947cb9f9ee83a2cc72fcc7cd42f2d091fdd75e11935c7cd24fa8f19` bind actual request `53545340f7441a44be52c82d7d6ccce10915e669548b5d7a9a8c8a0bf8e66d98`, source727 and received archive SHA256 `ff36c1f8f12edf3d740b0c9dfb9a186fbbd7fd2ef8001b69ea49741cd7e259e5`. Their complete textual records were read. This review does not replace Principal's separate full build-log/signature qualification.
- Fresh manifest SHA256 `a9effc95ef8311fa4aa620c9b7ed3b88487208eb54dca71bad9782fb8902ac21` binds all nine named binaries to source727, Darwin arm64, their hashes and metadata digests. All nine metadata files identify the same clean revision/platform. Actual helper SHA256 is `ccba832c2b6081d5e9ea5b5cc54740060e52de8544aba687522e628b5f443b59`; its mode remained0600.
- All 27 readback objects equal the independently enumerated verify/display/requirement argv and distinct output paths for the nine binaries. No substituted target, extra executable or reused capture path was found. All 13 pinned native tool path/digest/size observations and the Ruby interpreter hash matched.
- All four source-pins entries matched committed Git blob IDs, lengths and SHA256. The signer, release helper implementation and helper CLI are unchanged from the fully read earlier fdd source. The package stage remains the exact reviewed source727 prefix before notarization. The two script-copy targets/modes and source-free signer identity agree with the packet.
- The signing root and outer capture paths were absent at review time. The runner itself repeats freshness and input binding checks before effects; this observation is not a reservation of those paths.

## Finite effect and evidence contract

The admitted scope, if Principal invokes these exact bytes, is one source-free stage creating nine fresh Developer ID Application signed copies and one Developer ID Installer signed presubmit package, followed by 27 fixed native code-signature readbacks. Received runtime/companion payload binaries are never launched. The qualified release helper alone receives executable mode for selected validation/copy/record commands. The runner's `candidate_executed:false` is read with this explicit helper exception, never as a claim that no Go helper runs.

The stage uses exact namespace, Application leaf fingerprint, team, manifest source, and Installer leaf SHA256; no new identities, key export/unlock, broad entitlements, credential fallback or automatic retry are introduced. Source-free Git provenance stays truthfully `unknown`, with adjacent exact script pins. Per-command signing records must bind original and signed hashes, source727, identifier, team and leaf; final native DR, timestamp, hardened-runtime and CDHash readbacks must agree. Payload names are the nine admitted commands plus the sole relative alias; staged payload bytes must equal signed copies, OUT must be0700, and all four payload directories0755.

The one600-second native budget includes the stage plus all27 checks and now refuses completion observed at/after the deadline. Pre/post trusted data hashing/fsync remain outside that clock. Two-MiB capture limits and polled redirected-log thresholds are distinct from the hard128-MiB child regular-file limit. Owned unreaped-process-group cleanup remains as reviewed in revision1. No generic guarantee against an arbitrary hostile same-UID/root actor is asserted; private ownership, trusted OS tools and cooperating processes remain the established trust scope.

The final package check establishes a regular bounded xar-format file and its digest; the original producer verifies Installer signature/leaf and expected path listing. It deliberately does not claim decoded payload bytes/BOM modes/ownership. `decoded_payload_verified:false`, `notarized:false` and `installed:false` remain mandatory truthful result limits. The separately owned decoder/BOM phase, notarization/stapling/receiving proof and any eventual installer acceptance are still outstanding. This review does not grant Swift DMG acceptance, runtime activation, stable release or G20.

Prior review remains immutable at `/tmp/zeo-runtime-727-presubmit-independent-review-20260912-v1.md`, SHA256 `efe19122077446c97268e268ccb7b706a601ca6f28ac184de07c9be21443ae8c`. F1 is corrected in the exact final runner above. No other concrete source blocker was established in this bounded final review. Principal retains execution admission and actual complete-result review.
