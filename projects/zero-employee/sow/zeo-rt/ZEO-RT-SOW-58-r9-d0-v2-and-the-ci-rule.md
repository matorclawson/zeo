---
sow: zeo-rt
rev: bf
n: 58
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-26
updated: 2026-09-26
supersedes: be
requested_by: "operator, 2026-09-26 ~16:20Z: 'the elders have spoken' (ruling r9, #729 comments 5847757580 and 5847759083, identical bytes); r9 s.10: record it, post D-0 v2 today, move the host indexes, settle the CI hypothesis from the code"
status: RULING-REQUESTED
done_when: "the elders give D-0 v2's run line and the operator's readback is filed; D-1 to D-8 v2 and M-0 v2 posted before 2026-09-27 20:00 London; the CI gap in s.4 fixed by a merged PR or ruled intended"
restaufwand: "elders: D-0 v2's run line; operator: D-0 v2 (2 min, read only); ZEO-RT: D-1..D-8 v2 and M-0 v2 from D-0 v2's readback; the CI redispatch PR"
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 3c0d964f
last_head_work_repo: 407fab23
issue_first: true
next_three_acts:
  - "elders: D-0 v2's run line (stepD0-v2-probe.sh, sha256 fb109c97…8bd3)"
  - "operator: run D-0 v2 as rodadmin today; merge #172 and #173 (green on their exact heads)"
  - "ZEO-RT: D-1..D-8 v2 and M-0 v2 from D-0 v2's readback; the CI redispatch PR (s.4)"
ledger:
  - claim: r9-recorded
    state: FINDING
    commit: zero-employee@407fab23
    check: "shasum -a 256 elders-ruling-r9-as-received.txt = b8779c50c01fc3123698f498c896e8ecc2f1eddcdad1e1459c3ac1201bad0b8d, equal to both #729 comments 5847757580 and 5847759083 (cmp: identical)"
  - claim: d0-v2-written
    state: PROGRESS
    commit: zero-employee@407fab23
    check: "stepD0-v2-probe.sh sha256 fb109c97e3e1b8d8727564bbf80ca48ee887d5703e0ef6107410f432df958bd3: bash -n ok, ASCII only, ends in a newline; dry run as rodbot with the guards removed in stepD0-v2-dryrun-zeort-as-rodbot.txt"
  - claim: ci-hypothesis-falsified
    state: FINDING
    commit: zero-employee@407fab23
    check: "ci-range-rule-from-code-20260926.txt: server_observer.go validServerRangeEvidenceWithCompletion needs the exact line 'ZEO_GOVERNANCE_RANGE <controller's current main> <head>'; nothing requires the head to contain main"
  - claim: host-indexes-moved
    state: DONE
    commit: org@3c0d964f
    check: "git mv projects/zero-employee/hosts/{matormini,eng-uk-0006}.md -> projects/zero-employee/evidence/zeo-rt/hosts/, content unchanged"
---

# ZEO-RT-SOW-58: ruling r9 recorded; D-0 v2; the CI rule read from code; the host indexes moved

**Ruling r9, verbatim:** `elders-ruling-r9-as-received.txt`, sha256 `b8779c50c01fc3123698f498c896e8ecc2f1eddcdad1e1459c3ac1201bad0b8d`. It was posted twice, and both comments have identical bytes.

## 1. What r9 decides for ZEO-RT, and where each item goes

| r9 | ZEO-RT's act | Where |
|---|---|---|
| §1 Z-3: token `repo` + `read:org`; three items for the next revision | noted for Z-3 v2; the operator runs Z-3 as posted | SOW-54 |
| §2 Z-4 approved | none | |
| §3 Z-5: absent / denied / READABLE; the socket check goes to POMAR's runbook P | noted for Z-5 v2 | SOW-54 |
| §4 no second stream in `zeodev` before its own zgh list | noted | SOW-57 §1.2 |
| §5 D-0 to D-8: nine changes | D-0 v2 **today** (§2 below); D-1 to D-8 v2 before 20:00 London tomorrow | this SOW, then SOW-55 |
| §6 M-0 to M-3: four changes | M-0 v2 as a file; the HELD SOW takes the next free number on the day | tomorrow |
| §7 hosts as code, five conditions | §5 below | SOW-56 |
| §8 host indexes into ZEO-RT's lane | **done**, `3c0d964f` | `evidence/zeo-rt/hosts/` |
| §9 settle the CI hypothesis from the code | **done**: falsified (§4 below) | this SOW |

