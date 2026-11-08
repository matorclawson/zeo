# Pomar v0.1.0-rc.1 candidate

sow: pomar-SOW-87

**Built and locally qualified; ready for artifact review. Not published, independently installed or adopted as the permanent service.** One source candidate:21a901675a6fc3ffcf0a07e0b709f696f9e744eb (tree37497155fdefd4c5744aa3cf52a4f3270b65ec2c), including qualified finalizer146 and diagnostic148. Installed-base f2a is retained evidence only. PR149 is test-only and is not an adoption dependency absent a production defect.

## Actual artifacts and qualification

The four actual files are in `/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/release-21a-v0.1.0-rc.1/`; ARTIFACTS.json gives their complete lengths/hashes. Archive SHA256 **672a778dd83e611d258f6530fa95097b8d98528ac40abed785c925cb57913b18**. release.json binds every one of21 bundled files; archive contains exactly22 regular members including that manifest. No tag or GitHub release exists. Files are available on ENG-UK; a supported reviewed publication/download route is still needed for independent receipt. This records real bytes, not a promised build.

Direct executions: full exact committed-source normal make verify PASS518.042s, all Go race and75Swift; optimized fixed release builder PASS260.712s; own-prefix archive/install smoke PASS2.868s. Each retained native original exited0, released its claim, confirmed quiescence/no survivors and unchanged source. Raw logs and controller results are adjacent. Optimized Swift/strip reported missing remapped debug-PCM warnings; packaging nevertheless passed binary-format/path checks and strict helper signature/entitlement checks. No warning is treated as independent cross-host acceptance.

Actual installer checks: SHA256SUMS, every member/mode/length/hash, fresh private prefix, version/source output, machine-readable help, repeat identical install, refusal of changed manifest and internally consistent conflicting same-version bytes, atomic version upgrade/rollback selection, restored candidate selection, explicit-socket doctor and capacity read. Permanent manager/helper/shim/install-record hashes stayed unchanged. The rollback check used an explicitly named manifest-only selection fixture with identical candidate executables; it proves installer selection mechanics, not availability of a prior published release or manager data rollback. Test-only fixture is not another upgrade candidate.

## User installation procedure

After a designated publisher supplies the reviewed four files at an immutable versioned URL, independently retain their expected SHA256 values from ARTIFACTS.json. Check `SHA256SUMS` itself against that independent binding, then check the archive and installer. Review install.sh before running it. For an already downloaded/extracted archive, use its actual bundled interface:

```sh
shasum -a 256 -c SHA256SUMS
tar -xzf pomar-v0.1.0-rc.1-darwin-arm64.tar.gz
./pomar-v0.1.0-rc.1-darwin-arm64/bin/pomar install \
  -bundle "$PWD/pomar-v0.1.0-rc.1-darwin-arm64" \
  -prefix "$HOME/.local/share/pomar"
"$HOME/.local/share/pomar/current/bin/pomar" version
"$HOME/.local/share/pomar/current/bin/pomar" doctor -json -socket OWNER_SUPPLIED_SOCKET
```

Use an approved private prefix with no writable or symlink ancestors. The resulting CLI should print `pomar v0.1.0-rc.1 (source 21a901675a6fc3ffcf0a07e0b709f696f9e744eb)`. Doctor should identify the client, both bundled tools and the supplied manager; a permission refusal requires owner resolution. Do not use sudo or start a server merely to prove installation. Publication of these assets and independent installation/use remain open obligations. Developer ID/notarization is not supplied; do not disable Gatekeeper or remove quarantine to force acceptance.

A user-tools rollback selects an existing retained version with its bundled `pomar install -bundle RETAINED_BUNDLE -prefix PREFIX`; it changes future CLI selection only. No prior released version is claimed here. Repeating this candidate install is supported and was exercised.

## Service upgrade: held

This packet releases **no administrator run command**. Installed manager/helper remain internally signed2195; new distribution helper is ad-hoc signed. Target service signatures, exact privileged CLI and retained protected grant binding are not yet supplied. Public installed certificate leaf SHA1 was observed as093e02c58091461dddc1320ec7f163b9854590b9; it is metadata, not authority to use a key. READ_PERMISSION_DENIED on the protected caller grant is retained in RETAINED-FILE-BINDINGS.json; no alternate access attempted.

ADOPTION-COMPATIBILITY.md establishes the startup migration barrier: new manager writes table/v2, old2195 refuses it; the current two-binary upgrade rollback does not restore manager table state. An automatic binary downgrade after startup is therefore not a usable rollback. Architect request msg-pomar-resume23-release-signing-v2-rollback-binding seeks the existing internal signer and an explicit reviewed forward-repair or schema-aware recovery disposition. Preserve all UNKNOWN/history/original-key/completion/closure evidence; no table conversion, stale snapshot restoration or ad-hoc signing fallback is authorized by this note.

Next receiving sequence: Architect/Council inspect exact candidate artifacts and migration disposition; designated publisher supplies immutable download; independent consumer installs/uses the user tools. Separately produce internally signed service payload and completed manifest with protected administrator bindings, review ready stage/check/apply/hold/rollback disposition, then administrator adoption. After adoption, separately accept recovery of a completed original after induced interruption without re-execution, and one fresh pinned locked npm diagnostic. Informative npm failure is acceptable. None of those later outcomes follows from source or installer tests.
