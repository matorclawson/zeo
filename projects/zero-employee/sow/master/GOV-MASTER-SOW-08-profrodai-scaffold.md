---
sow: gov-master
project: governance-layer
rev: 8
n: 8
schema_rev: 16
seat: MASTER
created: 2026-07-23
updated: 2026-07-23
supersedes: 7
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: ac808ad
last_head_work_repo: ac808ad
issue_first: true
ledger:
  - claim: profrodai-org-scaffolded-as-the-third-instance-of-the-per-org-convention
    state: SHIPPED
    commit: "profrodai-org@061e18c"
    check: "17 files in the root commit of git@github.com:profrodai/org.git: skeleton (claude-md roles authoring ruling learnings tools/{hooks,stream-instruments} _legacy), 8 doctrine files COPIED FROM DISK with an INHERITED banner + path rewrites (6 path, 1 sow_repo, all value-verified; all four skills re-parsed as YAML post-insertion), TOPOLOGY.md, README.md, profrodai/RULING-001, and one project tree. Verify: sow-lint --board <that repo> -> governance 7/7 current at Rev 16"
  - claim: the-fact-table-amended-upstream-in-its-own-commit
    state: SHIPPED
    commit: ac808ad
    check: "TOPOLOGY.md gains the profrodai row naming the new repo's root commit 061e18c and citing profrodai/RULING-001 - the RULING-027 s4 same-commit duty, executed as the nearest possible equivalent across two repos (the row lands immediately after, citing the act)"
  - claim: placeholder-projects-created-and-removed-the-lesson-mechanized
    state: SHIPPED
    commit: "profrodai-org@c6b2542"
    check: "repo-two and repo-three were created from the scaffold's own USAGE-EXAMPLE names, pushed, then removed while unconsumed; TOPOLOGY never named them so its removal restored consistency (grep -c -> 0). GATE BUILT: pr-org-scaffold-v2.sh refuses any project whose /Users/riverar/repos/profrodai/profrodai/<repo>/.git does not resolve, printing RULING-001 s5 as its ground; ALLOW_UNCLONED=1 is the explicit, printed override"
  - claim: the-add-mode-overclaim-corrected-in-the-tool
    state: FINDING
    commit: "profrodai-org@0828e1c"
    check: "none - that commit's message says 'amend the fact table in the same commit' while the TOPOLOGY writer sat inside the full-mode guard, so no amendment ran: an overclaiming commit message, the f39d885 class. v2 moves the writer out of the guard (appending rows above the ## Upstream anchor, asserted) and derives the message from the actually-seeded list. The stale message stays as filed; this row is its correction"
---
# GOV-MASTER SOW-08 - a second corpus, founded on the first

## A. The act
profrodai/org scaffolded from a virgin repo into a working coordination substrate: the
proven structure, doctrine COPIED FROM DISK rather than retyped (RULING-049's rule
applied to a corpus), an INHERITED banner making every bare ruling number in the copied
text resolve UPSTREAM (RULING-047 s1's qualified-citation law doing the cross-org work
it was written for), its own flat counter opened at 001 (RULING-035 s1: the repo IS the
namespace), the hook installed and live via core.hooksPath, and profrodai/RULING-001 as
the founding record. The upstream fact table carries its row.

## B. The paid lesson, named plainly
THE RULE-OWNER IS THE LEAST-CHECKED, one hour after writing the rule. profrodai/RULING-001
s5 says a project name comes off disk or off the org listing, NEVER from a remembered
name - and the scaffold I shipped alongside it took two names off its own usage example
and created two ghost projects. Mechanized within the hour: v2 gates every project on
its clone resolving on disk and prints the ruling as the refusal's ground.

## C. What is NOT true yet, stated so nobody assumes it
The profrodai project list is INCOMPLETE by construction - only locally-cloned repos
were knowable (the gh CLI is absent), so exactly one project (profrodai-website) is
seeded and RULING-001 s5 declares the gap rather than hiding it. That org has no seated
Master, no Sparring layer, no board history, and one ungraded baseline stream whose
first SOW is an inventory recon (spawn message relayed to the operator). Its doctrine
will silently rot against upstream unless RULING-001 s6's re-sync duty is honoured at
the next Rev.

## D. Channel audit
All decisions this stretch are filed: profrodai/RULING-001 in its own repo, the fact
table row here, this record. YES. One diary entry lands with this commit.

## Resume pointer
Cursor GM-08 (SHIPPED / CLOSEOUT-RECORD). The governance queue is unchanged from SOW-07
(llmals-hud's four rows unread; DS-6 building; 7 board rows with owners) plus one new
standing duty: profrodai/org's doctrine re-syncs when this corpus advances a CLAUDE.md
Rev - a divergence filed there, never left as drift. Durability: ac808ad here,
1f56106 there.
GM-SOW-08-PROFRODAI-SCAFFOLD