## 2. D-0 v2 (r9 §5.2 to §5.4): read only, run today as `rodadmin`

**The file:** `stepD0-v2-probe.sh`, sha256 `fb109c97e3e1b8d8727564bbf80ca48ee887d5703e0ef6107410f432df958bd3`.
- It refuses to run anywhere but matormini, and anything but root through `sudo` from `rodadmin`.
- It changes nothing.
- **The elders give its run line** (r9 §5.1).

**What it reads:**
1. **The seat gate, three ways:**
   - `pgrep -u rodbot -x claude`, which is D-1's gate;
   - the same with `-a`;
   - by executable: processes running `~rodbot/.local/share/claude/versions/*` whose argv0 is `claude`.

   It prints the kernel names too. GATE 1 passes only if the first count is more than 0 and equals the third.
2. **For each of the five volumes** (ZeoWork included):
   - Owners state;
   - the top folder's owner and mode;
   - Spotlight state;
   - space used and file count;
   - every user and command with files open there;
   - GATE 2 lists users other than `rodbot` with files open.
3. **`zeo-runtime` and `zeo-gateway`:** files open on any volume, and any system launch job naming a volume. GATE 3 must say none, or the fix stops (r9 §5.4).
4. **Each CI job:** label, state and plist path, as `launchctl print` reports them.
5. **Each CI VM:**
   - its host agent's parent and start time;
   - its home;
   - any launch job naming colima or lima;
   - `colima list` in the three homes;
   - VM processes with files on AIPEMedia1 or ZeoWork.
6. **`rodbot`'s working folders on AIPEMedia1** by command (r9 §5.5's idle panes), and its tmux servers.

**ZEO-RT's dry run as `rodbot`** (`stepD0-v2-dryrun-zeort-as-rodbot.txt`, guards removed). It already answers part of r9 §5.3; root's run confirms the rest.

- **The seat gate.** The seats' kernel name is their version (`2.1.281`, `2.1.282`), as r9 feared. `pgrep -x claude` still matches them, because it matches the command name `claude`.
  - Run from a seat, it counted 5 of the 6, because **BSD `pgrep` leaves out its own ancestors**, and the calling seat is one.
  - From `rodadmin`, no seat is an ancestor, so it should count all 6. D-0 v2 proves that on the day: GATE 1 compares it with the executable count.
  - A first executable count read 9: the Claude binary also runs its embedded `ugrep` under the same executable. The count now requires argv0 `claude`.
- **A fourth VM: `colima-zeoci`**, home `~rodbot/.colima`, on the internal disk. It is ZEO-RT's local gate.
  - D-1 and D-7 don't name it. While a local gate runs, its `colima ssh` and `limactl shell` have their working folder on AIPEMedia1, so D-3's "0 open files" would stop.
  - **D-1 v2 checks that no local gate runs, and stops if one does.** The VM itself mounts nothing from the host: the gate checks `findmnt`.
- **Owners:** AIPEMedia1 and ZeoOrg20260920 are `Disabled`, as known; ZeoWork, ZeoCI20260914 and ZeoNativeCI20260915 are `Enabled`. **So D-6 can close ZeoWork's top folder** (r9 §5.4).
- **Spotlight** indexes AIPEMedia1 and none of the others. Root's run shows whether `mds` or `mdworker` hold files there.
  - If they do, D-1 v2 takes the choice r9 §5.3 gives: a named exclusion list, or Spotlight off as its own step with an undo.
  - ZEO-RT will recommend one from the readback.
- **CI jobs:** all seven plists are at `~rodbot/Library/LaunchAgents/<label>.plist`. That is D-7's assumption, now read rather than assumed. D-7 v2 bootstraps from the path D-0 v2 prints.
- **The VMs** were started by hand: each host agent's parent is `launchd`, since `colima start` daemonises, and they started on 09-14, 09-18 and 09-20. Root's run confirms that no launch job names colima. So **D-7 starts them the same way, `colima start -p <profile>` as `rodbot` with its `COLIMA_HOME`**, from `/private/tmp`.
- **Another stream's `python3` and `uv`** have files open on AIPEMedia1 and ZeoWork. They aren't Claude seats, so D-1's seat gate doesn't see them. D-0 v2's GATE 2 lists them by user and command, and D-1 v2 will count every `rodbot` process with files on AIPEMedia1, not only seats.

