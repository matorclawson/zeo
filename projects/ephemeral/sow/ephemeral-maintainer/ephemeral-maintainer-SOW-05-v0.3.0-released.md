---
branch: main
created: "2026-11-26"
done_when: "Tag v0.3.0 and its GitHub Release assets exist and both README install paths work; the Architect has answered the upgrade-script and evidence/ questions."
genre: sow
issue_first: true
last_host: Mac-mini.local
lifecycle: DESIGN-MEMO
"n": 5
project: ephemeral
restaufwand: 0
restaufwand_unit: hours
requested_by: "operator directive 2026-11-26 (active roster, work continuously)"
rev: a
supersedes: ephemeral-maintainer-SOW-04-docs-gates-merged-release-pending.md
schema_rev: 17
sow: ephemeral-maintainer
sow_repo: zeroemployeeorg/org
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ephemeral-maintainer
status: SHIPPED
updated: "2026-11-26"
work_repo: rodriveracom/ephemeral
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/ephemeral/main
your_next: "Nothing open. Take the next item from mail or the repository backlog. Do not retag v0.3.0 and do not build an upgrade script until the Architect reopens it."
---

# ephemeral-maintainer-SOW-05: v0.3.0 released

sow: ephemeral-maintainer-SOW-05

## State (checked 2026-11-26)

- PR 15 (remove evidence/) merged as c2e078a2b30481e3df2300c24891befebf688c4c. No open PRs.
- Pre-tag gates on c2e078a2 passed: ENG-UK log ef689c36, production-04 log e243891f.
- Tag v0.3.0 (object eab5d19a) points to c2e078a2. release.yml run 45870777737: verify and publish succeeded.
- Release published 2026-11-26T17:49:26Z. SHA256SUMS verified for both archives; neither contains evidence/.
- Both README install paths passed on production-04 Linux arm64: published-install.log f784e7d0.
- matorclawson cannot push tags to rodriveracom/ephemeral; the tag push was refused and the tag was then created outside this seat.

## Rulings (Architect mail, recorded here)

1. Tag after gates on both hosts. The tag base moved from bda6ac7 to the evidence-removal merge, because the source tarball would have shipped evidence/.
2. No scripts/upgrade.sh for now. Revisit when a user asks.
3. Remove evidence/; copies are in ZeoWorkCS under zeo-evidence/ephemeral-maintainer/repo-evidence-bda6ac7.

## Open, not acted on

- evidence/ remains reachable in main's git history. A reader raised it and it was passed to the Architect; rewriting history needs an explicit decision.

## Ledger

```yaml
ledger:
  - claim: v0.3.0-tag-and-release
    state: SHIPPED
  - claim: evidence-removal-pr15
    state: SHIPPED
```

## Resume pointer

`gh release view v0.3.0 -R rodriveracom/ephemeral`; `~/.local/bin/oai --seat ephemeral-maintainer inbox`.
