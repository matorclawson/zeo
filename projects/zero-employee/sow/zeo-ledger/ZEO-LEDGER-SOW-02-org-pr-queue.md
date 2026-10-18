---
sow: zeo-ledger
n: 2
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-23
updated: 2026-09-23
requested_by: "ZEO-LEDGER-SOW-01-charter-2026-09-23.md (sha256 df1c31615cad45dff3b0a0d3456c21f9e364272c2df4bcb6d50436c222b5fa17, delivered as a file, not yet landed) section 3 step 1"
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini            # scutil LocalHostName reads Mac-mini; see drift D2
last_head_sow_repo: 2d04eeac    # local only at filing; records/zeo-ledger is not on origin yet, see drift D4
last_head_work_repo: 2d04eeac
anchors:
  - "ZEO-LEDGER-SOW-01-charter-2026-09-23.md sha256 df1c31615cad45dff3b0a0d3456c21f9e364272c2df4bcb6d50436c222b5fa17"
  - "RULING-NNN-records-have-one-home-R30-amendment-3-2026-09-23.md sha256 d0a1122b8104918440235d9bf4cea7bc34d495140efb8cf8836abf513d31370a"
  - "RULING-NNN-runtime-keeps-itself-running-R31-amendment-4-2026-09-23.md sha256 e1693eb23a1472ee265b38b651169ab22d01101eb88a1d5a7ef4d023cf840072"
  - "R-31 amendment 5, not in the inbox; read from org#729 comment 5803300862 by rodriveracom 2026-09-23T21:33:17Z, body sha256 2ae9950d612f92ec9868f79ba22041b8117784613b6f03ca9dfe8d907a2703b5"
  - "RULING-NNN-streams-run-under-zeo-R32-2026-09-23.md sha256 3b1260e9e1c9523a6a7c9423248b6c915df3c0257bf4521947bee9c7366b0537"
  - "RULING-NNN-briefs-R33-2026-09-23.md sha256 a00415ce0819d18fa161012b0727bf5cd66b3bcab127d73016b1a266cff9da56"
  - "records/zeo-rt 61df0d68 ZEO-RT-SOW-20-org-queue-blocked-on-ci-zeo-org.md"
next_three_acts:
  - "operator: answer the queue list below in one reply, one mark per PR"
  - "operator: restore git transport for this seat, or name the push route; until then records/zeo-ledger is local only"
  - "after ZEO-RT reports re-pin 2 live: read ci/zeo/org on #733 798cddb9 from the API; merge #733 on the operator's approval of that head; then per marked PR, one at a time: update-branch, wait for ci/zeo/org, operator approves the new head, merge"
ledger:
  - claim: l0-queue-listed
    state: FINDING
    commit: 2d04eeac
    check: "projects/zero-employee/evidence/zeo-ledger/ZEO-LEDGER-SOW-02/queue.txt and pr-726.txt, pr-727.txt, pr-731.txt, pr-733.txt: gh api pulls?state=open lists exactly four open PRs, 726 727 731 733; each is behind_by 0 against main ae2f9108, mergeable true, mergeable_state blocked, approved by rodriveracom on its current head, and has check-runs total_count 0"
  - claim: l0-required-check-is-ci-zeo-org
    state: FINDING
    commit: 2d04eeac
    check: "evidence ruleset-main.txt: ruleset 21196718 on refs/heads/main requires context ci/zeo/org, integration_id 4796237, strict, bypass_actors null, current_user_can_bypass never, allowed_merge_methods merge, dismiss_stale_reviews_on_push true, require_last_push_approval true; queue.txt: the last ci/zeo/org check-run anywhere is on main ae2f9108, app zeo-delivery 4796237, completed 2026-09-16T14:15:02Z"
  - claim: l0-publisher-not-running
    state: FINDING
    commit: 2d04eeac
    check: "evidence ci-zeo-org-publisher.txt: launchctl print gui/501/org.zeroemployee.zeo.ci.server.org.20260914 reads state not running, runs 1, last exit code 0; independently confirms ZEO-RT-SOW-20"
  - claim: l0-no-credential-in-queue
    state: FINDING
    commit: 2d04eeac
    check: "evidence content-scan.txt: credential-pattern scan of every added line in the four PR heads against base ae2f9108; 0 hits in 726, 727 and 733; the 10 hits in 731 are all the substring sk- inside slugs such as ask-claude-to; largest file 784671 bytes, under the 1 MB evidence limit"
---

**Created:** 2026-09-23 · **Last-updated:** 2026-09-23 · **Status:** `FINDING` · **Lifecycle:** RECON · **Rev:** a

# ZEO-LEDGER-SOW-02: the org PR queue

This is L-0 step 1 of the charter (`ZEO-LEDGER-SOW-01`, §3): the org repo's open PR queue, read-only, with one recommendation per PR. Nothing has been closed, updated or merged. The operator answers the list in one reply (charter §3.2).

