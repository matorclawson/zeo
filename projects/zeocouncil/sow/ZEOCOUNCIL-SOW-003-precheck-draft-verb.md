---
sow: zeocouncil
rev: d
n: 3
schema_rev: 17
genre: sow
project: zeocouncil
created: 2026-10-16
updated: 2026-10-16
supersedes: c
requested_by: "the operator, through the Architect (msg-architect-20261016T123545Z-008125); rev b answers the Architect's reviewer (msg-architect-20261016T125840Z-167be8) and the Architect's rulings (ans_16df870fa38a53a0); rev c applies his single answer ans_0618db8379b7bc87 (one_ready_pr refuses in the lint, info at intake; the waiver audit lives in the shared survey store, not the council journal); rev d puts section 2 in intake's exact order (the reviewer, msg-architect-20261016T132804Z-7cdea0)"
status: PROGRESS
lifecycle: DESIGN-MEMO
issue_first: false
done_when: "a PR on rodriveracom/zeocouncil merged (named by its merge commit) that adds POST /v1/precheck and its client, the intake refusals for title and body_sow, pinned repository ids in the config, and the rule functions shared by checkPR and precheck, each rule with a refusing fixture and a killed mutation; installed in the lane install after step 2e and the f0864055 packet, before any rename; read back live"
restaufwand: "the reviewer's delta check of rev b; the build PR (about 1.5 coarse units with the intake change); the lane install; the readback"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeocouncil
branch: zeocouncil/records-checkpoint-20261015
last_host: matormini
last_head_sow_repo: 28fdc44cf36adfb3e9f83d77f1dfac7f30d440b7
open_findings: []
next_three_acts:
  - "the Architect: sign off rev d's delta (section 2 order and the P3s), with no second review round"
  - "zeocouncil: build one PR against SOW-08 rev d (records/zeoarchitect@ca1444ab, 7b33e76a)"
  - "before the install: list open PRs without sow: or with a bad title and tell their owners; then the lane install after step 2e and f0864055"
ledger:
  - claim: precheck verb designed, rev d
    state: PROGRESS
    check: "this memo; interface agreed with zeoarchitect (SOW-08 Rev1, A1-A9, rev c confirmed); rulings (a), (b) and ans_0618db83 applied; reviewer findings P1 a-c, P2 a-f, P3 answered in sections 2-6"
---

# ZEOCOUNCIL SOW-003 rev d: the precheck verb, and intake using the same rules

Display ref: **ZEOCOUNCIL SOW-003**. The PR rules have one home, serve's lane. This SOW exposes them for a PR that doesn't exist yet, AND makes intake enforce the same title and body rules, through the same functions. `zeo pr lint`, `zeo pr open` and the pre-push hook (zeoarchitect SOW-08 Rev1) call it and add no rule of their own.

## 1. What gets built (one PR)

1. **Rule functions.** Each rule is one function over a small input struct. checkPR is the first refusal of that list in today's order. precheck evaluates the whole list. Codes and reasons for the existing rules stay byte-identical.
2. **Intake gains title and body_sow (ruling a).**
   - ghapi.PR gains `Title`, which is read in the same PR request, so there's no new call.
   - checkPR calls the SAME `ruleTitle(pr.Title)` and `ruleBodySow(pr.Body)` after `prefix`, refusing `title` or `body_sow`.
   - one_ready_pr is reported at intake as info in the decision (intake:false) and never refuses there. That's the ruling.
3. **`POST /v1/precheck`** on the existing loopback listener, and **`zeocouncil precheck --draft …`** as its client (flags as SOW-08 Rev1 §2).
   - Exits: 0 when every rule is ok, info or skipped; 3 when any rule refuses, with the document complete; 6 when serve is unreachable, answers 5xx, or rate-limits; 2 usage.
   - The client holds no credential.
4. **Pinned repository ids (ruling c).** The config gains `repo_ids: {"owner/name": N}` for every served repository, both names of a renamed one included; they're also needed for rename-proofing. The shipped config's pin moves in the same commit.
   - The GitHub-reading rules use serve's EXISTING installation reader for that pinned id only.
   - For a repository with no pinned id, those rules return `skipped: no pinned repo_id`. No new token, no unscoped read.
5. **The hook-waiver audit is NOT built here** (the Architect, ans_0618db8379b7bc87). The audited pre-push override is journalled in the shared survey store (zeoarchitect SOW-08 rev c; Runtime reviews the table and the event name) and shown by `zeo survey`. One home. Serve gets no waiver endpoint and no journal event; intake has no waiver path and stays the gate. The precheck surface writes nothing.

## 2. Rules, in intake's exact order (ids pinned; they may grow, never be renamed)

The order is decide's at gold main f0864055: the scope check before any read (lane.go:337-341), then readPR (lane.go:343, 501-506), then checkPR (lane.go:510-548), then provenance (the commit arm). precheck reports the rules in this order, and its first `refuse` is intake's first refusal (section 5).

