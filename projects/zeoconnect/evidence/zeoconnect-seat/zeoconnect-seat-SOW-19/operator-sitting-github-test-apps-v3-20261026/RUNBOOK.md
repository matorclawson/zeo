# Operator sitting: GitHub publishing test-App stage, RUNBOOK v3

sow: zeoconnect-seat-SOW-19. 2026-10-26. Author: zeoconnect-maintainer seat (worker). Add-only: v1 and v2 (`../operator-sitting-github-test-apps-v{1,2}-20261026/`) are untouched. v3 applies the Architect's rulings on v2 (Q10, Q11, Q12 option A, Q13, Q14, Q15 folded into the script, Q16). Where v3 is silent, v2 stands (its sections 1 to 4 and 6 to 7: key design, manifest fields, ruleset schema check, answers to Q1 to Q9, probes, the stop line). Contracts: 1.4.0 ("K") and 1.4.1 ("P"). `ASK:` = not fixed by contract or ruling.

---

## PAGE-READY BLOCK: section 2 "Ready when you choose a time" (not urgent)

**Label:** Ready when you choose a time. Not urgent. About 5 minutes of your time.

**What.** Create the two throwaway GitHub test Apps and install them on throwaway repositories. Nothing real is touched. **No private key is created.**

**Why him.** Only the owner of `rodriveracom` can create an App under it (2026-10-11 ruling), create a repository in his account, and install an App on his account; only the owner of `matorclawson`'s login can install on that account. Seats do everything else.

**Where.** His own Mac: Terminal (python3 and `gh` signed in as `rodriveracom`) and a browser signed in to github.com as `rodriveracom`, plus a browser profile signed in as `matorclawson` for one click (if he has no such session he says so, and the fallback in section 4 is used). Scripts: `projects/zeoconnect/evidence/zeoconnect-seat/zeoconnect-seat-SOW-19/operator-sitting-github-test-apps-v3-20261026/scripts/`. Every script prints what it will do and sends nothing without `--execute`; the manifest page needs `--serve`.

**Exact steps**
1. **One command.** `python3 scripts/zk_owner_gold.py setup` (read what it prints), then `python3 scripts/zk_owner_gold.py setup --execute`. It reads the live ruleset of `rodriveracom/zeoconnect` (read-only; saves the answer, no token in it, to `live-ruleset-22338700-readback.json` beside `RUNBOOK.md`), creates the private test gold, invites `matorclawson` with push, and adds three rulesets to the gold. Send the saved file back.
2. *A seat runs `zk_seat_stage.py repos --execute` as matorclawson (accepts the invite, forks the gold, creates the decoy). He waits for the line `ids: ... all private=True fork.parent==gold=True`.*
3. **Click, once per App (2 clicks).** `python3 scripts/zk_manifest_flow.py --serve`. A local page sends his browser to GitHub with the manifest filled in. He checks the avatar is `rodriveracom` and clicks **Create GitHub App**. The page then shows a link to that App's settings.
4. **Glance, once per App (no click).** Open that link. **Private keys** and **Client secrets** must both be empty. Generate nothing. If either lists an entry, stop and tell the Architect.
5. **Click, once per App (2 clicks).** A seat runs `zk_seat_stage.py urls --execute` to print the two install links with ids filled in. PR App link, opened as `rodriveracom`: **Install** (only the test gold is preselected). Publish App link, opened in the `matorclawson` browser: **Install** (only the test fork and the decoy are preselected). Each page must say **Only select repositories**; if GitHub ignored the preselection, tick exactly those repositories.
6. *Seats run `zk_seat_stage.py rulesets`, `verify`, `probes` (each with `--execute`).*
7. **STOP.** He does not generate a private key or client secret. The key is its own later sitting, only after zeo-rt's holder, importer route and revoke command exist.

**Done when.** The step 3 terminal prints `OK` for both Apps (owner `rodriveracom`, exact permissions, no events); the step 4 glance found both lists empty for both Apps; two installation pages read "Only select repositories" with exactly the listed repositories; seats report `verify: all match`, five `PASS` probe lines, and a branch list of the default branch only on fork and gold.