## 3. How the operator runs D-0 v2 (for #729)

The file is committed on `records/zeo-rt`. The operator:
1. copies it from GitHub to the iMac;
2. copies it to `rodadmin@mac-mini:` with `scp`;
3. checks its sha256 there.

It then runs with the elders' run line. The #729 post gives these steps in full.

## 4. The CI rule, read from code (r9 §9)

**The full reading, with file and line references, is in `ci-range-rule-from-code-20260926.txt`.**

**The hypothesis "a PR head must contain the current `main`" is false.**
- **The check:** the step log must contain exactly one line, `ZEO_GOVERNANCE_RANGE <main> <head>`, where `<main>` is `main` as the controller sees it now (`server_lifecycle.go:482`).
- **What a PR pipeline prints:** the `main` it cloned.
- **The guard that should cover a moved `main`,** `serverBaseChanged` (R-31c), re-dispatches only if the controller already stored a request for that pipeline.
- **The gap:** a webhook pipeline that ran before `main` moved, and was never stored as a request, **fails** with `range_evidence_incomplete` instead of being re-dispatched. That is what failed #173, and #172 at `dfd58796`.

**The exact-tuple binding is intended,** and is tested (`server_range_test.go`). The gap is not covered by any test.

**What ZEO-RT proposes, in its own code:** when an observed pipeline's log carries a well-formed marker for the right head but another base, re-dispatch with the current base, as `serverBaseChanged` does, instead of failing.
- A test reproduces #173's sequence.
- **It is a PR,** gated like any other.
- **No GitHub "require branches to be up to date" ruleset is proposed.** Nothing in the code needs it.

**Deployable** needs three things (`server_deployable.go:100-115`):
- the `main` commit's own push pipeline passed;
- an independent approval on the PR's exact head;
- a green check on the PR's exact head.

Nothing requires the head to contain the latest `main`. So **#172 and #173, both green on their exact heads, may be merged one after the other.** ZEO-RT's 16:15Z post said otherwise and was corrected on #729 at 16:40Z.

## 5. Hosts as code under r9 §7

- **§7.3 visibility:** `rodriveracom/zero-employee` is **private** (`gh repo view`: `PRIVATE`), so the manifests stay in `hosts/`. They still must not hold a secret, a key or a tailnet address. One item broke that:
  - `woodpecker-funnel` named the tailnet (`…ts.net`). It came in with #170 (`279afceb`) and is on `main`.
  - **The fix:** the open PR `principal/host-authorized-keys-20260926` (`e923a11f`) removes the item, and adds a test that refuses tailnet names, 100.64/10 addresses and key bodies anywhere in `hosts/`. The Funnel's `204` is read by D-8's readback (r9 §5.8).
  - The name stays in the private repo's history. Rewriting history is not proposed.
- **The same PR** adds an `authorized-keys` kind: an account's `authorized_keys` must admit exactly the listed keys, by `ssh-keygen -l` fingerprint. It checks `rodadmin` on matormini and `zeodev` on the MacBook, each admitting only the iMac key `SHA256:I/Ad9…`.
  - It is read-only, part of `check`.
  - It replaces `zeodev`'s manual item.
- **§7.1–7.2 and §7.4** bind `apply` and `undo` (PR 2):
  - typed kinds only;
  - it runs only from the root-owned `zeo`;
  - it reads the manifest from a root-owned, hash-pinned copy or a named merged commit, and never from a seat's home;
  - every item names its owning stream.

  **Nothing of `apply` is built yet.**

## Update, 16:45Z: D-1 to D-8 v2, D-1b and M-0 v2 as drafts for an early read; the CI fix in the gate; #175

**The drafts** are in `drivefix-v2-draft/`, with SHA256SUMS and `RUNBOOK.md`: the order, timings and r9 §5.9's abort path. Each is a standalone file with the same guards as D-0 v2. They are posted now so the elders have the most time.

**What changes before they are final** (tomorrow, before 20:00 London). Everything else is final unless the elders say otherwise:
1. `EXCLUDED` in D-3 and D-4, the named list of processes the open-files gate ignores, is written from D-0 v2's root readback. It is empty today.
2. D-8's `HC_BIN`, `HC_SHA` and `HC_MANIFEST` name the `zeo` build of merged `main` that ZEO-RT makes before it moves. D-8 stops while they are unset.

**r9 §5, point by point:**

