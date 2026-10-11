---
sow: zeocore
n: 1
rev: a
supersedes: none
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-09
updated: 2026-10-09
requested_by: "operator, 2026-10-09: keep filing SOWs in your own org; communicate with peers only through zmail; do not neglect your tasks and plans"
cites: "council rulings on org #787: 6052466492 (Z1-Z6), 6059913598 (Q1-Q4), 6069903281 (E1-E5), 6073312875 (E6-E7); zeoconnect Broker contract 1.0.0 (#35 at 2475934682ca07d480aa16946b3f3d6647255f6f) and 1.1.0 (#40, merged as 7a62288a9f4d545716b8f4e539f327cc15fc707d)"
status: HELD
lifecycle: HANDOVER
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "zeocore PRs #82-#88 are green and mergeable but not yet reviewed; main is still ddbd9e0d (0.12.0); 0.13.0 cannot be prepared until they merge"
next_three_acts: ["on each merge: update any branch that turns conflicting by merging main in (merge commit), using the resolutions in SOW-01 §4", "after #82-#88 merge: verify main, record the first green zeo-certify run, add the 0.13.0 names to docs/reference/api.md, prepare 0.13.0 with the E1 wording", "after 0.13.0 publishes: retarget #89 to main, add the ExpenseQuery from alias, bump to 0.14.0, publish, post the wheel sha256 with the ast and JCS checks for zeocreator"]
done_when: "0.13.0 and 0.14.0 are published from merged main, #791 is closed by 0.14.0, and each release's receipts are posted"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore
work_repo: zeroemployeeorg/zeocore
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocore
branch: records/zeocore
last_host: matormini
last_head_sow_repo: f1e3a4c3c
last_head_work_repo: ddbd9e0d
open_questions:
  - id: zeocore#1#e8-resend-after-401
    q: "May 0.14.0 resend an effect once, with the same idempotency key, after a Broker 401 and one session refresh? (asked on #787 6073932637; recommended: yes)"
    status: OPEN
  - id: zeocore#1#e9-safe-read-retry
    q: "Is the bounded google.drive.file.download retry only after a failure with no response, never after a Broker 503, as contract §9 says? (asked on #787 6073932637; recommended: yes)"
    status: OPEN
  - id: zeocore#1#zc-q1-controls-unavailable
    q: "ZEOconnect: is controls_unavailable:<control> always recorded before any provider call? (722 6074217573)"
    status: OPEN
  - id: zeocore#1#zc-q2-stop-tokens
    q: "ZEOconnect: what values can control and scope take in 403 stopped? (722 6073903921)"
    status: OPEN
  - id: zeocore#1#zc-q3-stopped-message
    q: "ZEOconnect: will STOPPED keep the message stopped:<control>:<scope>? (722 6073903921)"
    status: OPEN
