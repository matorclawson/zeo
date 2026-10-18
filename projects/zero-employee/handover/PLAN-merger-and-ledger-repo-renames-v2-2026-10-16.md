**Created:** 2026-10-16 · **Last-updated:** 2026-10-16 · **Status:** `DRAFT` · **Supersedes:** `PLAN-merger-and-ledger-repo-renames-2026-10-15.md` and `REGISTER-APPEND-LIST-repo-renames-2026-10-16.md` for their tables (their answers about names, ids, redirects and the register stand) · **Author:** zeo-ledger

# PLAN v2: the merger's and zeo-ledger's side of the renames, against mapping v2

Authority: `MAPPING-repo-renames-v2-2026-10-16.md` (sha256 f54bf1616dfc50795722c1fa20f61a52e4f447d1395d164b738695da0c0bf166), the Architect's correction `msg-architect-20261015T234302Z-abc293`. ASK rows are not in scope until the operator answers. The Architect's ruling `ans_3ee6cfa38f0ee258` stands: make zeomerger rename-proof (config keyed by repository id) before any rename; the rename waits until after Friday's newsletter test.

## 1. Merger config keys in scope now (ids and policies stay)

| old key | new key | change |
|---|---|---|
| rodriveracom/zero-employee | rodriveracom/zeoruntime | RENAME |
| rodriveracom/zeobroadcastingstudio | rodriveracom/dt-broadcastingstudio | RENAME |
| rodriveracom/zeobroadcastingstudio-assets | rodriveracom/dt-broadcastingstudio-assets | RENAME |
| rodriveracom/zeonewsroom | rodriveracom/dt-newsroom | RENAME |
| rodriveracom/ducktyper | rodriveracom/dt-animationstudio | RENAME |
| rodriveracom/ducktyper-visuals | rodriveracom/dt-animationstudio-visuals | RENAME |
| rodriveracom/ducktyper-assets | rodriveracom/dt-animationstudio-assets | RENAME (proposed, say no to keep) |
| rodriveracom/zeoproofreader | rodriveracom/dt-proofreader | RENAME (not in the merger config per the mapping, council only) |

Changed against my first plan: zeorecorder is KEPT (v1 wrongly had dt-recorder); zeo-site (dt-site or zeosite), zeo-operator (zeooperator), zeocreator (dt-creator), zeocore-examples and the legacy repositories are ASK, not in scope; profrod-site is KEPT. The mapping says zeo-operator is the merger config's `veto_repo`: if the operator renames it, the merger's veto repository setting changes with it, and it must be in the same window; that is the one ASK row that touches the merger directly.

## 2. Register-append list (5 ready, 1 held after dropping zeorecorder; read from events-v1.jsonl, sha256 b65fb4c4bc3b51b1d8910326d3b061c3e41aee7019ee0cf0c550c6eceee645d3 when read)

zeorecorder rows are dropped (kept). Under the new names, same head, repo_id and receipt:

| old key | new key | last event | head | repo_id |
|---|---|---|---|---|
| rodriveracom/ducktyper#308 | rodriveracom/dt-animationstudio#308 | held | 6ee73fdf | 1159694060 |
| rodriveracom/ducktyper#312 | rodriveracom/dt-animationstudio#312 | ready | 50a07b8a | 1159694060 |
| rodriveracom/zeonewsroom#38 | rodriveracom/dt-newsroom#38 | ready | 1307ecb0 | 1358566111 |
| rodriveracom/zeonewsroom#39 | rodriveracom/dt-newsroom#39 | ready | 8b559bf8 | 1358566111 |
| rodriveracom/zero-employee#247 | rodriveracom/zeoruntime#247 | ready | b943fef9 | 1328057021 |
| rodriveracom/zero-employee#248 | rodriveracom/zeoruntime#248 | ready | 6155f54d | 1328057021 |

So the 5 ready rows (ducktyper 312, zeonewsroom 38 and 39, zero-employee 247 and 248) are re-appended and the held row (ducktyper 308) stays held. No open row needs an `after` rewrite. The zeocreator register rows (under the old org name zeroemployeeorg/zeocreator) are NOT touched until the operator answers the ask.

## 3. Wrapper

gh-ledger v15 is corrected to mapping v2: one line, `ZE=rodriveracom/zeoruntime`; `ZR` stays `rodriveracom/zeorecorder`. See `projects/zero-employee/evidence/zeo-ledger/gh-ledger-v15-proposal-v2-20261016/`. The first v15 folder (with dt-recorder) is superseded and must not be installed. Unreleased, not installed.

## 4. Unchanged from the first plan

The merger calls GitHub by name, never follows a redirect, and mints its token by name; an un-migrated rename fails closed. The records `projects/zero-employee/` folders are not renamed. Nothing here renames, installs or appends anything.
