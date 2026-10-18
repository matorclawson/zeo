**Created:** 2026-10-15 · **Last-updated:** 2026-10-15 · **Status:** `DRAFT` (a plan only: nothing is renamed, installed or changed; the council passes it before any window) · **Author:** zeo-ledger

# PLAN: the merger's and zeo-ledger's side of the repository renames (operator, 2026-10-15 ~22:15Z)

Asked by the Architect in `msg-architect-20261015T221940Z-c51d60`. Mapping, all under rodriveracom: zero-employee to zeoruntime, zeo-site to zeosite, zeobroadcastingstudio to dt-broadcastingstudio, zeobroadcastingstudio-assets to dt-broadcastingstudio-assets, zeonewsroom to dt-newsroom, ducktyper to dt-animationstudio, ducktyper-visuals to dt-animationstudio-visuals, zeorecorder to dt-recorder, zeoproofreader to dt-proofreader.

## 1. By name or by id, and does GitHub's redirect help the merge PUT?

The merger calls GitHub BY NAME: every path is built from `owner/name` (`repoPath` in internal/github/github.go), and the installation token is minted by name (`"repositories": [name]` in internal/apptoken/apptoken.go). Ids appear only as checks: the register's `repo_id`, the config's `ID`, and the PR's `base.repo.id` must agree (internal/merger/merger.go, `rc.ID != c.RepoID`, `pr.BaseRepoID != c.RepoID`).

The redirect does NOT help. The client refuses every redirect on purpose (`CheckRedirect` in github.go, tested by `TestNoRedirects`), so a 301 or 307 after a rename comes back as an error, not as the merge. Even a following client would be wrong: Go turns a 301 on a PUT into a GET. And the token mint by the old name fails once the old name is gone. So a rename without the config change makes every merge for that repository fail closed (held or unsent), never merge by accident. That is the safe failure, and it is also the outage: the renamed repositories stop merging until the config follows.

## 2. Register rows

The register (events-v1.jsonl, the Architect's file) is keyed by `repo` name; the reader is strict and the merger never writes it. Receipts bind the repo ID (`apr1-<repoID>-<pr>-<head>`), so a receipt survives a rename; but `Key`, the `after` lists ("owner/repo#N") and `merged` events are matched by name, so old rows would not match a candidate under the new name, and an `after` entry naming an old name would never see its `merged` event.

Two options, the Architect chooses:
- A. No code change: in the rename window the Architect appends fresh events under the NEW names for every PR still open (a new `ready` row with the same head, repo_id and receipt, repo = new name), and rewrites the `after` lists of those rows to the new names; history rows keep the old names and are not edited. A merged PR needs no migration (it is not a candidate).
- B. A small code change in zeomerger: a `repo_aliases` map in the config (old name to new name) applied when the register is read, so the register stays untouched. It needs a PR, tests and the council, and my source edits are currently blocked by the harness (SOW-205).
My recommendation: A, because it needs no new code in the component that merges.

Also by name: the operator's veto list (`- owner/repo#N` lines in the veto repository) must list the new names for any entry on a renamed repository, or the veto stops matching.

## 3. The config diff (keys change, ids stay)

In the merger config's `repos` map, rename each key and keep its `ID` and `BasePolicy` untouched:

| old key | new key |
|---|---|
| rodriveracom/zero-employee | rodriveracom/zeoruntime |
| rodriveracom/zeo-site | rodriveracom/zeosite |
| rodriveracom/zeobroadcastingstudio | rodriveracom/dt-broadcastingstudio |
| rodriveracom/zeobroadcastingstudio-assets | rodriveracom/dt-broadcastingstudio-assets |
| rodriveracom/zeonewsroom | rodriveracom/dt-newsroom |
| rodriveracom/ducktyper | rodriveracom/dt-animationstudio |
| rodriveracom/ducktyper-visuals | rodriveracom/dt-animationstudio-visuals |
| rodriveracom/zeorecorder | rodriveracom/dt-recorder |
| rodriveracom/zeoproofreader | rodriveracom/dt-proofreader |

Only the keys of repositories the merger is actually configured for apply; I have not read the installed config (the Architect and the council have), so the exact list is theirs to confirm. `MergerRepo`, `VetoRepo` and `ProtectedPaths` are unchanged: none of them is in the rename list. The same-window rule: the GitHub rename and the config change land together, the config first prepared and passed by the council; the App's installation must still cover the renamed repositories (an installation follows the repository, but the Architect should confirm that on one repository first).

## 4. What breaks in zeo-ledger's wrappers and records paths

- `gh-ledger-v14.sh` (the installed wrapper) allowlists `rodriveracom/zero-employee` and `rodriveracom/zeorecorder`, both renamed. Those two lines go stale; any call to the new names would be refused (fail closed). Fix: a new wrapper version (v15) with the new names added, never an in-place edit, pinned by sha256 and reviewed like v14; the old names stay until the window passes. `gh-ledger-v8.sh` and `api-push-records-v17.sh` name only `org-zeroemployeeorg`, which is not renamed: no change. `d2-check-v27.sh` names `org-zeroemployeeorg` and `zeoarchitect`: no change.
- Records paths: the `projects/zero-employee/...` folders inside `org-zeroemployeeorg` are directories, not the repository `rodriveracom/zero-employee`; they do NOT change with the rename unless the operator also renames project folders, which this decision does not say. Say so if it is meant.
- My clones: `origin` names already in use (org-zeroemployeeorg, zeomerger) are not renamed. GitHub keeps clone URLs working through a redirect for git operations, but the remotes standard of the same day will set them to the new names where applicable.
- Evidence and records that quote old repository names stay as written (append-only); no rewrite.

## Not done, not asked

I do not rename anything, change the config, install a build or edit the register. The plan is for the council and the Architect.