| # | id | refuses when | GitHub read | intake |
|---|---|---|---|---|
| 1 | unlisted_repo | the repo isn't in the config (either name of a renamed repo counts). Decide refuses it BEFORE any GitHub read (lane.go:339). precheck likewise reads nothing for it: every later rule that reads GitHub returns `skipped`. (checkPR's own unlisted_repo arm, after architect_own, is unreachable from decide and stays only for checkPR's direct callers) | no | true |
| 2 | no_installation | mator-approver isn't installed on the repo (pinned id); decide's readPR | yes | true |
| 3 | draft | precheck: never refuses; a would-be draft is `info: ignored until ready`. Intake REFUSES a draft PR (lane.go:518) | no | true |
| 4 | base_ref | the base isn't `main` | no | true |
| 5 | not_fork | the head repo isn't ForkOwner/<name>, unless the repo is provenance-exempt and the head is in the repo. With no `--head-repo`, the client sends the remote being pushed to (the hook) or the clone's push remote (lint/open) when it can parse one; otherwise `skipped: head repo not given`, never ok by default | no | true |
| 6 | prefix (no seat) | the head branch has no seat prefix (lane.go:532-535) | no | true |
| 7 | architect_own (branch arm) | the prefix is the Architect's, in the interim (lane.go:536-538). It comes BEFORE the listed-seat arm, so `architect/x` on a repo that doesn't list architect stays architect_own, as today | no | true |
| 8 | prefix (seat not listed) | the seat isn't listed for the repo (lane.go:543-548), the #256 case | no | true |
| 9 | title | empty, more than 200 RUNES (Go utf8.RuneCountInString), or containing a control character (unicode.IsControl). Why 200: GitHub allows 256, and 200 keeps the title whole in a zmsg subject and a RESULT line. Intake runs it in checkPR right after rule 8 | no | true (ruling a) |
| 10 | body_sow | no line matches `^sow:[ \t]+\S`, matched multi-line after normalising CRLF to LF. The branch name never counts. Intake runs it right after title | no | true (ruling a) |
| 11 | architect_own (commit arm) | one predicate, `commitsByArchitect([]Commit, logins)`, used by intake's provenance AND by precheck over base...head, only when head_sha resolves on the head repo. A compare that isn't complete (GitHub caps it at 250 commits) is `info: incomplete, intake checks`, never ok | yes | true |
| 12 | one_ready_pr | another open, non-draft PR in the repo has a head branch with the same seat prefix (a PR with this same head branch is excluded). Lint REFUSES (the audited hook waiver applies); intake reports it as INFO (ans_0618db8379b7bc87) | yes | false (info) |

prefix keeps ONE id with two arms (6 and 8), as serve has today; the reason text says which arm. The branch-only form (the hook: no title, body or sha) reads nothing from GitHub. Rules 2, 9, 10, 11 and 12 return `skipped: not asked`.

What changes at intake with this SOW, and nothing else: rules 9 and 10 are new refusals after rule 8, and rule 12 appears as info. No existing code moves position.

## 3. Output: zeocouncil.precheck/v1

`{schema, repo, repo_id, head_branch, head_repo, head_sha, rules: [{id, result: ok|refuse|info|skipped, reason, intake}], ok, config_digest, serve_version, checked_at}`.

- ok is true only when no rule refuses.
- config_digest is the sha256 of the config bytes plus the policy bytes loaded at serve START. It is not re-read, so it names the rule set actually in force.
- help --json lists both verbs, the flags, the exits and the schemas.
- Privacy, noted: one_ready_pr names another PR by number and branch. The served rodriveracom repositories are private, so these are visible to the seats (who can all read them), not public.

## 4. Rate limits and quota (reviewer P1 b)

- precheck has its OWN limiter, separate from decide's per-peer limit (perPeerPerMinute = 30). On loopback every caller is one peer, so sharing decide's limit would let lint traffic starve decide.
- The precheck limiter has two buckets: branch-only and body-only forms, 120 a minute; GitHub-reading forms, 10 a minute AND 100 an hour.
- Each GitHub-reading call makes at most 3 reads (installation, the open-PR list, one compare), so the worst case is 300 an hour out of the installation's shared 5,000.
- Over the limit: 429, and the client exits 6, saying so.
- Test: with the precheck limiter saturated, a valid decide is still served, and decide's own limiter never counts precheck calls.

## 5. Tests and the gate (make verify; reviewer P2 c-f)

- Per rule: a refusing fixture and a passing one. The #256 case is a prefix fixture. body_sow covers absent, present at a line start, CRLF, and present only in the branch name (which refuses). title covers empty, 200 vs 201 runes (multi-byte), and a control character.
- Equivalence: for every ready-PR fixture, decide's first refusal (scope check, readPR, checkPR, provenance, in that order) equals precheck's first `refuse` in section 2's order. The draft fixture is the one defined exception: intake refuses `draft`, precheck reports `info`, and the test states it. Fixtures include `architect/x` on a repo that doesn't list architect (architect_own, not prefix) and a seat listed elsewhere (prefix, the #256 case).
- The endpoint writes nothing: the reader double's Post fails the test if called; the journal and register are byte-identical before and after a precheck run; serve's log line for a precheck holds neither the title nor the body.
- unlisted_repo stops before any read: a reader double that fails the test on any call.
- not_fork without a head repo is `skipped`, never ok.
- Commit arm: an incomplete compare gives `info`; and a mutation making it ok is killed.
- Intake: a PR without `sow:` is refused `body_sow`; an empty title is refused `title`; one_ready_pr appears as info and never refuses.
- No waiver route exists in serve: POST /v1/hook-waiver is 404, and the journal and register are untouched by any precheck call.
- Mutations: one per rule (removed, inverted, narrowed), each killed; plus "GitHub read failure → ok", killed.

## 6. Coverage, migration and order

- Coverage: doctor's installation-coverage check also compares the pinned `repo_ids` with the App's installation listing, and names any served repository whose pinned id is missing or differs.
- Migration: after the install, any OPEN PR whose body has no `sow:` line, or whose title breaks rule 9, is refused at its next decide. Before the install, the council lists those PRs from the survey and sends each owner one line, so nobody meets the new refusal blind.

### Order

- After the reviewer's delta check, one build PR on rodriveracom/zeocouncil against SOW-08 Rev1.
- It ships in the lane install AFTER step 2e and the f0864055 packet (#29–#31), and BEFORE any rename, as the Architect ruled.
- The config change (repo_ids, a new config pin) and the intake change both ride that install.

Not done: no code in this SOW.
