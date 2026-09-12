Created: 2026-09-12 · Last-updated: 2026-09-12 · Status: FINDING

# Independent review of the finite 407 Darwin signing packet v1

Scope: source and invocation review commissioned by the runtime Principal. This review covers one fresh standalone runtime signing copy, the unchanged v5 signer, the separately qualified 8b helper, and the specified native readbacks. It does not authorize execution, grade native results, or establish installation or migration completion. No candidate execution, chmod, signing, credentials inspection, source mutation or remote action occurred in this review.

Verdict: no concrete source or binding blocker found in the final v2 packet. It is ready for the Principal to admit a concrete bounded invocation. The stated 180-second owned-process-group deadline is a requirement in the packet; this review has not inspected a supervisor implementation and does not certify that the deadline has already been wired.

## Exact reviewed bytes

- Packet: /tmp/zeo-runtime-407-signing-admission-20260912-v2.json; SHA256 b75ce40b17d2ffd8a38ae2dcd939b656e07a95d3b0f0c1b9e9f18cd62f50af3e.
- Source assessment: /tmp/zeo-runtime-407-signing-source-assessment-20260912-v1.md; SHA256 cfec7051d02c275786e32ae212f62aa039cf9730b2a84d6825edd0089bb6afd9.
- Unchanged signer review copy: /tmp/zeo-runtime-407-admitted-signer-source-20260912-v1.sh; SHA256 32ec2be417cc14311a15989dc564257d5bb4bee28951364d4bcc19cb62834fa8; original Git blob 71e58f15beb15639d66cf3a7d6ac35814844c357, identical at sources 8b9363f6231857e5f34a93dc0a038364e2ec2692 and 407d7a757454fee1c608723a26c8783a1247620d.
- Helper source reviewed at immutable 8b9363f6231857e5f34a93dc0a038364e2ec2692: cmd/zeo-release-support/main.go blob 63df65bb15224ddee5f04abe08a7be2d6ee247f4, SHA256 2b19cae7ae6d13ddec694225f3f6186c4902710643bab41a905b542571f870f0; internal/releasesupport/release.go blob 811a19fbb5706d851605f4e6a858a44a9c58495f, SHA256 0bbd4ced5764bafc72f4ad93905451b07ea22b7344f547cdb9d6dbf9da833e84.

The full v5 source, relevant immutable helper closure, standalone signing procedure in runtime release distribution REV2, and the complete final packet were read. Final packet, assessment and script hashes were freshly rechecked after the v2 change. The v2 delta adds the explicit success conjunction and three native readback commands; it does not change subject, helper, environment or signing argv.

## Independent input binding

Under /Users/rodbot/.local/share/zeo/go-only-migration-20260911/runtime-407-darwin-receiving-20260912-v1, the received bytes were independently hashed as inert data:

- received-input-v1/zeo: 0fb62817cb60b1e66438d888ff75370959df6ef369c5c428e5766ced590a7354.
- received-input-v1/build-manifest.json: eba285230126cd8895be7e6f1dcf7dfa20bbd31f43a6aaa436a37b86c62bc816.
- receiving-receipt-v1.json: bdd1b848a4941974d1e99643fa880bdd1ee3a21883d9dd719c3dd2b1d94134d8.
- helper-8b/zeo-release-support: c6173cbf75b909f4a9ca41738358d0037075634ed55abe6078def1e71f189852.
- helper-8b/receiving-record-v1.json: d2c2dccc71d0010da82f551dc3e7de5578787e129572478ffb1327f21a2789ba.

The manifest binds runtime source 407d7a757454fee1c608723a26c8783a1247620d, version 0.13.0 and Darwin arm64. The helper remains separately labeled source 8b9363f6231857e5f34a93dc0a038364e2ec2692, qualification request 9512c4f5e20088a21f303cc9a08909bdd1b71670ed4d6381b854983a66225c65. The Principal reported fresh cryptographic verification of that receipt using the admitted controller; this review independently checked received bytes and source, without claiming to repeat that cryptographic verification. The helper is not represented as a 407 companion.

## Data flow and refusal review

The script receives exactly the pinned unsigned input and fresh output path. All native programs use fixed system paths; only the separate qualified helper is selected through its pinned absolute environment path. Clearing ambient environment excludes shell startup injection, repository overrides and provider credentials. Existing HOME is retained for the established signing keychain. The private TMPDIR bounds the original script temporary certificate directory. Exclusive outputs, private nonsymlink ancestry and immediate held-descriptor pin checks are explicit invocation prerequisites.

The finite helper chain is sha256, manifest-source, signing-identifier, copy-binary, signing-record and a final input sha256. Manifest validation rejects duplicate JSON keys and checks source, sidecar hashes, selected artifact, embedded Go build identity, clean VCS and platform. CopyBinary creates its output exclusively, hashes the copy, syncs and rechecks the input. Creating the fresh signed output with executable mode is not an invocation of that runtime. The original received runtime, bootstrap and cutover remain inert; only the separately qualified helper is proposed to become executable.

Native signing requests the stable manifest-derived identifier, hardened runtime and timestamp using the established Developer ID Application identity. The original script then verifies the signature, extracts and verifies the certificate chain, obtains the leaf fingerprint, display and designated requirement. SigningRecord checks the exact team, identifier, timestamp, hardened-runtime flags, leaf SHA1 18518F308DBD22D522C9E89E627278C81D5BC754 and a designated requirement not bound to cdhash, revalidates input source/manifest and records unsigned/signed hashes. Failures retain the fresh failed output and evidence rather than overwriting an earlier successful result.

The standalone copied script has no repository. Its signer_script_commit value is truthfully unknown. The Principal expressly admitted this unchanged behavior with adjacent exact original Git blob, source and SHA provenance. Creating fake repository metadata, relabeling the helper, or rewriting the resulting record would violate the packet. The 407 binary source is still mechanically checked by the manifest and build metadata.

## Success and remaining execution evidence

The final packet correctly requires observed original script exit zero, no timeout or transport ambiguity, unchanged input/helper/script/manifest and sidecars, matching signed output and record hashes, and exact source/path/team/identifier/fingerprint fields. Record presence alone is insufficient: the unchanged script performs an additional input rehash after writing the record.

Three fresh fixed-path codesign operations are explicitly specified: strict verification, verbose display, and designated requirement display. Each must exit zero with separately retained stdout/stderr, and the displayed identity, timestamp, runtime flags and requirement must match the record. Their output is evidence to read, not a substitute for checking the signed bytes and complete outcome. The original v5 deletes its temporary certificate-chain/display/requirement logs after success; this review does not claim those original logs survive. New readbacks have their own provenance.

Before execution, the Principal must bind the actual implementation of the stated owned-process-group deadline and exclusive custody operations to this packet. That is an execution-instrument boundary, not a request for a new Operator authorization. No wrapper or arbitrary descendant-kill operation is admitted by this review. Actual keychain access, timestamp acquisition, signed SHA256 and native readback results remain unknown until that admitted invocation finishes.

This narrow operation does not execute the signed runtime, activate MCP or aliases, install a service or trust anchor, establish Gatekeeper or notarization acceptance, prove a complete release package or receiving-machine G20, or repair the separate Swift alias limitation. It preserves a reviewable candidate-signing boundary.
