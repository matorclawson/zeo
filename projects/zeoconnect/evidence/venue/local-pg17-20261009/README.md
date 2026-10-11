# zeoconnect migration venue runs, local PostgreSQL 17.11, 2026-10-09

The evidence the 19 migration receipts cite (zeoconnect PR #47).

**Venue.** PostgreSQL 17.11 (Homebrew) on the operator's Mac, loopback only,
disposable, with a throwaway Vault root key.
- `supabase_vault` 0.3.1 was built from the `supabase/vault` tag `v0.3.1`
  archive (sha256 `344edb590e574cc94937d5665f696b4b04c3af5ae9431cc9050da657ab563b11`).
  Its 37 files match the upstream commit
  `6e0cd916242d922a646e4d611cc215e09dd429f4` by git blob id; the list is
  `supabase-vault-0.3.1-files.tsv`.
- pgcrypto 1.3.
- The operator chose this venue in the zeoconnect session on 2026-10-09,
  replacing the Pomar venue.

| File | What it is |
|---|---|
| `venue-result-run1.json` | failed: 9 of 12 PostgreSQL tests (test-only fixture bugs, fixed in PR #47) |
| `venue-result-run2.json` | failed: a bare cluster lacked the platform extensions |
| `venue-result-run3.json` | **passed**: 19/19 applied, custody check exit 0, PostgreSQL tests 12/12, production target matched with no drift. Source zeoconnect `98b5094c03359648b6d626f77a8b06db9d955d37` |
| `venue-run3.log` | run 3's console output |

These are the original bytes as the runner wrote them; nothing was reserialised.
Hashes are sha256 over raw bytes:

- run1 `019d1cef44fd7b1866e922cf25fcae9e856ed1384849d1491b1486db9da53023`
- run2 `1e7b6d341215d43e9f84b8586ec567a08fef9eaabc6d0878fa3a07f88ab9c0b7`
- run3 `eeea6b02ecb0876543e0906784fe6a57b0ceaf3b74495abf4920e3d0e21204e7`
- run3 log `bf6483b8c639ed8a52a34a6c7ef7df82cda372f57d255b7950b95c08a8e0b8c1`
