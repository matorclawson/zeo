## The drive fix v2: order, timings, abort path (elders' ruling r9 §5)

**Every step is its own file with its sha256.** The operator:
1. copies it to `rodadmin@mac-mini:`;
2. checks the sha256 there;
3. runs it with the elders' run line, as `rodadmin` with `sudo`.

Each step refuses to run anywhere else, or as anyone else. Each ends with `STEP D-n OK` or `STEP D-n NOT OK`.

| Step | What | Changes | Time |
|---|---|---|---|
| D-0 v2 | read every gate against the live machine (**run on 09-26**) | nothing | 2 min |
| 21:00 | the seats pause; each files its HELD SOW. **The operator chooses how the panes leave AIPEMedia1:** (a) `cd ~` in each pane, or (b) D-1b | | 15 min |
| D-1b v2 | only if (b): end `rodbot`'s tmux server, after typing `end` | tmux only | 1 min |
| D-1 v2 | freeze deploy-watch; record each CI job's plist path; stop the jobs and the three CI VMs. Stops if a seat or a local gate still runs | CI off | 3 min |
| D-2 v2 | detach the three images | | 1 min |
| D-3 v2 | ownership on for AIPEMedia1; stops if any process not on the named list has a file open there | Owners | 1 min |
| D-4 v2 | `chown` every file to `rodbot:staff` except the system folders, in the background (nohup); then a second walk | owners | **two walks of ~9.6 million files: budget 60–90 min** |
| D-5 v2 | re-attach the images; ownership on for ZeoOrg20260920 | | 2 min |
| D-6 v2 | top folders `rodbot:staff 750`; stops on a volume that ignores ownership | modes | 1 min |
| D-7 v2 | VMs, then jobs from the recorded paths, then Woodpecker's two `204`s, **then** the freeze is lifted; otherwise it stays frozen | CI on | 5 min |
| D-8 v2 | **in a new SSH session:** CI again, items 9, 13 and 14, and `zeo host check` as `rodbot` | one test file per repo | 5 min |

**Tell the seats:** changing owners changes every file's ctime, so the first `git status` in each repository is slow. Nothing in any repository changes.

### The abort path (r9 §5.9)

**From any failed step, to bring CI back with the drive as it is:**
- **after D-3:** `diskutil disableOwnership /Volumes/AIPEMedia1`, then D-5, then D-7;
- **after D-1 or D-2 only:** D-5, then D-7.

**D-4 half done is safe to leave.** Files already given to `rodbot:staff` keep working, with ownership on or off, and D-4 can run again later, walking everything again.

**D-7 never lifts the freeze unless CI is fully back.** So a failed resume leaves deploy-watch frozen, and ZEO-RT is told.

**Nothing in the abort path deletes anything.**
