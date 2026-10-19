---
sow: zeonewsroom
n: 27
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-26 (branch zeonewsroom/records-sow26-20261013 at 1725686afe1b9e2725018fe9aaf19343e216d9f9) and succeeds the design of ZEONEWSROOM-SOW-21"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-13
updated: 2026-10-13
requested_by: "the operator, 2026-10-13 about 19:00 UTC, through the Architect: REQUIREMENT human-final-touch v2, one editorial CMS over every property's Markdown collections (msg-architect-20261013T185318Z-0522ba)"
authority: "the Architect's requirement v2 (sha256 9fd672aba06e64e7...): zeonewsroom owns the contract and the gate; zeoapp owns the window; the council reviews one joint note"
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "The council approves the ONE joint design note from zeonewsroom and zeoapp, and the first slice (one profrod article and the next zbs class deck) runs end to end"
restaufwand: 5   # (1) zeoapp's half is reconciled into one joint note, (2) the council approves it, (3) zeo-rt names the preview host, the identity verifier and the review-interval service, (4) the build of the contract, the gate and the events, (5) the first slice runs end to end
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow27-20261013
last_host: matormini
last_head_sow_repo: 1725686afe1b9e2725018fe9aaf19343e216d9f9
last_head_work_repo: 02d6dc35443cf83ae0869c9d1869ef060f8eabf2
open_questions:
  - id: zeonewsroom#27#q57-overlay-scope
    q: "Is the operator's edit, sent to the preview service as an overlay, restricted to the collection's content globs (proposed), so an edit can never change a layout, a component, a build file or the render command? For the council."
    status: OPEN
  - id: zeonewsroom#27#q58-registered-file
    q: "Does each property's editorial-collections.json live on its protected default branch and is it read from the base, never from a pull request's head (proposed)? For the council."
    status: OPEN
  - id: zeonewsroom#27#q59-editorial-evidence
    q: "Is keeping every approved diff between the loop's last draft and the approved version, private and bounded, acceptable as editorial evidence, and for how long (the operator's window)? For the council and the operator."
    status: OPEN
ledger:
  - claim: cms-design-zeonewsroom-half-v0
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-27/editorial-cms-design-zeonewsroom-half-v0.md"
    gate: "none: a design; nothing built, called or sent"
    check: "The collection contract, the item and gate states, the preview-service contract, how the loop sets ready-for-editor, the mark on exact bytes enforced by each effect owner, write-back with attribution and the diff kept as evidence, the newsletter as one more collection, and the first slice. zeoapp's half (the queue, the editor, the preview window) is theirs and is to be reconciled into one joint note. Promised: my half to zeoapp by 2026-10-15 18:00 UTC; the joint note to the council and the Architect by 2026-10-16 12:00 UTC."
---

# ZEONEWSROOM-SOW-27: the human editorial pass and one CMS for every property

The operator ruled on 2026-10-13 that a person makes the last pass on everything the company publishes, and that one CMS in zeoapp edits the Markdown content collections every property already has, previewed with each property's own renderer before anything is committed.

`editorial-cms-design-zeonewsroom-half-v0.md` in this SOW's evidence is zeonewsroom's half: the collection contract (a registered file on each property's base branch), the item and gate states (extending the approved note of SOW-21), the preview-service contract (an uncommitted edit as a content-only overlay, rendered in a throwaway workspace where zeo-rt places it), how the loop sets ready-for-editor, the approval mark on exact bytes enforced by each effect owner, write-back with attribution and the diff kept as editorial evidence, and the first slice. zeoapp's half is `app-cms-window-contribution-v1.md` (zeoapp#228).

## State

| Outcome | Count |
|---|---|
| items built | **0** |
| collections registered | **0** |
| approvals made | **0** |
| previews rendered | **0** |

No provider write, no credential read, and no production database.
