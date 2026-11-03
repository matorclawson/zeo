sow: zeoconnect-ops-SOW-11

# PR 286 Caddy gate: stopped, tarball deleted (28 Oct 2026)

- 12:54Z, ENG-UK scratch `/Users/rodbot/zeo/seat-gates/zeoconnect-ops/caddy-validate-20261028`: script v1 downloaded the official Caddy v2.11.7 mac_arm64 tarball and its checksums list. It stopped at the checksum step by my error: the published list is SHA-512, the script computed SHA-256. Nothing was extracted; no Caddy binary was run.
- Exact PR file: Caddyfile.pr sha256 d60fa45c1ec9fcf4ede749cbba8de45c35499579580d9d58fd471425b26aeab8 (PR 286 commit e456f59); main file 98a84336e571b9d748e29a2f37e6d8718c7234e8dc62110e2f0b4c88ccc18d36.
- The re-run (v2, sha512, extract and run the binary) was refused by the tool classifier ("Code from External"). Not retried, no workaround.
- Architect ans_7f1dd000b28720c3 (12:56Z): take route (c), no download; PR 286 stays a draft; its gate is the host-side validate in zeoconnect's CD design; ready once that CD step exists.
- 12:57Z: I deleted the downloaded tarball `caddy_2.11.7_mac_arm64.tar.gz` (my own regenerable file, `taskpolicy -b rm -rf`, one file; exit 0). Left in the scratch folder: the checksums text, script v1, and the two Caddyfile copies.