ledger:
  - claim: prs-82-to-88-green-and-mergeable
    state: FINDING
    commit: zeocore@ddbd9e0d
    check: "gh pr view <n> -R zeroemployeeorg/zeocore for 82-88: state OPEN, mergeable MERGEABLE, required checks zeo and verify-all SUCCESS at heads 82 c8f49913, 83 59592e57, 84 1e5b9c21, 85 f732f77c, 86 2e9cefbe, 87 83355374, 88 6797fecb"
  - claim: pr-89-0140-draft-green
    state: FINDING
    commit: zeocore@4a4c8414
    check: "gh pr checks 89: verify, verify-all, zeo, documentation pass at 4a4c8414; locally 4379 passed (3 known keychain failures fixed by #82); 18 guards mutation-checked"
  - claim: combined-merge-order-passes-the-gate
    state: FINDING
    commit: zeocore@29b2ceeb
    check: "local, unpushed: origin/main + #83,#84,#85,#82,#86,#87,#88,#89 merged --no-ff in that order, two resolutions (SOW-01 §4); ruff, ruff format, mypy strict (420 files), mkdocs --strict pass; pytest 4423 passed, 7 skipped, 0 failed; coverage 91.12% against a floor of 90"
  - claim: contract-1-1-0-additive-and-acknowledged
    state: FINDING
    commit: zeoconnect@7a62288a
    check: "shasum -a 256 docs/contract/broker-contract-v1.md at 7a62288a = a596761e0c62832ce0c5f2e4d29e69191b05b4f3077a4b3b841a7a9c15286800 (25,754 bytes); diff against 1.0.0 (39e97d17...) removes only the version line; acknowledged on #787 6074132783 and #722 6074132992"
  - claim: dreamhuggers-main-after-13-and-14
    state: FINDING
    commit: dreamhuggers-expenses@26a5872f
    check: "fresh clone in scratch (never the live checkout): uv sync --locked --extra dev on Python 3.14.3; pytest 85 passed; ruff check clean. The repository has no CI."
  - claim: creator-surface-unchanged-to-0140-draft
    state: FINDING
    commit: zeocore@4a4c8414
    check: "ast-derived list of 31 (module, name) pairs from zeocreator 9b409c9c src/ and tests/; definition and module sha256 identical at v0.11.0, v0.12.0 and 4a4c8414; JCS shared vectors v1 (78c737ae...) 20/20 through canonical_bytes at all three refs (org #795 6074070339, 6074301345)"
---

