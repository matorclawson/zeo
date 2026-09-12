**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE — admitted inert receiving only

The exact407 runtime, bootstrap and cutover Darwin arm64 artifacts were received successfully, without rebuilding or executing them. Their source remains407d7a757454fee1c608723a26c8783a1247620d and version remains the actual0.13.0 default. The separately qualified8b release-support helper was received with its original provenance. No file was made executable, no signing identity was used, and no runtime pin, launcher, daemon or MCP process was changed.

Custody root: `/Users/rodbot/.local/share/zeo/go-only-migration-20260911/runtime-407-darwin-receiving-20260912-v1`.

| Actual artifact/evidence | SHA256 / result |
| --- | --- |
| `transport.tar` | `d0b74a363b7a7057ca1800ab4e8b9b3042af4c71dd9181df5154c727966334db`,50155520 bytes |
| `receiving-receipt-v1.json` | `bdd1b848a4941974d1e99643fa880bdd1ee3a21883d9dd719c3dd2b1d94134d8` |
| `received-member-index-v1.json` | `b565fb1ad62fe2fefc708b6c3bf932f1bef985f79a88effaf34f99c6d56678cf` |
| `received-input-v1/build-manifest.json` | `eba285230126cd8895be7e6f1dcf7dfa20bbd31f43a6aaa436a37b86c62bc816` |
| `received-input-v1/zeo` | `0fb62817cb60b1e66438d888ff75370959df6ef369c5c428e5766ced590a7354`,30806754 bytes |
| `received-input-v1/zeo-bootstrap` | `a9333de30c1cfb4b696e49b674151ed18e2054fd07ab2dd1fbbbe171fb57cd56`,10755874 bytes |
| `received-input-v1/zeo-cutover` | `dc7e184ddc393fb72b3ed922679fb764d388b76d71dcc91371f05595f946e1bd`,8579026 bytes |
| `helper-8b/zeo-release-support` | `c6173cbf75b909f4a9ca41738358d0037075634ed55abe6078def1e71f189852`,5118754 bytes; actual source8b9363f6231857e5f34a93dc0a038364e2ec2692 |
| `helper-8b/receiving-record-v1.json` | `d2c2dccc71d0010da82f551dc3e7de5578787e129572478ffb1327f21a2789ba` |

The nine-member407 envelope contains exactly three executables, three metadata sidecars, the manifest, a producer binding and SHA256SUMS. Their total body size is50147208 bytes. The independently reviewed v4 receiver checked exact names/types/counts, bounded sizes, USTAR framing/checksums/zero padding/terminators, all three externally qualified executable digests, thin Mach-O arm64 headers, sidecar fields, manifest and provenance bindings. It wrote only new private files. Final receiving rehashed every member and checked regular-file ownership/mode0600. The metadata was produced by the existing Go tool in the credential-free ba9 guest; the receiver does not pretend that sidecar parsing alone independently parses embedded Go buildinfo. No candidate program ran.

Guest assembly completed2026-09-12T18:30:16Z, exit0, after repeating actual no-symlink/uid/mode/hash preflight immediately before the read-only bind. `guest-assembly.log` contains all2667 stderr bytes, SHA256 `50d102efec021b9c599082081d511a264b35224c0a1ff9f6d44eccffa4b9f9fe`; they were read in full. stdout is the retained complete transport. The receiver completed18:30:38Z, exit0; `receiver.stdout` SHA256 `45590857f822a6d88c4aba7df3d98eb1f147027f77b48ba8fb53d69879d7faad`, and stderr is empty. Final all-member readback completed18:32:04Z. Exact invocation/environment, assembly/receiver outcomes, admitted assembler/receiver/proposal and independent review are retained in custody. `qualified-source` retains original v27 request, signed receipt and complete37900-byte log.

The old helper archive independently rehashed to `c0f2fe1417e4cfdf7cd597c89e5ac1aea7cc4aa1c43d99977c8eac728138afc2` (51569316 bytes). Only its exact regular helper/sidecar/original manifest were copied into separate custody, alongside the original signed8b qualification receipt. The helper is not a407 companion. Its sidecar SHA is0b6798b7def5c36ed706a6cb11ecf7880f426350a89cb985f021371f9234176a; its original manifest SHA isbcce39d3811e4c772ac829192acb08eeae56131fa3a08ce896308050e914d692. No source identity was relabeled.

The receiving record is an unsigned independent data-receiving report backed by the retained separately verified source qualification receipt, not a newly signed deployment attestation. These inputs are now concrete for Principal's separate signer/helper execution review: source-bound unsigned zeo plus407 manifest and the qualified8b helper. Signing, Apple assessment, eventual immutable-pin installation and consumer cutover each retain their existing authority/evidence requirements. The selected-command manifest is not the full nine-command runtime pkg. No stable release, G16, G20 or migration-completion claim follows from this result.

Earlier failures and corrections remain `/tmp/zeo-runtime-407-receiving-preflight-finding-20260912-v2.md`, SHA3c220f870f4deba53954bce06b16b571b59246107edd6a6cc9f28a878e95c95e: restricted PATH missing existing Lima, false absence from inaccessible private guest directory, and v3 padding edit corruption caught independently before execution. Only corrected v4 was executed. Runtime pin preparation is independent of the app DMG defect; actual target connection architecture is existing Social Connect work in zeoconnect, per the independently prepared authoring proposal, not a prescription to exchange SSH certificates.
