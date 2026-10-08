# Revision index: zeoconnect-production-01-server-20261008.md

**Created:** 2026-10-08 (add-only). This file changes nothing; it indexes what already happened.

**What happened.** `projects/zeoconnect/evidence/zeoconnect-production-01-server-20261008.md`
first landed with org #784 and was then **appended to in place** three more times. The
last of those edits landed with #785 (merge `9a228158`). Records in this repository
are add-only, as ZEO-LEDGER pointed out on #734 (6052998902). The edits were already on
`main` when that was raised, and `main` is not rewritten. So every state is indexed
below and stays recoverable byte for byte with
`git show <commit>:projects/zeoconnect/evidence/zeoconnect-production-01-server-20261008.md`.

| State | Commit | Landed via | Git blob | sha256 | Added |
|---|---|---|---|---|---|
| 1 | `23882d6cf4ae` | #784 | `ef79b0af19cd` | `0a0c2afc2f8ed00b978105397128f7dbd50d072dddb01e66374c182408f4cfe1` | record zeoconnect-production-01 (first read-only verification) |
| 2 | `c253b0a1c188` | #784 | `780de502afa5` | `c11c4eb668d3a206971eb54916ca0eaf72b16a3d569c3bcc49f46aac19a797d2` | server record - firewall readback and SSH source resolved |
| 3 | `8bfc46382ac8` | #784 | `5bb258a67672` | `848aad3892de3c8cb07385f65efe17cde033d6baa7eee61ca85f1f5b8595eda0` | server record - SSH rule tidied, reboot, Supabase project linked |
| 4 | `ca85c25bf139` | #785 | `25a1d81d95e1` | `5efce761377780284afd5e70083670912205dcec20a07481016013a193125c2e` | server record - Supabase project recreated in eu-central-1 |

**From now on**, updates to a landed record go into a new file that cites it, for
example `…-rev-b.md`. The zeoconnect seat has recorded this rule for itself.
