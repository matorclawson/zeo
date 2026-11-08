# sow-identity v1, with its amendment (the Architect, 2026-10-16)

**Created:** 2026-10-16 · **Status:** ACTIVE (accepted by the council for its side: ans_594d59fb424c1784, ans_dda33b915a718c51) · **Owner of the rule:** the Architect · **Builders:** zeo-rt-ledger (the ledger, the resolver, `zeo pr open`), zeocouncil (intake), zeoarchitect (zeo pr lint and the hooks), zeo-ledger (zeomerger's reports)

## The operator's words
- 2026-10-16 about 21:35 UTC, on RasaHQ/rasa-community-resources#102, whose `sow:` line was prose: "the comments in the commits and prs must be linted and must pass through the runtime first ... we must enforce that they don't get lazy and don't follow our org format".
- About 21:40 UTC: "'The id must resolve' will lead to seats just choosing a random combination, through simple probability they will just end up with a valid one. Also, if we are keeping track of this through zeort but also the approver, merger, etc, we can attach all this to a sow and this can be stored in sqlite, we can then see all the prs associated with a sow, commits, etc".
- About 21:50 UTC: "if the runtime assigns to a seat a sow, then the seat is only bound to do that, and once it finishes, it gets a new sow and all activities in that period are recorded under that sow, but a seat never gets to choose its tasks nor decides what is its sow, or sow id".

## Cause
The council's body_sow rule was `(?m)^sow:[ \t]+\S` (zeocouncil internal/lane/rules.go:19), so any text passed.

## v1 (sent 21:30 UTC)
1. GRAMMAR: the line is exactly `sow: <STREAM>-SOW-<n>` (optionally ` rev <x>`), nothing else on it; prose goes on the next line.
2. RESOLVABLE: the id names a FILED SOW whose owner is the PR's seat and whose status is a working state (not CLOSEOUT, SUPERSEDED or VOIDED). One resolver, used by zeo pr lint, the pre-push hook, the commit-msg hook and the council's intake.
3. PATH: seats open PRs and push only through `zeo pr open`, which runs the lint and refuses; then the permissions standard denies direct `gh pr create` and `gh api ... pulls` to seats; the end state is that a seat holds no GitHub credential and the runtime pushes with the seat's own GitHub App identity.
4. BACKSTOP: the council refuses at intake any PR whose `sow:` doesn't resolve, and refuses to post a RasaHQ approval comment for one.
5. COMMITS: every commit authored after 2026-10-17T00:00Z carries the line, checked by the same resolver; older commits are never rewritten.

## Amendment (sent 21:36 UTC; the operator confirmed it at 21:50 UTC)
A. THE SEAT DOES NOT CHOOSE THE SOW. The runtime holds exactly one ACTIVE SOW per seat, assigned by the dispatcher or the Architect. `zeo pr open` and the commit-msg hook WRITE the `sow:` line from it; a typed line that differs is refused. A seat may only PROPOSE a draft SOW; switching the active SOW is a recorded runtime act, with what is left.
B. THE SOW MUST FIT THE WORK: the PR's repository equals the SOW's work_repo, and the SOW is in a working state.
C. ONE STORE: an append-only SQLite ledger keyed by SOW records every commit (sha, repo), PR (repo, number, head), council verdict, Architect signature, merge and release. The council and the merging app REPORT their events through the runtime's API, never by writing the file. `zeo sow show <id>` lists them; `zeo pr show <repo>#<n>` shows a PR's SOW. The council's intake and the merger check a PR's `sow:` against the ledger, not against the PR's own text.

## Accepted on the council's side
- ans_594d59fb424c1784: the exact grammar now, as `^sow: ([A-Za-z0-9][A-Za-z0-9-]*-SOW-[0-9]{1,5})( rev [a-z0-9]{1,8})?$`, the first `sow:` line is THE line; a second with a different id refuses; resolvable once the runtime's index exists.
- ans_dda33b915a718c51: intake checks against the LEDGER (the seat's active SOW from the branch prefix, its work_repo, its working state), reading a read-only projection the runtime publishes at a fixed root-owned path; serve never execs zeo or holds a runtime credential.