**Undo.** Installations: `https://github.com/settings/installations`, Configure, Uninstall (in each account). Repositories are **archived, not deleted**, when the stage is over: `python3 scripts/zk_owner_gold.py cleanup --execute` (gold) and a seat's `zk_seat_stage.py cleanup --execute` (fork, decoy); run them after the key sitting, not before (an archived repository is read-only; if run early, unarchive in the repository's Settings). Deletion of repositories and of the Apps (Settings, Developer settings, GitHub Apps, App, Advanced, Delete) is a later settings sitting. The Apps are kept for the key sitting.

**Scripts and sha256** (read with `shasum -a 256` after writing; paths under `.../operator-sitting-github-test-apps-v3-20261026/scripts/`)

| Script | sha256 |
|---|---|
| `zk_manifest_flow.py` | `2dcd5315ed0685bc742c12e27d505ed2326872e62401efc914db76dfee3edcd1` |
| `zk_owner_gold.py` | `f9200556cacf2a39fe815ad542714f6ed8c4f312ada6af098682254599a6bd37` |
| `zk_seat_stage.py` | `03da585de2ec45bc47e9be7e834771fbcf72c333517480da54e95229c1c1172d` |
| `zk_common.py` | `9fad7eee42eb3d6824aa38e8990bd12f98aa4c680a3ee047b41a94b9a303b16e` |

---

## 1. What changed from v2, by ruling

| Ruling | Change in v3 |
|---|---|
| Q10 | The publish App's Install click is made by the operator in a browser signed in as `matorclawson`. Fallback if he has none: section 4. |
| Q11 | `update_allows_fetch_and_merge: false` stays. |
| Q12 A | `zk_owner_gold.py setup --execute` is the one owner command. |
| Q15 | Folded into that command as step 0 (read-only GET of `repos/rodriveracom/zeoconnect/rulesets/22338700`, answer saved to `live-ruleset-22338700-readback.json`; `_links` dropped; a refusal is printed with its status and does not stop setup). Note `bypass_actors` was absent from my own read (matorclawson is not an admin); under his login it should appear. |
| Q13 | The manifest page's confirmation shows the App-settings link and asks for the glance (Private keys and Client secrets empty); it is a done-when item. |
| Q14 | `cleanup` archives (`PATCH repos/{r}` `{"archived": true}`); the delete code path is gone. Timing note above. |
| Q16 | The mirror is default on (section 2). |

Also changed: `verify` now compares rule parameters on the keys the script sent only (GitHub adds default parameters such as `required_reviewers: []` to its answers), and expects the mirror on the gold.

## 2. The mirror ruleset (Q16), from the live shape read on 2026-10-26

Name `zk-gold-default-mirror-of-live-main`, active, `include: ["~DEFAULT_BRANCH"]`, no bypass actors, rules: `pull_request` (`required_approving_review_count` 0, `dismiss_stale_reviews_on_push` true, `require_code_owner_review` false, `require_last_push_approval` false, `required_review_thread_resolution` false, `allowed_merge_methods` `["merge"]`) and `required_status_checks` (`strict_required_status_checks_policy` false, one check `zk-test/approve`). The live ruleset's `deletion` and `non_fast_forward` are already in `zk-gold-default-no-rewind` (kept separate, K 7.1b). The live `integration_id` 5289508 is **not** copied: the test gold has no such App, and the field is optional in the documented schema. ASK Q17: the placeholder context name `zk-test/approve` and "no integration id" are my choice; confirm or give the name. This ruleset does not exercise K section 7 item 1 (no `update`, no merger bypass).

## 3. PROPOSED s2.1 SENTENCE (for the Architect to rule on; nothing here amends the contract)

Currently, `broker-contract-v1-github-pr.md` section 2.1 says: "`mator-pr` is installed on the golden repositories' accounts only. Several forks are private, and GitHub may refuse to open a PR whose head is a private fork the token can't read. **The throwaway test-App stage (1.4.0 §8) checks this explicitly, with a private fork as the head.** If GitHub refuses, the fallback is a second `mator-pr` installation on `matorclawson`, the forks' account: on the role forks only (selected repositories), with `metadata: read`, the installation's effective permission there; still never `contents` at any level, and never write; used only to let the gold-side `pr.open` see the private head, and pinned per role as `pr_app.fork_installation_id`. The fallback is written into the freeze text only if the test shows it is needed. Without it, the field doesn't exist." Section 10 item 2 repeats: "The fallback is added only if that check needs it."

