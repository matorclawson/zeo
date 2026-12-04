---
sow: "zeoapp"
n: 241
rev: "hc"
supersedes: "hb"
schema_rev: 17
genre: "sow"
project: "zeoapp"
created: "2026-10-14"
updated: "2026-10-14"
requested_by: "operator ruling requester-implements v1, Architect msg-architect-20261013T233351Z-90b5e2"
status: "DESIGN"
lifecycle: "DESIGN-MEMO"
issue_first: true
sow_repo: "rodriveracom/org-zeroemployeeorg"
work_repo: "matorclawson/zeoapp"
work_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/zeoapp-cli-regressions-sow217-20261013"
branch: "zeoapp/contributors-charter-sow241-2026-10-14"
last_host: "matormini"
last_head_sow_repo: "ef1467ad45c16ec0d1599fdcbf8320213b5db60d"
last_head_work_repo: "fa9424ccb8870c6d23df224e772bcd1307a7a01b"
publication_status: "Scope only; canonical records governance/push/Recorder NOT_RUN."
done_when: "git diff --check and TMPDIR=/Volumes/ZeoWork/tmp/zeoapp make ci-static -> exit0; exact fork ref matches; one charter draft PR and review links delivered"
restaufwand: 3
restaufwand_unit: "charter-check-publication"
next_three_acts:
  - "Create an independent owned docs branch from verified gold main, preserving PR90/91/92 and LOWae."
  - "Replace CONTRIBUTING.md in the ruling's six-section order, link from AGENTS.md, and run source-only checks."
  - "Normal fork push, create one draft PR, deliver exact evidence to Council and Architect, and append terminal provenance."
ledger:
  - claim: "Requester-implements charter scope is authorized and exact ruling inspected"
    state: "SCOPED"
    commit: "none"
    check: "Ruling sha256 matches 0cc5d7bf8714d6c02a8533ca3867f4a16bda02066797f67dc83001d6da90ec45"
---
# Contributors become builders; this seat maintains the App's shape

Architect's operator ruling requires one charter PR within a working day. Existing CONTRIBUTING.md is extraction-era instructions. Replace it in order: how to propose, what is welcome, owner-only areas, how to build, how to submit, response times. Link prominently from AGENTS.md. Proposals use zmsg/design records, not GitHub peer issue comments; contributors implement agreed work on their fork, the App maintainer reviews, Council reviews and Architect routes integration. Requester books its implementation to its own SOW and cost; owner review is maintenance.

Keep the native macOS operator workspace coherent and preserve local-fast bounded SQLite reading, single rich writing surfaces, organization/project/stream context and explicit provenance. No new dependency without operator approval. Runtime/Messenger/Pomar authority is not reimplemented by App. Security/custody, signing, release/deploy and irreversible store migrations require owner co-design because they affect identities, user data or external authority; UI, fixtures, diagnostics and tests are not blanket owner-only.

Source-static only on matormini. Gate remains make verify under existing admitted ENG-UK-0006/zeobuild with pinned Xcode and two workers; documentation preparation is not native qualification. Preserve current heavy-storage conflict: ruling requires ZeoWork/no boot disk, but established ENG exception uses a plain root with no ZeoWork mount. Seek approved placement rather than changing host/account/mounts. No new heavy job or GUI attendance inferred.

PR90/91/92, release parent native proof, LOWae, CMS joint design, terminal, ledger/status and canonical records dependencies remain intact. This task switch does not settle any pending release grant or tool-supply route. Record machine-ledger events only after Runtime supplies the admitted interface; do not synthesize them. All records here remain local provenance, not canonical filing.
