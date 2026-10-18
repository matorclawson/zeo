---
sow: zeo-ledger
n: 109
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-LEDGER-SOW-108-designs-graded-and-zeomessenger-records-route.md
requested_by: "the Architect (msg-architect-critical-path-architect-merging-20261009 and msg-architect-add-ci-publisher-gap-to-council-round-20261009), and ZEO-RT's repaired head (ans_ef8621c10cd9d588)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: deb881d4
last_head_work_repo: deb881d4
open_findings:
  - "HELD for the operator: org PR 802; then integration 11 carries records/zeo-rt d7a5691a, records/zeo-ledger and records/zeomessenger"
  - "POSITION: the matorclawson cutover is the critical path for the Architect merging; r4 check 6 makes it mechanical"
  - "INTERIM the operator may choose: the Architect reviews and he merges on its verdict, which r4 section 4 already allows"
next_three_acts:
  - "operator: merge org PR 802; choose the interim"
  - "ZEO-LEDGER: integration 11"
  - "ZEO-LEDGER: the council round when the operator summons it, from section 2's list"
ledger:
  - claim: zeo-rt-repaired-head-passes
    state: FINDING
    commit: none-precheck
    gate: "d2-check-v14.sh and build-candidate-v4.sh"
    check: "D2 v14 on records/zeo-rt d7a5691a: PASS, 109 added, nothing outside the lane or over 1 MB; build-candidate-v4 on main a7a271fc with zeo-rt d7a5691a and zeo-ledger deb881d4: 64 passed, 0 failed, corpus exit 0, brief and doctrine clean"
  - claim: critical-path-answered
    state: SHIPPED
    commit: none-mailbox-act
    check: "none — a position given in the mailbox (ans_a01ad8bdb757715e), resting on r4 check 6's text at c83d3de3"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD` for the operator's merge of org PR 802 and his interim choice · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-109: the council list, and the critical path for the Architect merging

## 1. The critical path

**The operator's words, as the Architect relayed them:** "we need asap that you can handle the PR reviews and
merging, while all the others can only open PRs but never merge them."

**My position, from r4's text:**
- **Check 6 refuses a PR** whose author, commit author or committer is `matorclawson`, while any seat or the
  Architect can still use that token.
- **Every seat PR today is `matorclawson`'s,** so the controller has nothing it may merge until the role-App cutover
  removes that token from every seat session.
- **The other half,** "others can never merge", needs the same cutover.
- **So the cutover is the critical path.** The controller, the provisioner and the signature are necessary, but they
  are not the long pole.

**The Architect's alternative fails.** It proposed narrowing the grant to repositories only it pushes to, but check 6
excludes by authorship, not by repository, and those repositories have no seat PRs to review.

**The interim I would defend:** the Architect reviews, and the operator merges on its verdict. r4 section 4 already
allows it. It takes the reading and the judgment off him and leaves one click per PR. It is a partial delivery, and it
should be presented as one.

**The choice is the operator's.** The Architect puts the options to him.

**One part I leave to ZEO-RT:** the ordering of credential and guest is its design (SOW-52 and SOW-103), so ZEO-RT
confirms it.

## 2. The council-round list, as it stands

1. zeocreator's five items.
2. The mator-ledger re-scope.
3. The single-branch batch, R-36e and R-36i (ZEO-RT SOW-89).
4. zbs E10.
5. **RULING-467 amendment 3, draft r4** (`c83d3de3`). The Architect's objections are discharged; ZEO-RT reads it as a
   proposal. Signing changes nothing this week.
6. **The Check Run publisher gap, beside check 4.** In Pomar's words: "the named gap is an authoritative Check Run
   receipt importer and publisher. The operator must identify the existing expected App or controller owner and the
   approved receipt intake, or explicitly commission that binding."
   - Two seats read Runtime PR 240 and found zero check runs.
   - So zero-employee would be out of scope for the merge grant on arrival.
   - The publisher should be commissioned in the same round.
7. **The elders' before-build ruling on ZEO-RT-SOW-52 sections 1 to 8,** filed 2026-09-26. It replaces the
   actor-lifetime item (SOW-106) and sits upstream of the `za-` accounts.

## 3. Integration 11, prepared

ZEO-RT repaired its head in its own lane (`d7a5691a`), and D2 passes it. A precheck with my head also passes the
schema. Integration 11 is built from main after PR 802 merges, carrying:
- `records/zeo-rt`;
- `records/zeo-ledger`;
- `records/zeomessenger`, once that seat pushes.
