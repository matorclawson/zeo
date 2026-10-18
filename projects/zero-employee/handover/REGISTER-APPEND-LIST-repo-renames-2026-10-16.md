**Created:** 2026-10-16 · **Last-updated:** 2026-10-16 · **Status:** `DRAFT` (a list for the Architect, who owns the register; nothing is appended by me) · **Author:** zeo-ledger

# Register-append list for the nine repository renames

Read from `events-v1.jsonl` (765 lines, sha256 b65fb4c4bc3b51b1d8910326d3b061c3e41aee7019ee0cf0c550c6eceee645d3 when read) on 2026-10-16: for each key repo#pr the LAST event decides; the rows below are the ones whose last event is `ready` or `held` on a repository in the rename list. For each `ready` row, append after the rename ONE new `ready` event under the new name with the same head, head_ref, base_ref, repo_id, receipt_id and approval, and an `after` list rewritten to new names (all of these have an empty `after`). Held rows stay held; if released later, release them under the new name. Receipts bind the repo id, so they stay valid. History is not edited.

| old key | new key | last event | head | repo_id | receipt_id |
|---|---|---|---|---|---|
| rodriveracom/ducktyper#308 | rodriveracom/dt-animationstudio#308 | held | 6ee73fdfca937bf217f25243c1b307ce574ce116 | 1159694060 | - |
| rodriveracom/ducktyper#312 | rodriveracom/dt-animationstudio#312 | ready | 50a07b8a3c8edfdc9c311ce8b64eee3e5113b763 | 1159694060 | apr1-1159694060-312-50a07b8a3c8edfdc9c311ce8b64eee3e5113b763 |
| rodriveracom/zeonewsroom#38 | rodriveracom/dt-newsroom#38 | ready | 1307ecb0d56d839b3ae5224653b19b295ce87fb3 | 1358566111 | apr1-1358566111-38-1307ecb0d56d839b3ae5224653b19b295ce87fb3 |
| rodriveracom/zeonewsroom#39 | rodriveracom/dt-newsroom#39 | ready | 8b559bf84b2b487e9a8e35c24f91e01aaba7ac80 | 1358566111 | apr1-1358566111-39-8b559bf84b2b487e9a8e35c24f91e01aaba7ac80 |
| rodriveracom/zeorecorder#11 | rodriveracom/dt-recorder#11 | ready | fd270598f6049a4d77759843e7a767305a0e8b2f | 1412382174 | apr1-1412382174-11-fd270598f6049a4d77759843e7a767305a0e8b2f |
| rodriveracom/zeorecorder#12 | rodriveracom/dt-recorder#12 | ready | c4e5b53a7cfccc3a76afde5b7784eaab5f4a1e8f | 1412382174 | apr1-1412382174-12-c4e5b53a7cfccc3a76afde5b7784eaab5f4a1e8f |
| rodriveracom/zero-employee#247 | rodriveracom/zeoruntime#247 | ready | b943fef924139a2dab7f9fa48afcbb7292dc8bb2 | 1328057021 | apr1-1328057021-247-b943fef924139a2dab7f9fa48afcbb7292dc8bb2 |
| rodriveracom/zero-employee#248 | rodriveracom/zeoruntime#248 | ready | 6155f54dd802379d18116275f912a05b1b0196eb | 1328057021 | apr1-1328057021-248-6155f54dd802379d18116275f912a05b1b0196eb |

## After lists

Only one reference to a renamed repository exists in any `after` list: `rodriveracom/zeorecorder#4`, named by zeorecorder#5, whose last event is not `ready` or `held`; zeorecorder#4 itself has a `merged` event under the old name. No open row needs an `after` rewrite.

## Repositories with no open row

zeo-site, zeobroadcastingstudio, zeobroadcastingstudio-assets, ducktyper-visuals and zeoproofreader have no `ready` or `held` row as their last event (zeobroadcastingstudio has register history but no open row); nothing to append for them. Repositories not in the register at all are not listed.