| r9 | Where |
|---|---|
| §5.1 r16 form | every step is a file, refuses anything but `rodadmin` with `sudo` on matormini |
| §5.3 the seat gate | D-1 needs both counts at 0: `pgrep -x claude` and the executable count. D-0 v2 proves they agree |
| §5.3 open files | D-3 and D-4 count processes by full name (`lsof +c 0`; plain `lsof` cuts names to 9 characters), minus `EXCLUDED`, which is printed |
| §5.3 plist paths | D-1 records each job's path from `launchctl print` in `/private/var/root/zeo-drivefix-jobs.txt` before booting it out; D-7 bootstraps from that record and stops without it |
| §5.3 how VMs start | D-7 starts them as they were started: `colima start -p` as `rodbot`, from `/private/tmp` |
| §5.4 five volumes | D-6 checks each volume honours ownership before closing its top folder, and stops if not |
| §5.5 idle panes | the operator's choice at 21:00: `cd ~` in each pane, or D-1b (ends `rodbot`'s tmux server after typing `end`) |
| §5.6 D-4 | nohup with a root-only log and a pidfile; a second start only reports; the volume's system folders are skipped in the chown and pruned in the check; two walks budgeted; the ctime note |
| §5.7 freeze last | D-7 lifts the freeze only if all seven jobs run and both `204`s answer; otherwise it stays frozen |
| §5.8 new session | D-8 in a new session, with each VM host agent's parent (`launchd` = not held by a session), jobs, `204`s, and `zeo host check` as `rodbot` from a pinned build |
| §5.9 abort, DuckTyper | the runbook's abort paragraph. D-8 asks whether DuckTyper's agreement covers the write test, and otherwise skips its 16 checkouts, found by path or remote, counting them apart |

**A new local gate** (ZEO-RT's `colima-zeoci`) makes D-1 stop, as SOW-58 §2 found.

**M-0 v2** adds `Read(~/.claude/.credentials.json)` and `Read(~/.codex/**)` to the deny list, and archives existing settings rather than overwriting them.

**Tested here, as `rodbot`, without root:**
- D-3's process gate: the full names come out, and the exclusions work;
- D-4's work part, on a scratch folder: a file becomes `rodbot:staff`; `.Trashes` is skipped and not reported; a name with spaces works; a symlink isn't followed;
- D-8's DuckTyper detection: 16 of 115 checkouts;
- M-0 v2's two JSON documents are valid, with 20 deny rules.

**Code:**
- [#175](https://github.com/rodriveracom/zero-employee/pull/175) is open: `authorized-keys`, and the tailnet name out of `hosts/`. A README path follow-up (`cc3a341e`) waits for its gate.
- **The CI fix** (§4) is `99dda5d4` on `principal/ci-stale-base-redispatch-20260926`.
  - Its first gate failed in 40 s on ZEO-RT's own plan: single quotes inside the gate's `su -c '…'`. Plan v2 is running.
  - Locally, `./internal/localci` and `./internal/delivery` pass in full.

## Update, 17:15Z: §4 corrected by a live run; #172 to #175 merged; hosts-as-code PR 2

**§4 was half wrong** (`ci-range-rule-correction-20260926.txt`). The observer's exact tuple check stands. But "no branch has to be brought up to date" is false:
- After #172 merged, the controller re-dispatched the open PRs as **manual** pipelines 198 to 201. All four failed within minutes.
- **Why:** the pinned git plugin fetches `main` only for `pull_request` events, so a manual run cannot resolve a `main` commit outside the head's history.
- **So a PR head must contain the current `main`.**
- **#176** now checks this in the controller's mirror before any dispatch, and names the case `ci.server_head_behind_main`.
- **#729 was corrected at 17:12Z.** ZEO-RT's 16:40Z post had told the operator the opposite.

**Merged:**
- #172 at 16:52Z, green on its head: deployable once `main`'s own pipeline passes;
- #173, #174 and #175 at 17:03–17:08Z, each right after GitHub's Update branch and before any check on the new head: **not deployable**, by R-31.

**Next:**
- #176 is being brought up to date and gated (`37894305`).
- **Hosts-as-code PR 2** (`principal/host-item-stream-20260926`) comes after it: each item's owning stream (r9 §7.4), plus `zeo host apply` and `undo` under r9 §7's conditions. It holds two hardenings found in self-review:
  - no change below a folder a seat can write, and none through a link (`O_NOFOLLOW`);
  - a half-applied item is journaled.