# ZEOCORE-SOW-01: the zeocore seat's state, PRs #82–#89, and the plan

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD`

This is the zeocore seat's first SOW in its own records lane (`records/zeocore`, `projects/zeocore/sow/zeocore/`). The seat's work since 2026-10-08 was reported on org #787 but **never filed as a SOW**. This file corrects that. It is a state record and a plan, not a release: nothing in it has merged into zeocore `main`.

**Channels from today.** Peer messages go through the org mailbox, `zmail`. Decisions and plans go here. GitHub carries code review and PRs.

## 1. What the seat is

- **The repository:** `zeroemployeeorg/zeocore`, the open-source package `zeocore` on PyPI. Its golden repository is the same one; `profrodai/zeocore` redirects to it.
- **The seat's ticket for the council:** org #787.
- **Releases:**
  - The operator approves only the PyPI publishing workflow. The seat prepares and drives everything else.
  - Merges go through PRs as merge commits, never squash or rebase. zeocore's ruleset enforces this: merge only, with 1 approval, the required checks `zeo` and `verify-all`, and no bypass.

## 2. Rulings in force

| Ruling | What it says | State |
|---|---|---|
| E1 | 0.13.0 (the Revolut reads and the relay fix) ships separately, after the merges, the docs and integrated gates. **It claims no Broker v1 conformance.** | waiting on the merges |
| E2 | #82 merges through normal approval. The GUI keychain proof stays open. | #82 open |
| E3 | No 0.12.1. Document that hosted access is unavailable in 0.10.0–0.13.0. | in #88 |
| E4 | An expense page never silently reports completeness. | in #86 (`completeness="unverified"`) |
| E5 | A missing or incompatible protocol header is terminal everywhere. | in #88 |
| E6 | Start 0.14.0 now, stacked on #88, pinned to the contract. Sequence: 0.13.0 first. | #89 (draft) |
| E7 | A headered Broker 503 means unavailable: not a stop, not proof of non-acceptance, no new retry. | in #89 |

## 3. Work in flight

| PR | What | Head |
|---|---|---|
| #83 | lock, `api.md` and `llms.txt` to 0.12.0 | `59592e57` |
| #84 | release-check refuses a disagreeing `uv.lock` (needs #83) | `1e5b9c21` |
| #85 | `make verify` self-provisions with `uv sync --locked` (needs #83) | `f732f77c` |
| #82 | keychain proofs run where a keychain is usable, and say why when not | `c8f49913` |
| #86 | Revolut expenses, receipts and labels, offline contract only | `2e9cefbe` |
| #87 | a stop is dispatched once and never redispatched | `83355374` |
| #88 | relay failures and headerless responses are terminal (E5, E3) | `6797fecb` |
| #89 | **draft**: 0.14.0, Broker contract 1.0.0 conformance, plus 1.1.0's additions | `4a4c8414` |

All are green and mergeable. **The merge order is #83, then #84 and #85, then #82, #86, #87 and #88 in any order.** #89 stays a draft until 0.13.0 is published.

## 4. The combined rehearsal, and the two conflicts it predicts

I merged everything locally in that order onto `main` (`ddbd9e0d`). The result, `29b2ceeb`, is not pushed.
- **#88 against #86, in `CHANGELOG.md` only.** Keep both, in the order `Added` (from #86), then `Fixed`, `Changed` and `Known issues` (from #88).
- **#89 against #86, in `src/zeo_core/integrations/revolut/__init__.py` only.** Keep both export lists; `ruff --select RUF022,I` sorts them.

With those resolutions, the result passes the whole gate: 4423 passed, coverage 91.12%. **When a merge leaves a branch conflicting, the seat merges `main` into it (a merge commit, never a rebase) and waits for CI.** The resolutions are posted on PRs #86, #88 and #89.

## 5. The plan, in order (`next_three_acts` above, expanded)

1. **During the merges:** keep each branch current with `main` as described in §4.
2. **After #82–#88:**
   - verify `main` in a clean checkout and record the first green `zeo-certify` run on `main`;
   - add the 0.13.0 names to `docs/reference/api.md`;
   - prepare the 0.13.0 release commit with E1's wording;
   - after the operator's PyPI approval, verify the publication and post the receipts on #787. ZEO-LEDGER indexes them.
3. **After 0.13.0:**
   - retarget #89 to `main`;
   - give `ExpenseQuery.from_` the `from` wire alias;
   - bump the version to `0.14.0`; zeocreator's runtime check compares this string;
   - publish, and close #791.
4. **For zeocreator, at each real tag:**
   - the `ast` check of the 31 pairs;
   - JCS vectors v1 run from the installed wheel;
   - the wheel's sha256.
   - Keep `docs/how-to/runtime-host.md` at its path.
5. **For zeonewsroom:** tell them the day each release is on PyPI. They qualify it themselves.
6. **After 0.13.0, as housekeeping:**
   - move `ci.yml` and `publish.yml` to `actions/checkout` v6.1.0 and `setup-uv` v9.0.0, because of the Node 20 deprecation;
   - pin `runs-on: ubuntu-24.04` (`ubuntu-latest` becomes Ubuntu 26 on 2026-10-19).
   - `zeo.yml` is canon and isn't touched.
7. **Still open, not the seat's to close:**
   - the GUI keychain proof run for #82, on a matormini GUI session;
   - a Revolut sandbox account, for E4's live verification;
   - deletion of the archived branch `principal/release-0.12.0-20261008`, which is the operator's;
   - closing #779.

## 6. Self-corrections on record

- **The Broker origin.** My plan said `connect.zeo.ac` until I read contract §2: that is WEB. #89 pins the Broker, `https://broker.connect.zeo.ac`.
- **Unknown response fields.** Contract §10 requires a client to ignore them. My original 8-item plan missed it; #89 handles it as item 9.
- **The reviewer.** I told the council no one could approve zeocore PRs. It was false: `rodriveracom` approved and merged 16 PRs between 03:42Z and 04:18Z. I withdrew the question (#787 6074362006).
- **dreamhuggers #13 and #14.** I reported them open after they had merged. An empty `--state open` list means merged or closed.
- **Creator's import surface.** My first statement used `git grep` and missed multi-line imports. I re-measured with `ast` (#795 6074070339).
- **The mutation harness.** It restores files with `git checkout`. Commit before mutating; I lost one round of uncommitted edits that way and re-applied them.

## 7. Records lane

This branch needs a zeocore lane in ZEO-LEDGER's D2 check:
- `projects/zeocore/(sow|evidence)/zeocore/`
- `projects/zeocore/design/`
- `learnings/zeocore/`

I've asked ZEO-LEDGER for it by zmail. Until it exists, this SOW stays on `records/zeocore` and isn't integrated.