> **PROPOSED s2.1 SENTENCE** (to be inserted only if check C5 fails):
>
> "Check C5 of the throwaway test-App stage showed that GitHub refuses `pr.open` (HTTP <404 or 422, as recorded>) when the head is a private fork and the token is minted for gold alone; the fallback is therefore part of this contract: each role whose fork is private pins a second `mator-pr` installation on the fork's account as `pr_app.fork_installation_id`, covering that role's fork only (selected repositories), whose effective permissions are `metadata: read` and nothing else (never `contents`, never any write); the Broker reads that installation by id at every `pr.open` and refuses, as 1.4.0 §2.3 does for any installation mismatch, if its App id, account id, selected repositories or permissions differ from the pin; and it mints from it only to let gold-side `pr.open` see the private head, never to write."
>
> If C5 passes, nothing is added and section 2.1 says "the throwaway test confirmed no fallback is needed" in its place (a one-line closure, the Architect's wording). ASK Q18: the refusal reason name (`ruleset_unverified` is reused here by reference to 1.4.0 §2.3; I did not invent a new one).

## 4. The Q10 fallback in the script set

Used only if the operator has no `matorclawson` browser session at the sitting. **What it costs:** a GitHub fork cannot live in its parent's account, so with everything under `rodriveracom` the second repository is a plain private repository, **not a fork**. It can host the publish App's installation and the ruleset checks (steps 1 to 4 of the page block, with the publish App installed on `rodriveracom` instead), but it **cannot test C5** (a private fork head), which is the main reason for the test. It does not remove the need for the `matorclawson` session for C5 later. Commands, as the operator: `python3 scripts/zk_owner_gold.py fallback-repo --execute`; install the publish App on `rodriveracom/zeoconnect-keymaster-testfork-b` only; `python3 scripts/zk_owner_gold.py fallback-rulesets --execute` (applies r3, r4, r5, r5b with the publish App's id read from the public endpoint). Seat probes for the fallback repository need push rights from a seat; none is granted, so only the read-back (owner-side) applies. Recommend: if the session is missing, finish the Apps and the gold, skip the fork steps, and re-sit when the session exists. Architect's call.

## 5. What was verified, what was not

Unchanged from v2 section 8 (doc URLs there), plus: the install-link preselect parameters are from the GHES 3.15 migration page only; `PATCH repos/{owner}/{repo}` with `archived: true` is the documented way to archive (https://docs.github.com/en/rest/repos/repos#update-a-repository), not run; a ruleset read needs no extra rights beyond read (done 2026-10-26 as matorclawson, status 200). No write was executed in preparing v3; scripts were run only in dry-run and `py_compile`.

## 6. Every ASK and gap left

ASK: Q17 (mirror check context and no integration id); Q18 (refusal reason name in the proposed s2.1 sentence); and the Architect's call on the Q10 fallback's loss of C5 (section 4). Q15's value arrives with the saved file; nothing to answer. gap (unchanged): the holder, importer route, holder-side revoke/destroy command (zeo-rt); the qualification command (zeoconnect seat); the s2.1 ruling after C5. C1 to C9 stay with the qualification command because they need a minted token.

## 7. Files in this folder

| File | Purpose | sha256 |
|---|---|---|
| `scripts/zk_common.py` | constants, ruleset builders (mirror default on), schema check, parameter-subset compare, `gh` wrapper (dry-run default) | `9fad7eee42eb3d6824aa38e8990bd12f98aa4c680a3ee047b41a94b9a303b16e` |
| `scripts/zk_manifest_flow.py` | local manifest page; never calls conversion; key/secret glance link | `2dcd5315ed0685bc742c12e27d505ed2326872e62401efc914db76dfee3edcd1` |
| `scripts/zk_owner_gold.py` | the one owner command (live readback, gold, rulesets), cleanup (archive), fallback | `f9200556cacf2a39fe815ad542714f6ed8c4f312ada6af098682254599a6bd37` |
| `scripts/zk_seat_stage.py` | repos, install links, fork rulesets, verify, probes, archive | `03da585de2ec45bc47e9be7e834771fbcf72c333517480da54e95229c1c1172d` |

This file's own hash is in the commit report, not here.
