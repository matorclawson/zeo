**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING — intermediate evidence, final acceptance outstanding

# Go migration acceptance evidence

This record maps the accepted proposal's G01–G21 to measured evidence and remaining work. It describes integration through `9c04e10`, not a release. The canonical proposal is org PR689, accepted through elders issue688; org PR690 carries implementation reports. Product history and predecessor staffing obligations remain preserved. No product publication or live consumer switch has occurred.

| Case | Evidence at this checkpoint | Work still required |
| --- | --- | --- |
| G01 | Source inventory names all190 Python sources, three disguised programs and108 consumer views; Go owners and tests are mapped. | Resolve every invariant and consumer disposition; inventory alone is insufficient. |
| G02 | Prevention gate is mandatory in `make verify`. | Legacy files intentionally remain until replacement and archive proof; final zero-source result is not claimed. |
| G03 | Isolated repositorycheck tests exercise source, shebang, inline invocation, workflow, archive, links and filename disguises; selected package pass at a673d0a. | Final-source rerun and review of scanner limits. |
| G04 | Release workflow inspects generated platform archives using the Go checker. Portable build request87a025b743b2f8449ca43391a7e2c584dc0f1e87b77f17e7bf909ed349abdc46 is running. | Completed results, native application payloads and final-source artifacts. |
| G05 | Go entry points and embedded resources compile in isolated tests. | Actual clean received installation with no interpreter, package manager or source checkout. |
| G06 | Go Makefile, hooks, helpers and workflows are wired. Hook diagnostic repair passed selected tests. | Final full gate, new CI image/controller qualification, installed enforcement and native gates. |
| G07 | CLI/MCP use Go domain APIs; cmd/zeo tests passed at31f3eaa. Human corpus views and actual version banners restored. | Full command/caller matrix and actual received MCP client execution. |
| G08 | Frozen reference captured266 lint outcomes. Required Go comparison at e261804 exposed ten mismatches across five inputs. | Repair zero/false status normalization, pre-schema freeze default, requested-by lookup and empty frontmatter; rerun unchanged reference. Duplicate keys and unterminated frontmatter are narrowly documented safety corrections. |
| G09 | Relay tests and real CLI bridge tests pass; tolerant read and strict authority paths are separate. | Final-source adversarial coverage and complete retired-invariant accounting. |
| G10 | Authority, binding, lease and resource tests exist and passed prior isolated suites. Shared project projection now uses principal.lock and snapshot comparison. | Final-source race/full gate and installed transition. |
| G11 | Cross-process relay contention and recovery tests pass in selected suites. | Recovery review still identifies stale snapshot after old-writer resumption and ancestor exchange during mutation; repairs and independent review are required. |
| G12 | Console source aliases select one Go executable; actual Go relay resolves projected bytes. | Installed local aliases, operating installation and production/canary callers remain unchanged. |
| G13 | Real five-step project-path console rehearsal passed at31f3eaa with tmux and candidate CLI. | A review found the surviving process assertion relied on saved state; strengthen live verification and rerun. Actual native writer interruption and independently authorized offline recovery remain unqualified. |
| G14 | All155 captured tooling cases matched:67 tokenizer,28 receipt and60 cost cases. Neutral fixture and immutable hash now run unconditionally in ordinary Go tests. | Verify final-source import and complete resource-estimate contracts beyond this bounded corpus. |
| G15 | Resources are embedded or manifested and package tests pass. | Received install/scaffold tests, tamper controls and artifact closure. |
| G16 | Swift app support helpers migrated to Go/Swift and Go helper tests pass. | Approved isolated native build/test, app integration, packaging and required Operator perceptual checks. |
| G17 | Complete original748-commit history bundle staged and verified locally, source a3ce04bf. | Destination creation/access, private transfer, independent clone/ref/content comparison, archival and GitHub state readback. |
| G18 | Intermediate source/plan-bound signed receipts are retained. | Final exact-SHA `make verify`, independent review and trusted publication receipt. |
| G19 | Source hooks use Go and refuse missing or unauthorized enforcement; negative tests exist. | Real installed provider and repository enforcement after cutover, including missing/tampered/compatible positive controls. |
| G20 | Versioned macOS/Linux distribution and isolated qualification workflows are implemented. | Actual separately received release packages, signing/notarization/Gatekeeper where applicable, service/CLI/MCP and upgrade/interruption proofs. Builder tests cannot substitute. |
| G21 | Archiveaudit1.1.0 inspected748 raw commits and3336 blobs, including metadata. Report has139 redacted findings, status review_required. | Findings disposition, exact transferred refs/content binding, independent destination verification; no universal secret-absence claim. |

## Immutable evidence pointers

Receipts live under the private migration root's `local-ci/requests/<id>/receipt.json` with corresponding complete `output.log`. They are retained under their original source and plan, never relabeled as later verification.

* Reference request `8da17f0bc1b3410b8e0c282ae2d1efd53831204d434e119aa6d2a5de825f2f7f`: PASSED, source77ca47d, log SHA256 `2506e8722f3714299bccca5df858a621439990c97591ad05865ce02d57c8bb33`. Tooling fixture SHA256 `87122dc0c3b46292e89a3d9e03aebff68f635668acb339daef6d2e7f1472fa7d`; lint fixture SHA256 `cd081fdfc89afd9e3fbef3f5d29e28684c8d9c89587fe3b62506b418042e3305`. Capturing lint outputs does not mean Go matched them.
* Lint comparison request `b3eae1607887a0fd9452893d931845cdf15b3be08a27575cdc31711595d3c47f`: FAILED, sourcee261804, log SHA256 `e90264334fbea1e6d515d844859747415a25a98e0aad08ce65b1552a38d27098`. Expected results remain unchanged.
* Console request `77960c41f2ec541baabaf80369484a097531a7cab12dd94857a456ab8696c2a6`: PASSED as implemented, source31f3eaa, log SHA256 `2544c83263c82aeba3a2be26bea0932ff40bd8cdba13b9897216bf9c56f992bc`. Live-survivor assertion gap prevents treating this as complete G13 proof.
* History request `3e567f48bb1ce54786cc0b5b80a232fc39b3fb8e65ab20eb70b0b93cb400712b`: PASSED inspection execution, sourcea673d0a; scanner exit3 explicitly means review required. Report SHA256 `794617ab098944f8969b32c9bf148cc7ddac02233589400f9f567524781fe951`; content manifest SHA256 `38f2ade15d5b613c767dc06458bbd8994e560a74519ca77b16ae1900f62a1c34`.

The archive permission request remains pending. Authenticated principal access cannot create the requested repository for its owner. No alternate owner, destructive filtering, source deletion or trust bypass is inferred from elapsed time.
