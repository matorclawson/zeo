# ducktyper records PRs #51 and #52

**Requests:** msg-ducktyper-review-ducktyper-org51-b709346cb4a0 (#51; the earlier c91ff7b0 request is superseded) and msg-ducktyper-review-ducktyper-org52-3f81cec93dab (#52). Re-check the live heads before sending.

## rodriveracom/org-ducktyper-ai#51 at b709346cb4a0e58aff4f161ace57ec5257d85dcc: APPROVE (0 findings, 5 info)
- The merge-base is gold main 8df786ed (#50's merge). 2 commits, c91ff7b and b709346: 59 files, all added, +79008/−0.
- c91ff7b → b709346 changes exactly the 4 prose lines named (holder number, MiB, a full SHA, "installed-release SOW12").
- **Frontmatter:** SOW-02, 10, 11 and 12 are HELD / DECISION-RECORD, schema_rev 17. The intakes are PROMOTED, and the last_head values are correct.
- **Council claims are honest:**
  - #314 and #315 (62aa): "no favorable review presumed";
  - the #49 APPROVE and the #313 post-merge REQUEST_CHANGES are quoted accurately.
- **Source bindings verified against the ducktyper commits:**
  - trust: 5 of 5 files and tree f6ab893a at 8216843e;
  - output-root: 59 of 59 files and tree 1bd38de7 at 62aa2769;
  - the doctor, catalog and status JSON files match;
  - ops-install-relocation.raw.json is 1977 bytes, sha 0f64f8dc….
- No secrets. The only home directory is /Users/zeobuild.
- **INFO:**
  - The `--check` hits are only in verbatim logs.
  - No evidence directory in this repo has a SHA256SUMS file; the binding digests were checked instead.
  - council313-postmerge-review.txt (SENSITIVE) is kept verbatim while #314 is unmerged. That's acceptable if the repo is private; confirm it is.
  - ops-eng-host-lock-readback.json adds the route `zeobuild@100.125.183.112` (a tailnet address).
  - SOW-10's present-tense "SOW11 and PR314 close…" is kept honest by SOW-11's HELD status.

## rodriveracom/org-ducktyper-ai#52 at 3f81cec93dab57187bce5f3d835fe29b7eed17d7: APPROVE (0 findings, 3 info)
- b709346c is an ancestor. 2 commits (8a3007d, 3f81cec): 10 files, all added, +3622/−0. 3f81cec changes 2 prose lines in SOW-13.
- **SOW-13** is HELD / DECISION-RECORD, with last_head_work_repo 3ab8d78f.
- **The alias at 62aa is preserved honestly.**
  - Before: media and MEDIA with the same device and inode, and the alias admitted; the log shows 2 of 9 failing (the alias and child-alias cases).
  - After: 11 of 11 pass, and the overlap is refused with OUTPUT_ROOT_OVERLAPS_INPUT.
  - SOW-13 says plainly that SOW-12's 9 tests didn't prove this case. It claims no verdict for #315 or 3ab8.
- **source-binding.json verified:** 3ab8d78f has tree cf788fad and is a child of 62aa. output-root.test.mjs is 8174 bytes (207a2435…) and paths.mjs is 36181 bytes (4bd61b30…, equal to the after-probe module sha).
- **INFO:**
  - `--check` flags only blank lines at the end of the captured logs.
  - #51's README "Current handoff" still names 62aa; it's superseded by this PR's README (add-only).
  - "withdrawn" and "held for merge" are consistent in effect.

**Sent:** Sent 2026-10-12 after 21:00Z, after the operator allowed this session to resume verdicts. The live head was re-read unchanged just before sending.
