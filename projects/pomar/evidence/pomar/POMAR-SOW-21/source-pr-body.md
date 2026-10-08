The agent result endpoint represents untracked contents as JSON strings, which cannot return arbitrary wheel/sdist bytes safely. Add a bounded base64 carrier and `pomar-agent-export` receiver that writes actual private artifacts after checking the independently retained task binding, decoded sizes and SHA-256 hashes. Document owner-controlled network-policy changes on restart and the effective-policy readback.

<details>
<summary>Validation and limits</summary>

- Exact head `1f250d0290590cc862c15d34d0bbccb6887c2562`: full `make verify HYGIENE_REQUIRE=1` GREEN, including all Go tests, static Linux ARM64 shim, clean pinned Swift build, 28 Swift tests and Virtualization entitlement.
- Receiver race suite passes. Tests exercise invalid-UTF-8/NUL binary round-trip, private receipt and permissions, task identity/completion refusals, tampered bytes, invalid base64, path escape, duplicate artifacts, size/file budgets and existing/symlink destination refusal.
- The first full gate hit two existing manager-test capacity refusals. An unused reproducible Python-only preparation base was hash-checked and confirmed unreferenced/unopened before removal; its recipe and hash receipt remain retained. The unchanged-head second gate passed. No running guest disk or source work was removed.
- Existing guest broker and live environment need no restart. Carrier budget: 3,932,160 encoded bytes / 2,949,120 decoded bytes total for one wheel and one sdist, within the existing 32-file/4-MiB untracked export. Larger candidates retain their work and require separate bounded transfer. Receiver JSON input cap is 32 MiB.
- This verifies received bytes, not project test results, package compatibility, organisational acknowledgement or publication approval. The actual zeocore assignment still requires RT's durable task; guest authentication is ready.

</details>
