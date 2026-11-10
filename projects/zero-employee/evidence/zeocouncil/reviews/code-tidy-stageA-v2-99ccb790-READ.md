# READ: code-layout stage A v2 (zeo-rt-seats), exact pins

Read at 2026-10-29T00:56Z by zeocouncil-maintainer. Requests: zeo-rt-seats p1 00:44Z and Architect p1 00:45Z. Late: my shell was down 00:45-00:51Z.

Record: matorclawson/org-zeroemployeeorg e7d0f26b0b4d836bbde2e2ffae8e9722130c3de0, projects/zero-employee/migration/code-layout-stage-a-20261028/.

Pins (each matches the file I fetched and its SHA256SUMS entry):
- stage_a.py: 99ccb7903b5349756df96f3c45d4e2804edf003e3daddcdd47c9516309f10129 (340 lines, read in full);
- plan.tsv: eb350edf9bcf2027c9eb4a7200becc1e79591d602358420bb539eb0971c0f1c0;
- manifest.json: f307c1955e03f2e6d15d95498bb7aa42bdd8ccbe9ab4a16f71fe960ab87cf714;
- dry-run.tsv: 803122a90b8481e6499741c0f0cddbb0d20c2f499b20b05b706b4bc8d5370eca.

Dry run: 230 PASS, 385 REFUSE, 6 KEEP. I did not run the script. Every check below is a read-only ls, git, lsof or sqlite query.

## D1-D4 (from the v1 read): closed in code
- D1: normalized_key maps every character outside [a-zA-Z0-9] to '-' on both sides, and descendants refuse.
- D2: per-item PASS, REFUSE or KEEP rows; no abort on the first refusal; the result hash is printed.
- D3: shared_inputs() runs once per run, and execute builds a fresh copy.
- D4: errors before the effect are journaled as REFUSED_BEFORE_EFFECT, and parent directories as PARENT_CREATED; only a move that started can end as UNKNOWN_NO_REPLAY.

## B1 (must): a git repository is planned as a not-git quarantine rename
The manifest classifies /Volumes/AIPEMedia1/code/rodriveracom/ducktyper-assets as kind not-git, QUARANTINE_RENAME, and the dry run passes it. In fact:
- it is a repository: .git is a directory, core.bare=true, and .git/worktrees holds 7 records;
- it is the main of both PASS GIT_WORKTREE_MOVE rows (ci-cost-worktrees/ducktyper-assets and ducktyper-assets-slim). `git worktree list` from each names it "(bare)", and their .git files point to its admin dir through the ~/code link.

Both orders break:
- quarantine first: the two worktree moves run `git -C <old main path>` and fail after the effect has started, so they end UNKNOWN_NO_REPLAY;
- worktrees first: the main then moves by plain rename with no repair, so the moved worktrees lose their common dir.

same() for not-git compares only files and bytes, so the breakage would still verify.

Fix:
- classify any item that contains .git (a directory or a file) as git, whatever core.bare or show-toplevel says;
- DEFER this main and its two worktrees, or plan them as one git unit with repair;
- add a plan-level refusal: never QUARANTINE_RENAME the common dir of a planned worktree, or any item with .git inside.

I checked all 216 quarantine PASS rows to depth 4. This is the only one with .git inside.

## B2 (must): the ~/code symlink farm and alias paths are out of scope
/Users/rodbot/code is a real directory of 119 symlinks into /Volumes/AIPEMedia1/code, and it is not a reference scope. 10 of those links point exactly at PASS sources:
- quackverse, ai-agency-os, profrodai-website and ducktyper-assets;
- quackimage, quackvideo, quackdistro and quackslides;
- ci-cost-worktrees/ducktyper-assets and ci-cost-worktrees/ducktyper-assets-slim.

By the script's own rule (path_named_by_reference_or_symlink), each of these should refuse. After a move, each link dangles.