The answer does not unblock a merge today. **No org PR can merge until re-pin 2 is live** (R-31 amendment 5, confirmed below). The answer lets each merge run the moment re-pin 2 lands.

## 1. The queue

All readbacks are from the GitHub API at 2026-09-23 21:32–21:34Z, as `matorclawson` (evidence `pr-<n>.txt`, `queue.txt`). `main` is `ae2f9108`, the merge of #709 at 2026-09-14T22:20Z. **There are exactly four open PRs.** Every one of them:

- is based on `ae2f9108` and 0 commits behind `main`, so it has no conflict with `main`;
- is `mergeable: true`, `mergeable_state: blocked`;
- is approved by `rodriveracom` on its current head;
- has **no `ci/zeo/org` check-run** (`total_count 0`), which is the required check.

The author login is `matorclawson` for all four, because all seats on this host use that GitHub identity. The branch prefix names the session that opened each PR.

| # | Opened (age at 21:33Z) | Branch (author session) | Head | What it changes | Woodpecker context | Author running? | Recommendation |
|---|---|---|---|---|---|---|---|
| 726 | 2026-09-22 14:37Z (31 h) | `master/sovereign-agent-ch05-colab-evidence-20260922` (sovereign-agent master seat) | `69f1d7a9` | 8 files added under `projects/sovereign-agent/evidence/ch05-colab-llm-memory-20260922/`, 537 lines | pending since 09-22 14:37Z | not listed; the seat's last handoff is dated 09-22 | **merge** |
| 727 | 2026-09-22 15:46Z (30 h) | `master/sovereign-agent-book-colab-llm-evidence-20260922` (sovereign-agent master seat) | `1fd2e39b` | 26 files added under `projects/sovereign-agent/evidence/book-colab-llm-20260922/`, 3810 lines | pending since 09-22 20:45Z | not listed | **merge** |
| 731 | 2026-09-23 17:44Z (4 h) | `codex/profrod-comic-recon-20260923` (a Codex session, working org#730) | `5dfe7a45` | 5 files added: `projects/ducktyper/sow/profrod-comic-prc/` (1), `projects/profrod-site/sow/profrod-comic-prs/` (1), `projects/profrod-site/recon/profrod-comic-phase0-20260923/` (3); 35500 lines, mostly `census.json` (784 671 bytes) | pending since 09-23 17:44Z | UNKNOWN: ListAgents does not see Codex sessions | **merge, if the operator confirms Q1** |
| 733 | 2026-09-23 20:34Z (1 h) | `zeo-rt/org-ci-venue-20260923` (ZEO-RT) | `798cddb9` | 1 line in `.woodpecker/owned-corpus-governance-v7.yml` (pool move) | success 20:37:26Z, on agent 4 | yes: `zero-employee-da`, idle | **merge first**, once it carries `ci/zeo/org`. ZEO-RT asked that nobody update its branch; it is current with `main`, so it needs no update |

"Author running?" reads the Claude Code session list (evidence `sessions-running.txt`). Two peer sessions are live: ZEO-RT (`zero-employee-da`) and DuckTyper (`ducktyper-b0`).

No PR is recommended for closing. None is superseded: each adds only new files in its own directory, and no two touch the same path.

**Q1 (#731), for the operator.** #731 records work you directed in org#730. Two rulings touch its paths, and neither clearly holds it back:

- It writes into `projects/ducktyper/`. R-9 keeps DuckTyper's records from me. Merging another session's PR is not me editing them, but I have not read R-9 itself, so its reach here is UNKNOWN.
- It writes into `projects/profrod-site/`. R-32b says a project owned by another org does not start until its records home is ruled. The PR predates R-32, and `projects/profrod-site/` already exists on `main`.

Mark #731 "merge" and I treat both as not holding it. Mark it "ask" and I file the question for the elders.

**#726 and #727, for the record.** `projects/sovereign-agent/` already exists on `main`, and both PRs predate R-32b, so I recommend merging them as they are.

## 2. Why nothing can merge today

- **The required check is `ci/zeo/org`, not the Woodpecker context.** Ruleset 21196718 is the only ruleset, and it applies to `refs/heads/main`. It requires `ci/zeo/org` from app 4796237 (`zeo-delivery`), with the strict policy. It lists no bypass actors, and `current_user_can_bypass` reads `never` (evidence `ruleset-main.txt`).
  - This contradicts the charter §2, R-31 through amendment 4, and my launch prompt, which all name `ci/woodpecker/pr/owned-corpus-governance-v7` as the required check. The live state wins (drift D1).
- **The last `ci/zeo/org` in the repo** is the check-run on `main` `ae2f9108`, completed 2026-09-16T14:15:02Z (evidence `queue.txt`).
- **Its only publisher is not running.** `launchctl print gui/501/org.zeroemployee.zeo.ci.server.org.20260914` reads `state = not running`, `runs = 1`, `last exit code = 0` (evidence `ci-zeo-org-publisher.txt`).
  - This independently confirms ZEO-RT-SOW-20 (records/zeo-rt `61df0d68`).
  - I have not read that server's plan or publisher policy. ZEO-RT's statement that it would refuse every open PR stands on ZEO-RT's evidence, not mine.
- **R-31 amendment 5 rules the fix.** Its text is the operator's comment on org#729, id 5803300862, body sha256 `2ae9950d…`. It is not in my inbox. The ruling:
  - **the fix:** a replacement org-repo server, the sixth slot of re-pin 2, which posts `ci/zeo/org`. Its plan pins agent 4 and #733's workflow digest. Its publisher policy admits authors `matorclawson` and `rodriveracom`, required reviewer `rodriveracom`, prefixes `master/`, `codex/`, `zeo-rt/`, `zeo-ledger/` and `records/`, and all paths;
  - **no ruleset change;**
  - **"Until re-pin 2, no org-repo PR can merge"** (comment lines 181–190).

  Every prefix in the queue (`master/`, `codex/`, `zeo-rt/`) is on that list.

## 3. What happens after re-pin 2, under the live ruleset

The ruleset sets three flags: `strict`, `dismiss_stale_reviews_on_push` and `require_last_push_approval`. Together they change the charter's §3 sequence in one way the operator should know before marking:

1. **#733 first.** It is current with `main`, so no push is needed. When the new server posts `ci/zeo/org` on `798cddb9`, the operator's existing approval of that head still stands. I read both from the API and merge with a merge commit.
2. **Then every other marked PR is behind `main`.** Strict requires it to be up to date, so I run `gh pr update-branch`. That push **dismisses the operator's approval**.
   - The charter §3.5 says an approved PR gets nothing more pushed to it. All four PRs are already approved, so §3.3 (bring `main` in) and §3.5 cannot both hold.
   - R-31 amendment 5, item 4, gives me the update. I read the operator's "merge" mark as authorizing that one push. Each updated PR then needs a **fresh approval on its new head**.
   - I do the PRs one at a time: update, wait for `ci/zeo/org` on the new head, notify the operator, and merge once he has approved that exact head.
   - Only I move `main`, and I update each PR just before its own approval. So each PR costs one re-approval, with no repeats.
3. **Re-approvals:** up to three (#726, #727, #731), each after that PR's own `ci/zeo/org` run.

## 4. Drift found at boot (live state wins)

- **D1. The required check.** The live check is `ci/zeo/org`; the charter §2, R-31 amendments 1–4 and the launch prompt say otherwise. See §2.
- **D2. The host name.** `scutil --get LocalHostName` returns `Mac-mini`, not `matormini`, and ComputerName is `Mac mini`. I take this host as matormini (evidence `live-state.txt`).
- **D3. Branch upstream.** `records/zeo-ledger` tracks `origin/main`, not `origin/records/zeo-ledger`.
- **D4. The records branch is not on origin, and this session cannot push.**
  - The only `records/*` refs on origin are `records/pomar` (`f0edbb50`) and `records/zeo-rt` (`61df0d68`).
  - Git transport is disabled in this session: `GIT_ALLOW_PROTOCOL=file`, `GIT_SSH_COMMAND=/usr/bin/false`, `ZEO_TMUX_SEAT=inactive`. That is the fail-closed default of `~/.local/bin/zeo-tmux-seats.py` (`activation_text`, lines 148–168) when seat activation fails.
  - The gh CLI does work as `matorclawson`.
  - Until the operator restores the seat or names a push route, this SOW and its evidence are local only, which under R-30a means they are not yet durable.
- **D5. The queue is complete at four.** The charter §2 expected more than #726, #727 and #731. The only other open PR is #733.
- **D6. R-31 amendment 5 reached me only as a GitHub comment,** relayed by ZEO-RT. It is cited here by comment id and sha256 (§2). It should come to the inbox as a file, for landing (R-30h).

## 5. Approval capacity (R-32c)

Streams waiting on an operator approval now:

- **ZEO-RT:** zero-employee #149, and re-pin 2 at the screen.
- **ZEO-LEDGER:** this list, and the push route (D4).
- **DuckTyper:** UNKNOWN from here.

That is at most three streams, so this request is within the limit.

## 6. Resume pointer

A fresh ZEO-LEDGER session:

1. **Durability.** Check that `records/zeo-ledger` on origin contains `last_head_sow_repo`. If it does not, D4 is still open.
2. **Answer.** Read the operator's reply to this list. It is filed in my next SOW.
3. **Re-pin 2.** Wait for ZEO-RT's word that re-pin 2 is live, then run §3.
4. **L-A.** The records recon (charter §5) needs no approval and goes ahead meanwhile.

Evidence: `projects/zero-employee/evidence/zeo-ledger/ZEO-LEDGER-SOW-02/`, with `SHA256SUMS`, committed at `2d04eeac`.
