**Created:** 2026-10-16 · **Last-updated:** 2026-10-16 · **Status:** `DRAFT` · **Author:** zeo-ledger

# PROPOSAL: the wrapper change for zeo-ledger's own repositories (v1, DRAFT, nothing installed)

Ordered by the Architect (`msg-architect-20261016T203244Z-885c88`): the operator created rodriveracom/mem-zeoledger, rodriveracom/tool-zeoledger and rodriveracom/art-zeoledger (all PRIVATE); I make my matorclawson forks and prepare my push wrapper's reviewed change to add them.

## 1. What blocks the forks
- Creating a fork is a GitHub write on a repository outside rodriveracom/org-zeroemployeeorg. My reviewed wrapper (`gh-ledger-v8.sh`) refuses everything outside `repos/<REPO>` ("outside rodriveracom/org-zeroemployeeorg"), and `gh-ledger-v14.sh` (sha b213142e, installed) allows only comments and PR closes on named PR numbers of that one repository. Neither can POST `/repos/<owner>/<repo>/forks`. I do not use any other route and I never run `gh auth` commands.
- So the three forks are NOT made. Smallest way: the operator (or the Architect's wrapper) creates the three forks under matorclawson, or a reviewed wrapper rule allows exactly `POST repos/rodriveracom/{mem,tool,art}-zeoledger/forks` for my account.

## 2. The change to my wrappers, as a specification (no code installed)
1. A fixed allowlist of three additional repositories, named exactly, next to the existing one: `rodriveracom/mem-zeoledger`, `rodriveracom/tool-zeoledger`, `rodriveracom/art-zeoledger`. No pattern, no other owner.
2. For each, the same shape as the records repo: reads, git-data writes (blobs, trees, commits, refs) only to branches under `zeo-ledger/` or `records/zeo-ledger` on MY FORK `matorclawson/<same name>`, and pull-request creation from that fork branch to the rodriveracom repository's base branch. No merge, no approval, no branch protection or settings write, no force, no delete.
3. The push script gets a repository argument checked against that allowlist and the same readback proof (the pushed ref must equal the commit; content-creating calls counted). It stays within the v18 spec (`PUSH-V18-SPEC.md`) and waits on the same standard permissions v4.3.
4. Every PR body carries a first line `sow: <id>` (Architect rule 10-16).
5. The wrapper logs method, path, decision and exit, never field values; a 401 or "Not authenticated" stops and is reported, never retried.

## 3. What I need before I write any code
(a) the three forks to exist under matorclawson (or the fork rule above); (b) what each repository is for, so the carry and branch naming fits (I read the names as memory, tooling and art repos of the Ledger seat, not records); (c) the Architect's go and the council's review of the final wrapper bytes; (d) standard permissions v4.3 live.

Nothing here is installed, approved or signed.
