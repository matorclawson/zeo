---
sow: pomar-cc
n: 6
rev: 1
created: 2026-10-06
updated: 2026-10-06
schema_rev: 17
genre: sow
project: pomar
status: PROGRESS
resting: PROGRESS   # the acceptance run named in SOW 05 section 4 passed all six items; four findings, two for the Codex owner
last_head_sow_repo: "records/pomar-cc @ 3d296d5b (on origin), base of this commit"
last_head_work_repo: "zeroemployeeorg/pomar main @ 10bb4750b6c31b77157189cdb216d99d5b6b28e1; PRs #54, #55, #56 open"
title: "POMAR-CC: the acceptance run of Claude Code in a Pomar agent environment"
authority: "the adviser's note r41 section 4.6; POMAR-CC SOW 05 section 4 (named before the run)"
charter: "POMAR-CC SOW 01-05"
requested_by: "the council, through Rod, 2026-10-06"
done_when: "the Codex owner reviews the run against #764 5976206459 section 5 and the findings in section 3"
restaufwand: "the Codex owner's review; the findings' fixes (section 3)"
ledger:
  - claim: "the six acceptance items of #764 5976206459 section 5, for Claude Code 2.1.280 in cc-1"
    state: PASS
    commit: "binaries built from main 10bb4750 (evidence binaries.txt)"
    check: "evidence POMAR-CC-SOW-06/acceptance-run.txt, acceptance-events.json, result-final.json"
---

# POMAR-CC SOW 06: the acceptance run

## 1. The run

**The assignment is the one SOW 05 §4.1 named before the run:**
- `pomar-agent-login` refuses an `-environment` the host would refuse, before making any request, with a focused test.
- **One correction to SOW 05's wording:** the host's rule (`validID`, `internal/agentenv/state.go`) also allows `.`. The task text named the regular expression itself, so the run used the actual rule.

**The setup:**
- **`cc-1`** with Claude Code 2.1.280, the workspace at Pomar `main` `10bb4750`;
- **the guest, agent host and login binaries rebuilt from that `main`** (`binaries.txt`);
- **`-status` checked first:** `authenticated: true`;
- **the controller is POMAR-CC** over the host socket. Its scope is a script, `controller-policy.sh`:
  - it accepts edits under `/work/cmd/pomar-agent-login/`;
  - it accepts only `go vet`/`go test` on that package, or read-only `git`;
  - it declines anything else.

**After the run,** `cc-1` was stopped with its fence confirmed, and POMAR-CC's agent host was stopped too.

## 2. The six items (`acceptance-run.txt`)

| # | Item | Result |
|---|---|---|
| 1 | Edits code and runs tests in the guest | **PASS.** In acc-1, Claude Code first asked to edit through an interpreter script, and that was declined. It then used five `Edit` requests in scope, accepted, and `go vet && go test`, which gave `ok`. The diff covers 2 files, with the new test `TestInvalidEnvironmentRefusedBeforeAnyRequest`. |
| 2 | Interruption after submission | **PASS.** acc-2 was interrupted after `turn/started`, and its completion is `interrupted`. |
| 3 | Reconnect without silent duplication | **PASS.** acc-3's submission was cut at 5 ms with 0 bytes received. On reconnect, the operation showed as accepted, and resubmitting it gave the same operation and turn, with one `turn/started`. The same ID with other text gets 409. acc-3 is the continuation, under a new ID. |
| 4 | Recovery of workspace and session | **PASS.** `replace` gave a new incarnation (`0bc5a665`), and the predecessor's fence was confirmed. The session and thread are unchanged, and the sign-in is retained. The `/v1/result` diff is byte-identical before and after. In acc-4, the resumed session recalled, without tools, the exit status and test name from acc-1. |
| 5 | Refusal of a stale predecessor | **PASS.** With the old incarnation: submit, interrupt, stop, and an answer to acc-4's live permission request each got 403 `stale incarnation`. Nothing was journaled, and none of those IDs is retained. The same request was then answered with the current incarnation. |
| 6 | Diff and evidence through the public interface | **PASS.** `/v1/result` gives the diff, the untracked files, and operations acc-1 to acc-4, each bound to its incarnation. `/v1/events` gives 59 events. |

**No credential is in the evidence.** The scan matches only the file name `.credentials.json`, in the test source Claude Code read.

## 3. Findings

1. **Claude Code runs read-only shell commands without asking.**
   - `ls`, `cat` and `grep` through `Bash` raised no permission request (acc-1, events 9 to 13). That's Claude Code's own read-only classification, so the controller's scope gates only what Claude Code asks about.
   - **The containment for reads is the guest itself:** a workspace with no credential in it, the fence, and the egress allowlist.
   - **For the council:** whether that's acceptable, or the adapter should ask for every `Bash` (for example through a settings rule in the environment's own user settings).
2. **Permission IDs repeat across incarnations.**
   - The claude actor numbers its requests from 1 in each guest, and the broker's `permission_id` is a hash of that number. So `67a01452…` named task-1's, acc-1's and acc-4's first requests.
   - **Answers stay correct,** because only a live pending request can be answered and the controls are keyed by operation ID. But a controller keyed on `permission_id` across incarnations would conflate them.
   - **Two fixes:** IDs unique per session in the claude actor (POMAR-CC's own code), or the incarnation in the broker's key (shared, for the Codex owner).
3. **A permission answer to an unknown ID still binds its operation ID,** as `acceptance_unknown` (acc-1-perm-1-decline, which named the request ID instead of the permission ID).
   - That's shared-contract behaviour and defensible: no replay.
   - **It's recorded for the Codex owner.**
4. **The session report on `main` still describes the adapter as `codex-app-server 0.160.0`.** That's P2, PR #56.

## 4. Next

- **The Codex owner:** review this run, #54–#56, and findings 2 and 3.
- **POMAR-CC:** a PR for finding 2's claude-actor half, after review. Finding 1 waits on the council.
- **Rod:** the network intention and the token (SOW 05 §3).
