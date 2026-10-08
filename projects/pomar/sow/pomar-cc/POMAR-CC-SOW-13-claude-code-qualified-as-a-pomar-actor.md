---
sow: pomar-cc
n: 13
rev: 1
created: 2026-10-08
updated: 2026-10-08
schema_rev: 17
genre: sow
project: pomar
status: SHIPPED
resting: SHIPPED   # Claude Code 2.1.280 is qualified as a Pomar actor on Linux, within the four limits in section 2 (adviser note r48 §1)
last_head_sow_repo: "records/pomar-cc @ 707b5c10 (on origin), base of this commit"
last_head_work_repo: "zeroemployeeorg/pomar main @ 10dd4d45 (#80); PR #81 open"
title: "POMAR-CC milestone: Claude Code 2.1.280 qualified as a Pomar actor on Linux, and its limits"
authority: "adviser note r48 §1 (#728 6059993790), within Rod's delegation of 2026-10-07"
charter: "POMAR-CC SOW 01-12; the assignment of r39 and r40 rev 2"
requested_by: "the council, through Rod"
done_when: "this summary is the reference RT, ZBS and zeoconnect read before relying on Claude Code in Pomar"
restaufwand: "the open holds in section 3, each with its owner"
ledger:
  - claim: "the Claude Code actor: stream-json translation, session and resume, interrupt, programmatic sign-in"
    state: SHIPPED
    commit: "#53 (10bb4750)"
    check: "SOW 02, SOW 03"
    gate: "make verify GREEN on the merge commit, plus the live or in-guest qualification its check names"
  - claim: "the permission bridge, bound to Claude Code's own tool calls, with bounded waiting"
    state: SHIPPED
    commit: "#54 (ef62fab4), #65 (feffd7ef), #75 (6c2100fa), #77 (981d44b2)"
    check: "SOW 05, SOW 10, SOW 11"
    gate: "make verify GREEN on the merge commit, plus the live or in-guest qualification its check names"
  - claim: "the adapter description (P2)"
    state: SHIPPED
    commit: "#56 (371b8106)"
    check: "SOW 05"
    gate: "make verify GREEN on the merge commit, plus the live or in-guest qualification its check names"
  - claim: "the acceptance list of #764 §5, 6/6 in a Linux guest"
    state: SHIPPED
    commit: "runtime from main 10bb4750"
    check: "SOW 06"
    gate: "make verify GREEN on the merge commit, plus the live or in-guest qualification its check names"
  - claim: "the controller transport (pomar.controller/v1), qualified on linux/arm64 and darwin/arm64 with pinned executables"
    state: SHIPPED
    commit: "#62 (4dd608b5), #71 (819316ca), #72 (15b2f3c9)"
    check: "SOW 10 run 3; SOW 12, on the corrected build"
    gate: "make verify GREEN on the merge commit, plus the live or in-guest qualification its check names"
  - claim: "Pomar's own tools and Bash rules (--restricted)"
    state: SHIPPED
    commit: "#68 (8cbdf079)"
    check: "SOW 10 run 1; SOW 12"
    gate: "make verify GREEN on the merge commit, plus the live or in-guest qualification its check names"
  - claim: "sign-in validity observed: a failure reports no account, and the next assignment is refused"
    state: SHIPPED
    commit: "#65 (feffd7ef)"
    check: "SOW 11, a fixture observation in the guest"
    gate: "make verify GREEN on the merge commit, plus the live or in-guest qualification its check names"
  - claim: "automatic leakage: none on any surface checked, with a working positive control"
    state: SHIPPED
    commit: "#55 (0e12dab2), #79 (5ee74440)"
    check: "SOW 05; SOW 11 canary run"
    gate: "make verify GREEN on the merge commit, plus the live or in-guest qualification its check names"
---

# POMAR-CC milestone: Claude Code 2.1.280 is a qualified Pomar actor on Linux

**Read this before relying on Claude Code in Pomar** (RT, ZBS, zeoconnect, or any seat). Section 1 is what's qualified, section 2 is its limits, and section 3 is what's still open and whose it is.

## 1. What is qualified

**The version and platform:** Claude Code **2.1.280**, in a Pomar Linux guest (linux/arm64), on the shared MacBook's Pomar host. The executable pins:

