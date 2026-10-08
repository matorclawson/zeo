# DuckTyper seat state, 2026-09-23 12:40 BST: server capacity archival, PR183/PR185 qualified

Follows [ducktyper-handoff-20260922-2130.md](ducktyper-handoff-20260922-2130.md). The move to
AIPEMedia1 is done and the operator lifted the hold (Data volume at 64%).

## Handoff items completed

| Item | Result |
|---|---|
| Worktree `comic-raster-checkers` on AIPEMedia1 | Provisioned (`dt worktree-provision --skip-create`), per-command npm cache and TMPDIR on ZeoWork. No `worktree repair` needed; the gitdir already pointed at the moved bare repo |
| `dt verify` | exit 0 |
| Observer end to end | Fresh 975 and 973 renders; byte reproduction held on every slide; every flagged value matches the handoff |
| PR185 `codex/comic-raster-checkers` | Opened, approved |
| Frame overflow (defect 1) | PR186, stacked on PR185. D1 4464 → 119 (975; the 119 is the S3 divider crop) and 4464 → 0 (973). Operator merged it into PR185's branch; PR185 head is now `b30e5ccb` |

## Operator-authorized act: server source-store capacity archival

**Symptom.** PR183 (`bf29bacf`) and PR185 (`b30e5ccb`) had green Woodpecker runs (pipelines 92
and 94) but no `ci/zeo/ducktyper` for more than 8 hours. After the move, the server's first pass
(02:25Z) reported `fleetci.fetch_timeout`. Every pass after that, 60s apart through 11:33Z,
reported `ci.server_source_capacity_refused` for both PRs, so no request was ever admitted and
the publisher had no receipt to publish.

**Cause.** Policy `ducktyper-production-20260919-v2` sets `max_stored_source_bytes` to 4 GiB and
`max_source_bytes` to 1 GiB. The live store `server-runtime/local-ci/requests` held 7 requests,
3,380,853,170 bytes in total, so no new request fit.

**Pre-move checks (operator step 1).** No reference to any of the six from an in-flight execution:
the latest report (11:33:02Z) names only `a47866fa`, and PR183/PR185 carried no request ids.
`held/` was empty. `lsof` showed no open files in the store. The `run.lock` files are 0-byte
markers from finished runs. Five of the six have terminal receipts; two were never executed.
There were no worker job processes, only its persistent ssh tunnels, and no containers in the
zeoci VM. Every head is superseded: five are ancestors of `main`, and `6b360cc5` is an ancestor
of PR183's `bf29bacf`.

**Act (operator step 2).** The six request dirs were renamed (same volume) into
`/Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/server-history-pr183-pr185-capacity-20260923/`.
Every file was hashed before the move and again after it; they matched. The manifest follows
the pr171/pr173 shape (`reason`, `at`, `retain_until` 2026-12-22, and per record `id`,
`request`, `trusted_receipt`, `provider_pipeline` read from the Woodpecker API, and
`files{bytes, sha256}`). Its sha256 is
`b3aed77a0b3a82dfebb909e11c96520c6d019f984c414a7f60aedec0bfcced58`. Limits are unchanged,
current-main request `a47866fa` stays in place, published records stay in `published/`, and
nothing was deleted.

| Request | Head | Pipeline | Terminal state | Receipt sha256 = published digest |
|---|---|---|---|---|
| `3f5405965b4c` | `cdbc4f45` (PR181 intermediate) | 80 failure | never executed | none |
| `e2160ec0ff11` | `9cd656f0` (PR181 intermediate) | 81 killed | never executed (last WAITING) | none |
| `0014708e8225` | `92e5ed91` (PR182, merged) | 86 success | PASSED | `41857da8…` ✓ |
| `d2bceeb3a024` | `663fa548` (old main) | 87 failure | FAILED | `a7b6f94f…` ✓ |
| `c861563ecadf` | `6b360cc5` (PR183 old head) | 88 failure | FAILED | `1ce3672d…` ✓ |
| `c4b01f1dca09` | `e0088c47` (PR184, merged) | 89 success | PASSED | `bf273805…` ✓ |

**Readback (operator step 3).**

- Store: 3,380,853,170 bytes / 7 requests → 483,438,196 bytes / 1 request (`a47866fa`).
- Server passes: 11:34:13Z, `183:PASSED` with request `d431a5d272d2` (185 was still refused in
  that pass); 11:37:03Z, `185:PASSED` with request `e6c064dfe7f3`.
- Receipts are signed, PASSED, exit 0, executor `woodpecker-server`. They qualify the retained
  Woodpecker evidence from pipelines 92 and 94. Lanes rigging-22, rigging-24, scene-cli,
  verify-ci and zeo all report 0 on both.
- GitHub `ci/zeo/ducktyper`, app 4796237: PR185 success at 11:38:47Z, PR183 success at
  11:38:52Z. Both read "Local verification PASSED". Published receipt digests are
  `sha256:fe49d25b…` (PR185) and `sha256:139754ee…` (PR183).

## Observations left for the operator (not acted on)

- A second, pre-move copy of the runtime is still at `~/.local/share/zeo/ducktyper-ci-migration-20260919`,
  about 22 GB on the internal Data volume. The live server uses the ZeoWork copy
  (`--runtime-root`). It was not touched.
- The server plan's `repository_path` still points at `~/code/zeroemployeeorg/ducktyper-worktrees/reconcile-20260919`.
- This capacity cap will refuse again after about 7 more requests. Each capacity event has been
  cleared by hand the same way (pr171, pr173, and now this one).

## Next

1. Operator merges PR183.
2. The seat merges `main` into PR185, resolves the `packages/image/src/renderer/playwrightRenderer.ts`
   conflict (PR183's `__paintedPass` read goes into `renderComponent`'s `withRenderedPage`
   callback), re-runs `dt verify` and the checks, and reports when it is ready.
3. Defect 2, CTA/chrome collision.