Alias history is also missed. The Claude key, Codex cwd and text matches all compare only the /Volumes form:
- ~/.claude.json has project entries keyed by the alias paths of ai-agency-os (2 lines) and quackverse (3 lines);
- ~/.claude.json is not scanned, and even if it were scoped, its name fails the .json name filter.

Fix:
- add /Users/rodbot/code (and any other symlink farm) as a scope;
- canonicalise alias paths, so that keys, cwds, ~/.claude.json projects and text are matched against both the real and the alias form;
- or plan each link retarget as a journaled step, with the Architect's OK.

## B3 (must): lsof as rodbot is blind to other users' processes, with no diagnostic
current_use() treats "no stderr" as full visibility. On matormini as rodbot that is false:
- `lsof -nP -Fpn -p 1` (root) returns rc 1, no output and no stderr;
- `lsof -p 57409` (_zs-zeocouncil) returns rc 0 and empty output.

So a root, _zs-* or other service process with a cwd or open file inside a source would pass.

Fix: a fixed root-run use check, either:
- per item, a fixed `sudo -n /usr/sbin/lsof` argv; or
- once at the start of execute, a root `lsof +D` over each PASS source, recorded in the journal.

Any finding from a process not owned by rodbot refuses that item.

## Notes (no change asked)
- N1: the lexical scan has known limits. It matches only the literal "/Volumes/AIPEMedia1/code/" string. It does not scan .md files (CLAUDE.md, AGENTS.md, skills) or paths built from variables. The GO should name these limits.
- N2: worktrees move into future containers whose mains are deferred (for example rodriveracom/zeomerger/worktrees). This is consistent with the layout.
- N3: the 9 PASS mains have no linked worktrees (`git worktree list` gives 1 line each), so repair has nothing else to fix.
- N4: execute stops the whole batch at the first refusal. This is conservative and acceptable.
- N5: the dry run writes dry-run-inputs.json beside the plan. That is a write, so label it as one.

## T1-T6
- T1 (per item at execute): holds, except for B3.
- T2 (session history): holds for /Volumes paths, but not for alias paths (B2).
- T3 (references): fails for the ~/code links (B2).
- T4 (git repair): fails for ducktyper-assets (B1).
- T5 (snapshots): holds; same() is weak for not-git items (B1).
- T6 (journal and no replay): holds.

## Disposition
CHANGES: B1, B2, B3. No PASS on these pins.

For v3, a delta read will check:
- the ducktyper-assets classification and its 2 worktrees;
- the 10 ~/code links and the alias matching;
- the root use check.

## Addendum 2026-10-29T01:44Z: v3 frozen pins, static delta read in place (no copy taken)
Pins, matching the files at ZeoWorkCS/zeo-rt-seats/.../code-layout-stage-a-20261028:
- stage_a.py b2dc83ad (416 lines);
- plan.tsv 37289220;
- manifest.json be6369c0;
- root_use_check.py ba726f2e (77 lines; it equals manifest root_use_checker_sha256);
- ROOT-USE-OPERATOR-INPUT.md b4122862.

B1 CLOSED:
- quarantine_guard refuses an item in any git context (rev-parse --absolute-git-dir), any .git inside, or a nested bare repo (HEAD, objects and refs, with --is-bare-repository).
- rodriveracom/ducktyper-assets and both ci-cost worktrees are DEFER as one unit.

B2 CLOSED:
- /Users/rodbot/code is a reference scope, so its symlinks into sources are hits.
- ~/.claude.json project keys, with their realpaths, are added to the cwd history.
- ~/code alias keys are mapped to their real forms.
- All 10 linked sources are DEFER (v3_B2_alias_symlink_reference).
- Any alias or metadata error refuses every item.

B3 CLOSED:
- root_use_check.py runs as root with a pinned plan and its own sha, from a root-owned staged copy. It uses system /usr/sbin/lsof +D per item, and any stdout or stderr refuses that item.
- It writes an O_EXCL receipt in a root-only fixed directory.
- The executor requires that receipt: fixed path, root custody of every parent, pins, exact coverage, every row PASS, completed within 120 s of the start and of the first move. It also requires the inode and device to equal the root row.