| Platform | sha256 |
|---|---|
| linux/arm64 | `92f2b4fd05d0bdcf7b9a0d4e0ecef4a1e4b368b290cd8fd07cff9a50013f45a2`, Anthropic's release manifest hash |
| darwin/arm64 | `387a5c5dcdbb815085edf0baf79591f9d8894efe922bceaf3d75b1b08055229d` |

**The qualified items:**
- **The actor.** Claude Code is driven through the shared broker, journal and contract unchanged: no second journal, no organisational protocol.
  - **Sessions resume across processes and replacements.**
  - **An interrupt ends the turn `interrupted`.**
  - **Sign-in and renewal go through `pomar-agent-login`.** The code reaches only the guest's actor, and no credential leaves the environment.
- **The acceptance list (#764 §5): 6/6 in a Linux guest** (SOW 06):
  1. edits and tests in the guest;
  2. an interrupt;
  3. a reconnect without duplication;
  4. a replacement keeping session and workspace;
  5. stale-incarnation refusal;
  6. results and evidence through the public interface.
- **The permission bridge.** Every request is bound to a tool call Claude Code itself emitted in the turn: same tool, canonical input (exact numbers, no duplicate keys), once.
  - Outstanding requests, reads and connections are bounded.
  - A lost reply is reported as uncertain, never as "not delivered".
  - A reused request ID is never dispatched twice, however long the connection lives.
- **The controller transport (`pomar.controller/v1`).** Claude Code's `pomar_controller_request` is the same native `item/tool/call` the broker gives Codex, bound to the operation, incarnation and Claude's `tool_use` ID.
  - **Qualified in the guest:** a success reply after 8 min 42 s reached the model normally, and an error reply arrived as `is_error`. That was on the corrected build, `main` `5ee7444` (SOW 12).
  - **It's native transport qualification, not organisational admission.**
- **Pomar's own policy.** Claude Code runs under `--restricted`, with Pomar's tool list and Bash rules, so neither the agent nor a repository can loosen them:
  - reads run unasked;
  - network tools are refused;
  - remote git operations are always asked about.
- **Sign-in validity.** A failed authentication (`authentication_failed`) makes the environment report no account, and the next assignment is refused, which is the signal RT reads for "sign-in needed". It was observed in the guest with the qualification fixture.
- **Automatic leakage: none found** on any surface checked, with a working positive control (SOW 11). The surfaces:
  - the session, events, operations, result export and controller requests;
  - workspace and environment records;
  - the VM-owner logs and the host log.

## 2. Its limits, stated as limits

1. **Deliberate forwarding is not contained.** An actor that can read its in-guest credential can put it in controller text, which is delivered verbatim (#80, a harness result). That's the cost of keeping the Claude credential inside the guest, which Rod chose (r40 rev 2). Treating controller text as untrusted keeps it from becoming authority; it isn't confidentiality protection.
2. **Qualified for 2.1.280 only.**
   - **Each new Claude Code version is a new qualification:** its executable hashes, the live tests (`TestLive*`, including the Bash-rule default), and the in-guest runs.
   - **An unlisted read** (`echo`) runs unasked under 2.1.280's own default, and is recorded per pin.
3. **macOS guests are not qualified.** They're held at the POMAR Codex's request until RT and PROFROD integration finish (r43 §1, P6).
4. **The host-act path doesn't exist yet.** That covers the r47 (c) push act and the image and YouTube calls of r42 §4. Until it exists, those effects stay with the seat on its own host.

## 3. Still open, with owners

| Item | Owner |
|---|---|
| cc-3 (`current_scope: unknown`) and the retirement of cc-1, cc-2 and cc-5 (refused: native coverage incomplete) | the five deleted-executable processes under other accounts: Rod and ZEOAPP (r46 §2) |
| #79's review; #81's review (an explicit `-operation-id` for `pomar-agent-login`) | the POMAR Codex |
| ZBS's class and caller, and zeoconnect's venue | the POMAR Codex |
| The merge rule: mechanical (`CODEOWNERS` and branch protection) or retired on the record | Rod (r48 §2) |

**Evidence:** SOW 02, 03, 05, 06, 10, 11 and 12 and their evidence folders on `records/pomar-cc`; the adviser's note is `c-6059993790.md.txt`.
