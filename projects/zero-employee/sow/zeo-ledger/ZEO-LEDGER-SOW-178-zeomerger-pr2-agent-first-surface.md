---
sow: zeo-ledger
n: 178
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: 177
requested_by: "the Architect, msg-architect-20261012T121922Z-a1e38c, on the operator's directive of about 12:12 UTC: the audit's record_ref by 16:00 UTC, then a first agentic-experience PR to zeocouncil closing the costliest gaps"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeomerger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomerger-agentic
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 56ff6db8
last_head_work_repo: 714c976c
open_findings:
  - "SENT: the audit's record_ref to the Architect, SOW-176 at 9cffda64, sha256 564b41b7, well before 16:00 UTC"
  - "OPEN, draft: zeomerger PR 2, https://github.com/rodriveracom/zeomerger/pull/2 , head 714c976c, one commit on PR 1's approved head 82b964a2, which it doesn't change; with zeocouncil for review of 82b964a2..714c976c; a draft until PR 1 merges"
  - "CLOSES rules 2, 3, 4 and 9 of SOW-176's audit: -json with schemas zeomerger.pass/v1, keycheck/v1 and error/v1; exit codes 0 ok, 1 internal, 2 usage, 3 config, 4 key, 5 register, 6 busy, 7 journal, 8 GitHub, each naming its next action; help -json; AGENTS.md"
  - "STILL OPEN from the audit: rule 6 doctor, rule 7 next actions inside the library's own errors, rule 10 a committed pre-push hook; one PR each, after PR 2"
  - "CARRIED from SOW-177: zeocouncil's re-review of records/zeo-ledger at 56ff6db8; r18 beb660d5 approved with the Architect's corrections, carried by setup v14"
next_three_acts:
  - "zeocouncil: review zeomerger PR 2, and re-review records/zeo-ledger"
  - "ZEO-LEDGER: rebuild the single records super PR with records/zeo-ledger and Pomar f60910d8 once approved"
  - "ZEO-LEDGER: the rule 6, 7 and 10 PRs, one each"
ledger:
  - claim: zeomerger-pr2-agent-first-surface
    state: FINDING
    commit: zeomerger@714c976c
    check: "make verify in the zeomerger-agentic worktree at 714c976c: gofmt clean, go vet clean, go test -count=1 -race ./... ok in all six packages, including cli_test.go's exit-code, JSON and catalogue tests; the built binary exits 0 on help -json, 3 with a zeomerger.error/v1 object on a missing config, and 2 with the usage text on no arguments"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on zeocouncil's review of zeomerger PR 2 and of records/zeo-ledger · **Lifecycle:** DESIGN-MEMO

# ZEO-LEDGER SOW-178: zeomerger PR 2, the agent-first surface

The operator asked that every product be usable by an agent end to end. My audit of zeomerger (SOW-176) found rules 1,
5 and 8 already met. This PR closes the four gaps that cost an agent the most.

**PR:** https://github.com/rodriveracom/zeomerger/pull/2, head `714c976c`. It is one commit on PR 1's approved head
`82b964a2`, which it leaves unchanged. Because PR 1 isn't merged, the PR's diff against main also shows PR 1, so the
council reviews only `82b964a2..714c976c`. It stays a draft until PR 1 merges, so nothing merges the two together.

**What an agent gets:**
- **An exit code per kind of failure.** 2 usage, 3 config, 4 key, 5 register, 6 busy, 7 journal, 8 GitHub, with 1 for
  anything unexpected. Each failure prints its next action. A refused or held candidate is still data, and the pass
  exits 0.
- **`-json` everywhere.** One object per command, naming its schema. A failure prints an error object with its code,
  kind, message and next action, plus whatever a pass decided before it failed.
- **`help -json`:** the commands, flags, exit codes and schemas, so no one reads the source to learn the tool.
- **`AGENTS.md`:** what it does, the five commands, how to verify, and what it must never do.

**What doesn't change:** what the merger decides, when it merges, the key custody, and the journal's guarantee that no
receipt gets a second merge call. The library changes only add types for telling failures apart, and keep every
message byte-identical.

**Next:** one PR each for rule 6 (a `doctor` that checks every prerequisite with a next step), rule 7 (next actions in
the library's own errors) and rule 10 (a committed pre-push hook).