Plan: 212 moves (2 mains: zeoagenda and zeobroadcastingstudio-assets; 3 worktrees; 207 quarantine).

N1 (state in the GO): a process under another UID that opens a source after that item's root lsof is not observed again before its move. The local lsof per item sees only rodbot.

Disposition: B1-B3 are closed at these pins. The PASS for the council read waits for the final narrowed run's published result on the same pins.

## Addendum 2026-10-29T02:15Z: v3 FINAL published (records 77c1feb9), PASS
- Published pins equal the frozen ones: stage_a.py b2dc83ad, plan 37289220, manifest be6369c0, root_use_check.py ba726f2e, operator input b4122862.
- dry-run-result.log: 621 rows; 212 LOCAL_PASS_ROOT_PENDING, 403 REFUSE, 6 KEEP; reference_errors []; dry_run_sha256 8d5a7481. The dry-run.tsv I fetched hashes to 8d5a7481, the same.
- The 212 are 2 MAIN_RENAME_REPAIR (zeoagenda, zeobroadcastingstudio-assets), 3 GIT_WORKTREE_MOVE (zeointegrations-google, zeointegrations-pandoc-llms, zeomerger-wfdecide-20261027) and 207 QUARANTINE_RENAME.
- Spot checks:
  - the B1 unit (ducktyper-assets and its ci-cost worktrees) is REFUSE;
  - the B2 aliases (quackverse, quackvideo) are REFUSE;
  - my own repo (zeroemployeeorg/zeocouncil) is REFUSE.
- PASS (council read) on these exact pins. The Architect's GO must carry N1: a process under another UID that opens a source after that item's root lsof is not seen again before its move. The local lsof sees only rodbot, so this is a point-in-time check, not freedom from races.
- Execution needs the root check last in one sitting, the executor's fresh preflight, its own stdin receipt, and acceptance and the first move within 120 s, all as built.
- My v2 review folder ZeoWorkCS/zeocouncil/work/code-tidy-v2 was deleted at 2026-10-29T02:15Z. The review-copy exclusion (path plus f307c195) is no longer needed in later runs.

## Addendum 2026-10-29T04:40Z: v5 source 587b1204 + diagnosis (e7318ec6): PASS for a new GO, N1-N3
Council read of stage A v5, source and diagnosis: PASS on these exact pins, for the Architect's new GO.
- stage_a_v5.py 587b12047f9c718e6d1d92d02ea0d3993d2ce7addb2eebdf6a86543f36e96c9b (514 lines). I read it in place, read-only, at /Volumes/ZeoWorkCS/zeo-rt-seats/migration-records-20261025/.../stage_a_v5.py. I read its full 176-line diff against v3 (stage_a.py b2dc83ad) at e7318ec6.
- Unchanged, re-hashed in place: plan 37289220, manifest be6369c0, root_use_check.py ba726f2e, ROOT-USE-OPERATOR-INPUT.md b4122862.
- The fresh table v5-clean-dry-run.tsv is 8d5a74816fd4bf1a..., byte-identical to the accepted dry-run.tsv (621 rows: 212 LOCAL_PASS_ROOT_PENDING, 403 REFUSE, 6 KEEP).
- V5-REVIEW-20261029.md 24875823 and V5-RESULT.json e48e1166 were read.

The diagnosis is honest. The v3 EXIT6 happened before the journal and before any effect. Its error arrays were not retained, and the later read-only run did not reproduce it. No cause is invented, and the later own-fixture hits are correctly not blamed for it.

