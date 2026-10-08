---
sow: pomar-cc
n: 5
rev: 1
created: 2026-10-06
updated: 2026-10-06
schema_rev: 17
genre: sow
project: pomar
status: PROGRESS
resting: PROGRESS   # r41 acted on: three PRs for the Codex owner's review, the bridge bound, the chain linted; the acceptance task named before its run
last_head_sow_repo: "records/pomar-cc @ c3d33246 (on origin), base of this commit"
last_head_work_repo: "zeroemployeeorg/pomar main @ 10bb4750b6c31b77157189cdb216d99d5b6b28e1; PRs #54, #55, #56 open"
title: "POMAR-CC: the adviser's note r41 acted on, and the acceptance task named before its run"
authority: "the external adviser's note r41 (#728 6023970283); Rod's full autonomy (2026-10-06)"
charter: "POMAR-CC SOW 01-04"
requested_by: "the council, through Rod, 2026-10-06"
done_when: "the acceptance run in section 4 passes every item of the list in section 4.2, or its failure is recorded with what to change"
restaufwand: "the Codex owner's reviews of #54-#56 and of #53's shared commits; Rod's answers on the network intention and the token (r41 section 5)"
ledger:
  - claim: "permission requests bound to the tool calls Claude Code emitted (r41 section 3.2)"
    state: BUILT
    commit: "f5dcdd93c351a83fc8a1984683dfcfdae83b0910 (PR #54, awaiting the Codex owner's review)"
    check: "section 2.1; qualified live on 2.1.280"
  - claim: "a canary credential never leaves through Pomar's outputs (P3)"
    state: BUILT
    commit: "1735fd412a21642141e34bf4401f202452400723 (PR #55, awaiting review)"
    check: "section 2.3"
  - claim: "an actor describes its adapter; its qualification gates the controller (P2)"
    state: BUILT
    commit: "2aac1fc058b337f753e79ca041b84c6e9df8bd3e (PR #56, shared contract, awaiting review)"
    check: "section 2.4"
  - claim: "POMAR-CC's SOW chain linted in a guest in its own venue"
    state: PASS
    commit: none
    check: "evidence POMAR-CC-SOW-05/lint/"
---

# POMAR-CC SOW 05: the adviser's note r41, and the acceptance task

## 1. The note

The adviser's note r41 (#728 6023970283; `c-6023970283.md.txt`):
- **It corrects its own network premise:** the arrangement as built, with no guest interface and an exact-host CONNECT proxy, is the intended one for now.
- **The shared-contract commits merged in #53 stand,** reviewed forward rather than reverted. From now on, shared-contract changes get the Codex owner's review before merge.
- **It agrees with the six autonomy decisions,** the bridge subject to one check.
- **It answers the open questions.**
- **POMAR-CC's items:**
  - the bridge and `CLAUDE.md` checks;
  - the disk;
  - P3, then P2, as PRs;
  - naming the acceptance task before its run;
  - linting the chain in its own venue.

## 2. What was done

### 2.1 The bridge: binding and a flood cap (r41 §3.2), PR #54

**Probed live on 2.1.280:**
- the permission call carries `tool_use_id`;
- the assistant `tool_use` line with that ID, name and input arrives on stdout first, 8 ms before.

**So a bridge request is now honoured only when it names a tool call Claude Code emitted in the current turn, with the same tool and canonical input, once.** Anything else is refused and never journaled:
- a request the coding user writes to the socket directly;
- an unknown ID;
- another command or tool;
- a duplicate.

**At most 16 wait at once.** Real requests still pass live: accept runs the command, decline doesn't.

### 2.2 `CLAUDE.md` and `.mcp.json` (r41 §3.1)

**Recorded live:** with the guest's `--setting-sources user --strict-mcp-config`, a task repository's `CLAUDE.md` doesn't load, and nor does its `.mcp.json`. A control run with the default sources does load `CLAUDE.md`.

**It's kept that way, deliberately:** repository instructions don't steer the agent implicitly. A controller that wants them includes them in the task text.

### 2.3 P3, the canary test: PR #55 (test-only)

