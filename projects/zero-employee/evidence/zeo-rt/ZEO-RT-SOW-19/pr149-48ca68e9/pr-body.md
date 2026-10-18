R-31 amendment 3 (#729) defines the signed-log binding in R-31b, and says: "If #148's comparison is not implemented this way, a follow-up PR makes it so before re-pin 2." This is that PR.

**#148 against the definition (audited in ZEO-RT-SOW-19):**
1. **Log-proven digest matches the log.** Checked at extraction, but a reused build (deferred signing) was checked only against its own record. **Fixed:** a reused build is re-bound to its request's signed log (`selfdeploy.log_binding_lost` otherwise).
2. **Stripped equal except `__LINKEDIT` `vmsize`.** Already met.
3. **Parsed, not a fixed offset; any other difference refuses; only thin arm64.** Parsing and the length refusal were met, but **the CPU type wasn't checked**. **Fixed:** only a thin arm64 Mach-O with no `LC_CODE_SIGNATURE` is accepted. A universal (fat) file fails to parse. Each file's shape is checked before the byte comparison, so a refusal names the real cause.
4. **The deploy record carries both digests.** It didn't. **Fixed:** `Engine.Deploy` requires the log-proven digest and records it in `deploy.started`, `deploy.completed` and `result.json` (`log_proven_sha256`, next to the signed `sha256`). The builder returns it, and `zeo ci deploy` takes `--log-sha256`.
5. **Tests both ways.**
   - `TestSameExceptSignatureRefusesEveryOtherByte` flips **every** byte of a Mach-O fixture: all are refused except the 8 bytes of `vmsize`.
   - `TestSameExceptSignatureRefusesOtherShapes`: x86_64, fat, still-signed, different size.
   - `TestGenuineResignatureIsAccepted` builds a real Go program for darwin/arm64, ad-hoc re-signs it with `codesign --sign -` (a genuine re-signature), strips both, and accepts. A one-byte change in the real build is refused. It needs codesign, so it runs on macOS (it passed on matormini) and skips in the Linux gate.
   - `TestDeployRecordCarriesBothDigests`, and `TestHostBuilderRefusesWhenTheLogNoLongerMatches`.
   - A mutation that removes the arm64 check fails the shapes test.

On the host, `internal/selfdeploy`, `internal/localci`, `internal/delivery` and `cmd/zeo` pass, and `go vet ./...` is clean.

Qualification: isolated zeoci run PASSED on this exact head `48ca68e9`, 2026-09-23T20:33:44Z to 20:41:26Z. Request `ae86230c2a23bf9604e2abf1a418f1ba8ea211ed05604876deb2743f0eebab15`, plan `ci-review-48ca68e9-v1` (digest `ac4ebb08…`), base `a53c7767`, log digest `bb167cc0…`, retired receipt `54d211025e55c7ccd6e4e37dd4621cb98e157c20dcf707993f4c16bac8b3371d`. The run covered `internal/selfdeploy` ×5 under race, race tests of ten packages, darwin/arm64 cross-compiles, and `make verify GREEN`. It was pushed through `zeo publish` bound to that receipt.

Re-pin 2 builds from this PR's merge.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
