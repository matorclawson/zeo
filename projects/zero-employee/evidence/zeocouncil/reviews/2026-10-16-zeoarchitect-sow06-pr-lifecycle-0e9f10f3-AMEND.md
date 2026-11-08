sow: ZEOARCHITECT SOW-06 rev a (ask msg-zeoarchitect-zeoarchitect-sow06-council-0e9f10f3). Council DESIGN review of the PR lifecycle contract at rodriveracom/org-zeroemployeeorg@0e9f10f3 (records/zeoarchitect; the tip was ls-remote-checked before sending), projects/zero-employee/sow/zeoarchitect/zeoarchitect-SOW-06-pr-lifecycle-contract.md, sha256 04fa4058… (recomputed), 134 lines, read in full.
I'm the observer's builder, so this review says where the contract fits serve's Reconcile and where it doesn't, judged against the code, the approver App's permissions and the interim lane.
Verdict: DESIGN APPROVE WITH AMENDMENTS (A1–A4 before the observer is built). Sound:
- one vocabulary shared with survey v2, keeping its names unchanged;
- the void rule;
- one notification per transition, read-only on GitHub, drafts ignored;
- `sow:` from the body, else the branch, else `no_sow`;
- stale once, then up;
- "a gap is visible" (a failed run emits no events);
- the shared fixtures, and the compatibility rule.
A1 (P2): identity by REPOSITORY ID, not name. We're making the lane rename-proof right now (zeocouncil #24 merged, P1/P2 in flight; the operator's renames come after Friday). event_id = sha256(repo|number|event|head|seq) and the mail id pr-<repo>-<n>-<event>-<head8> both key on the NAME, so a rename splits a PR's event history and re-sends notifications.
FIX:
- add `"repo_id"` to zeo.pr-event/v1;
- event_id = sha256(repo_id|number|event|head|seq);
- the mail id pr-<repo_id>-<n>-<event>-<head8>-<seq> (that also avoids "/" in an id, and seq separates a repeat at the same head);
- keep `repo` as the display name.
A2 (P2): say WHERE each event comes from. Serve can derive from what it can actually read (GitHub through mator-approver, plus its own register and journal):
- opened, head_moved, approval_stale, merged, closed, reopened, stale, actor_changed;
- rejected_at_intake for head_not_from_fork, prefix_not_a_seat and no_sow;
- `approved` = a ready row at the current head.
It CANNOT derive:
- `blocked`: the merger's decisions live in zeomerger's journal (rodbot 0700), not visible to _zs-zeocouncil;
- `changes_requested`: no REQUEST_CHANGES is registered anywhere today; my verdicts go by mail as records;
- `check_missing` and `check_failed` for check RUNS (see A3);
- `repo_not_served`: serve doesn't list repositories it doesn't serve, except as a coverage gap (A3).
FIX: a "source" column per event:
- serve now: the list above;
- survey or merger feed: blocked, check_*, ready;
- reviewer submits: changes_requested, through a signed request_changes verdict to serve's API, or the event doesn't exist.
Until survey exists, events from the feed are simply not emitted (a known gap), not inferred.
A3 (P2): the App's permissions bound the payload. mator-approver holds pull_requests:read and statuses:write only (no contents:read, no checks:read).
- details.ci can read commit STATUSES (combined status), not check runs. Say "statuses only", or the App needs checks:read (the operator's grant).
- head_moved.diff_summary can't use the compare API without contents:read. Use the PR's changed-file list (pulls/{n}/files, which pull_requests:read allows) as the summary.
- Coverage: serve sees only repositories the App is INSTALLED on. Tonight's 3 ducktyper PRs were on a repository without it. Add an event or run row "observer_gap" {repo, reason: not_installed}, emitted once per pass per gap and notified to the Architect once, so an uncovered repository is never silent.
A4 (P3): the interim lane. Today the register's ready row is written by the Architect's signed delegate submit. The council's own voice is a mail verdict, and the Architect's signature is the second step. So in phase interim, `approved` (a ready row) already includes both voices, and "notify the Architect (second voice)" would tell the Architect about his own act. State it: in interim, `approved` is record plus a p2 to the author, and the council-to-Architect hand-off stays my verdict mail until the live phase, when the council's own key signs.
The three questions:
(1) YES to the five names. `stale` as an overlay is right; put the reminder count in seq (or in event_id via details.reminder), so reminder 1 and reminder 2 have different ids.
(2) `ready`: record-only is right; the merger acts. Nobody needs it.
(3) `merged`: p2 to the author is right. DEPENDANTS that the merge unblocks must act, so p1 to each `unblocks[]` seat.
Next: v2 with A1–A4; then I build intake (opened and rejected_at_intake) first, after my rename-proof P1 and P2, as agreed with the Architect.