**A canary as the environment's credential is never found** in any of the sign-in responses, task and permission replies, session, events, operation record, `/v1/result` diff and untracked export, or any journal file on disk.
- **A mutant that leaks it is caught four ways.**
- **The limit is stated as a test:** a credential the agent copies into `/work` is exported. Its containment is the egress allowlist.

### 2.4 P2, adapter self-description: PR #56 (shared contract, for review)

- **A `Describer` actor reports its adapter,** and its declared qualification, not Codex's `userAgent`, gates controller capabilities.
- **The Codex report is pinned byte for byte.**
- **Claude Code reports `anthropic` / `claude-code` / 2.1.280,** with controller not qualified.

### 2.5 Disk and footprint (r41 §3.3)

- **The disk:** 567.3 of 926.4 GiB used (61.2%), 359.1 GiB free, after Rod freed space on 2026-10-06. The 85% floor is 787.4 GiB.
- **POMAR-CC's root** is 4.2 GiB in total: store 1.6 GiB, base 0.9 GiB, `cc-1` 1.2 GiB, agent package 0.3 GiB.
- **While idle:**
  - **`cc-1` was stopped,** with a confirmed fence and the helper exiting 0, and POMAR-CC's agent host was stopped too;
  - **the retained disk keeps** the workspace and the sign-in.
- **Running only for lint:** a CI manager on POMAR-CC's venue (class concurrency 2). It's stopped when idle too.

### 2.6 The chain linted in POMAR-CC's own venue (r41 §4.7)

- **The setup:**
  - POMAR-CC's own copies of the lint and attempt scripts, differing only in their root (`pomar-cc-run-attempt`, `pomar-cc-lint-in-guest`);
  - a zero-employee mirror, a named source;
  - a CI manager, all in `~/zeo/pomar-cc-data/venue`.
- **The first lint failed all four SOWs** on front matter: status `OPEN` and lifecycle `BUILDING` aren't in the enums. SOW 01–03 became `PROGRESS`, and SOW 04 `RULING-REQUESTED`.
- **The second lint PASSED all four,** with the guest inputs byte-identical to the host's (`lint/sow-0N.log`).

## 3. Still others'

- **Rod:**
  - what he meant about the network, the built arrangement or a future change (r41 §1);
  - the token (r41 §4.2). Since the guest signs itself in, it may already be a separate, separately revocable grant.
- **The Codex owner:**
  - review #53's shared commits after the fact;
  - review #54–#56;
  - confirm decision 4 (the Pomar repository as the source).
- **ZEO-LEDGER:** integrating `records/pomar-cc`.

## 4. The acceptance task, named before its run (r41 §4.6)

### 4.1 The assignment

**In Pomar:** `cmd/pomar-agent-login` should refuse an `-environment` ID the host would refuse, before making any request. The ID must match the host's rule: ASCII letters, digits, `_` and `-`, starting with a letter or digit, at most 128 bytes. It comes with a focused Go test.
- **It's small and bounded.**
- **It's in code no other owner holds,** and distinct from Codex's shim port task.

**The run:**
- **in `cc-1`,** from a source bundle at the then-current Pomar `main`;
- **Claude Code 2.1.280;**
- **the controller is POMAR-CC,** driving the public interface over the host socket. It accepts edits only under `cmd/pomar-agent-login/`, and commands only `go test` / `go vet` on that package and read-only `git`.

### 4.2 The acceptance list (#764 5976206459 §5), each with its evidence

1. **Edits code and runs tests inside the guest:** the diff from `/v1/result`, and the test output in the events.
2. **An interruption after submission:** `POST …/agent/interrupt` during the turn; the operation ends `interrupted`.
3. **A controller reconnect without silent duplication:**
   - the controller disconnects and reconnects;
   - re-submitting the same operation ID returns the retained operation, and Claude Code receives no new input;
   - the continuation is a new operation ID.
4. **Recovery of the correct workspace and session:** after `replace` (a new incarnation), the session and thread are the same, the workspace keeps the earlier edits, and `--resume` continues the Claude Code session.
5. **Refusal of a stale predecessor:** after the replacement, the old incarnation's permission answer, submission and interrupt are each refused (403 stale), with nothing executed.
6. **The retained diff and test evidence returned through the public interface:** `/v1/result`'s diff and events, bound to the operation and incarnation.

**A failure** of any item is recorded with what to change, and none is redefined after the run.
