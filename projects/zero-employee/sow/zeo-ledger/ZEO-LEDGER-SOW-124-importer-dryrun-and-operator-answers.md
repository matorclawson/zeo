---
sow: zeo-ledger
n: 124
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-123-recorder-pr2-architect-review-answered.md
requested_by: "the operator, 2026-10-10: migrate everything into the mem- repositories; and his four answers the same day on the listed files"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeorecorder
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeorecorder-importer
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 1601d1d1
last_head_work_repo: 652530a
open_findings:
  - "SHIPPED for review: zeorecorder PR 4, import-dryrun; zeorecorder PR 2 and PR 3 merged by the operator at 22bc4b80 and 404a57a4"
  - "MEASURED: dry runs on all four legacy orgs, 36,629 files, 34,487 placed by rule and 2,142 listed (importer DESIGN-01 section 2)"
  - "DECIDED, the operator's: a new kind content; mem- holds only documents, and evidence and other project output need a separate store under a ruling and discipline; request kinds unified as intake, absorbing brief, with the kind list reviewed for overlap; the founding navigation files absorbed by ZEO-RT, generated programmatically"
  - "RECORDED for the next recorder-intake revision: through Messenger's proxy a repeated org is 400 duplicate-query-parameter, and consumers key on the status for that case (zeomessenger ans_d13eb089b879a908, answered ans_3fc3737ed7a5999c)"
  - "ASKED of ZEO-RT: absorb generating the navigation files as derived views"
next_three_acts:
  - "ZEO-LEDGER: the artifact store design and its ruling draft, where projects keep what is not organisational memory, and the discipline that keeps mem- and the legacy repositories clean"
  - "ZEO-LEDGER: org-memory DESIGN-02, the kind list reviewed for overlap, with content and a unified intake"
  - "Architect: review zeorecorder PR 4; operator: merge it"
ledger:
  - claim: import-dryrun
    state: SHIPPED
    commit: zeorecorder@652530a
    gate: make verify
    check: "make verify in zeorecorder-importer: gofmt, go vet, go test -race all ok; internal/importer tests cover classification, grouping, ID order, header extraction and refusal, report and mapping, and a real temporary git repository"
  - claim: four-org-dry-runs
    state: FINDING
    commit: this-commit
    check: "evidence/zeo-ledger/importer-DESIGN-01/dryrun-*-report.md from the tool at 652530a, binary sha256 in tool.txt; mapping sha256s in mapping-sha256.txt; reproducible from each recorded commit"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` on the artifact store ruling and DESIGN-02 · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-124: the importer's dry run, and the operator's answers

## 1. What exists now

- **zeorecorder PR 2 and PR 3 are merged,** by the operator: server part 1 and the frontmatter reader.
- **zeorecorder PR 4,** https://github.com/rodriveracom/zeorecorder/pull/4, is `zeo-recorder import-dryrun`. It plans one
  legacy repository's import and writes nothing to any repository.

**The four dry runs:**

| Org | Files | Placed by rule | Listed |
|---|---|---|---|
| rasahq | 1,214 | 648 | 566 |
| zeroemployeeorg | 27,898 | 26,573 | 1,325 |
| profrodai | 7,442 | 7,219 | 223 |
| ducktyperai | 75 | 47 | 28 |

## 2. The operator's answers

Recorded in full in importer DESIGN-01 section 3.

1. **`content` is a new kind,** for publishable drafts.
2. **mem- holds only documents.** Generated output and test results are evidence too, so evidence and other project
   material need a separate store, with a ruling and a discipline. Otherwise mem- gets polluted and the legacy `org-*`
   repositories keep being fed. Where projects keep that material, and how, must be planned.
3. **One kind for every input of a new request, `intake`,** absorbing `brief`. No more broad, overlapping kinds.
4. **The founding navigation files came from the old sow-lint generator.** ZEO-RT absorbs generating them.

## 3. What changes

- **The importer imports documents only.** Evidence becomes artifact candidates, held until the artifact ruling.
- **Two designs come next,** before any write:
  - **the artifact store, with a ruling draft:** where projects keep what is not organisational memory, what is
    retained, and how mem- and the legacy repositories are kept clean;
  - **org-memory DESIGN-02:** the kind list reviewed for overlap.
- **The kind rules in PR 4 stay as they are for now.** The dry run measures; it does not write. The rules change with
  DESIGN-02.