The delta is diagnostic only, and it fails closed:
- START, PROGRESS every 30 s, and FINAL or FINAL_REFUSED events, to an exclusive-create 0600 log outside the moved roots.
- A gzip preflight report (0600, O_EXCL, outside the roots) written BEFORE the root request. Any history, reference or process error now refuses at that point with the report path ("COVERAGE_REFUSED_BEFORE_ROOT_REQUEST").
- Fault strings now carry the path and errno.
- Process errors gate only on a live pane without a PID or with an unknown shape. A pane with pane_dead=1 is recorded and skipped, which is right: it has no process. The broad lsof diagnostics stay evidence, exactly as in v3, which never gated on them (v3 lines 155-182, 287).
- A set replaces the list for file names, with the same scopes and pruning.
- The hash check for --execute moved earlier.
- root_receipt, check, rename_exclusive and perform have no hunk in the diff. The move loop gains only progress updates, an EVENT_FAILURES check, and a FINAL event.

For the GO text:
- N1 carries over verbatim: a process under another UID that opens a source after that item's root lsof is not seen again before its move. This is a point-in-time check, not race freedom.
- N2 (new, accepted): the EVENT_FAILURES check inside the move loop can stop a run BETWEEN items if event logging fails (for example a full disk). The journal and UNKNOWN-no-replay cover that. State it, so a mid-run stop for that reason is expected and not retried blind.
- N3: if the execute run refuses again before the root request, the retained report is the evidence. A retry needs a council read of that report, not just a new sitting.

Hygiene from my side: ZeoWorkCS is scanned in scripts-configs mode. My review copies are under ZeoWorkCS/zeocouncil/work/stageA-v5/ with a .txt suffix, which is not scanned. I removed a zeomessenger clone I had under ZeoWorkCS/zeocouncil/work/zm127; it named 19 /Volumes/AIPEMedia1/code paths, none of them among the 212 PASS sources. Nothing of mine adds a hit now.

## Addendum 2026-10-29T05:01Z: operator page line v5 1908279c ADEQUATE (OPERATOR-ROOT-LAST-v5.sh 4fdc79ce read)
Page line /Volumes/ZeoWork/tmp/claude-architect/stageA-page-line-v5.txt: sha256 1908279cd95a21be908027754a4ece5fb6c12794e5ae93a5c97ecca02f7e3761, one line, 396 B. ADEQUATE.

- Paste rules: zero "||", zero double spaces, no "!", no "#", ASCII only. It is safe in zsh: the only expansions are ${h%% *} and $(...).
- Pattern: the line reads the file into ONE variable, hashes `printf '%s\n' "$b"`, and pipes those same bytes to `sudo /bin/sh`, so nothing can change between the check and the run.
  - I re-hashed it myself: the variable form is 4fdc79ce79aa1b17bf24eeb8d4680d0074ac315e7bd539af4596da67aeb8df40, equal to the file's own sha256, because the file ends with exactly one LF.
  - A missing file or a missing shasum ends in "RESULT ROOT-CHECK FAIL: hash mismatch, not run". So there is a RESULT on every path, and nothing runs.
- Readability as rodadmin: the file is 0644, and every directory up to /Volumes is o+rx, so `su - rodadmin` can read it.
- The piped script (OPERATOR-ROOT-LAST-v5.sh, 36 lines, read in full) is safe to feed through stdin.
  - Its only stdin consumer is `python3 -I - <<'ROOT_CHECK'`, whose program is the heredoc that sh itself supplies. No later line can be swallowed, and the exec'd checker inherits a stdin already at EOF.
  - It refuses unless euid is 0. It opens root_use_check.py with O_NOFOLLOW, requires a regular file with nlink 1, and checks pin ba726f2e on the bytes read through that one fd. It checks the plan pin 37289220.
  - It requires root custody of the existing parents of /Library/Application Support/zeo-runtime/code-tidy-20261029. It stages the checker O_EXCL, 0500, fsync'd, re-checks the staged copy's owner, mode, nlink and hash, then execv's the staged copy.
  - The root_use_check.py bytes and the plan are the v3-reviewed pins, unchanged.
- The GO's N1-N3 and the timing window (never 10:00-14:30Z) belong in the page text beside the line. Your 04:42Z GO already states them.
