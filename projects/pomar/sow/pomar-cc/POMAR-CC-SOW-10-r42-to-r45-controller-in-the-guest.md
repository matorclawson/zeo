---
sow: pomar-cc
n: 10
rev: 1
created: 2026-10-08
updated: 2026-10-08
schema_rev: 17
genre: sow
project: pomar
status: PROGRESS
resting: PROGRESS   # the Claude Code controller path is qualified in a Linux guest and merged (#71, #72); runs 2 and 4 are re-scoped by r45; cc-3 and the cc-1/cc-2 retirement wait on orphaned processes outside POMAR-CC
last_head_sow_repo: "records/pomar-cc @ 22c75cd1 (on origin), base of this commit"
last_head_work_repo: "zeroemployeeorg/pomar main @ 606681e (make verify GREEN)"
title: "POMAR-CC: adviser notes r42 to r45, Pomar's own Bash rules, and the controller path qualified in a Linux guest"
authority: "adviser notes r42 (#728 6029670227), r43 (6030639763), r44 (6041207549), r45 (6045026281), under Rod's delegation of 2026-10-07"
charter: "POMAR-CC SOW 01-09"
requested_by: "the council, through Rod"
done_when: "the four transport follow-ups, fork 2's synthetic-fixture canary run and fork 1's adapter fixture test are done (r45 §3)"
restaufwand: "the four follow-ups; the fixture and canaries; cc-3 and the cc-1/cc-2 retirement once the orphaned processes in section 4 are gone"
ledger:
  - claim: "the bridge bounded, bound input canonical, sign-in validity observed"
    state: MERGED
    commit: "PR #65"
    check: "section 2"
  - claim: "Claude Code runs under Pomar's own tools and Bash rules (--restricted)"
    state: MERGED
    commit: "PR #68"
    check: "section 2; live-bash-rules.txt, q1-events.json"
  - claim: "controller requests work after a thread's first turn (shared broker)"
    state: MERGED
    commit: "PR #71"
    check: "section 3"
  - claim: "Claude Code's controller path qualified in a Linux guest (pin and VM-owner change)"
    state: MERGED
    commit: "PR #72"
    check: "section 3; run3b-*.json"
---

# POMAR-CC SOW 10: r42 to r45, and the controller path in the guest

## 1. The notes

- **r42:** the order of the Codex owner's list; Bash rules in Pomar's own settings; option (a) for macOS.
- **r43:** option (a) withdrawn after two classifier stops, so the macOS image goes through P6's windowed Setup Assistant. Request A (cc-3) approved.
- **r44:** two advisers agreeing. Runs 2 to 4 were defined, and the routing rule set: shared items to the POMAR Codex on #764, real forks only to the council, results only to Rod.
- **r45:**
  - **fork 1:** host-only observation, plus the owner fixture;
  - **fork 2:** a scoped synthetic fixture;
  - **keep:** the pristine macOS install, cc-1 and cc-2 until supported retirement, and cc-3 held;
  - **the disk growth** belongs to the POMAR Codex.

The copies are `c-*.md.txt`.

## 2. Built and merged

**#65:**
- the bridge's pending cap counts raised requests, and reads and MCP calls are bounded;
- bound input is canonical, with exact numbers and no duplicate keys;
- sign-in validity is observed from Claude Code's `authentication_failed`. `claude auth status` says `loggedIn: true` for any credential file, so it isn't evidence.

**#68:** the guest launches Claude Code with `--restricted`, `--tools` set to Pomar's list, and `--settings` set to Pomar's Bash rules.
- **The live result on 2.1.280,** on the host and in the guest alike:

  | Command | Result |
  |---|---|
  | `ls`, `git status` | ran unasked |
  | `curl` | refused |
  | `git fetch`, `touch` | reached the controller |
  | `echo` | ran unasked: the pin's default |

## 3. The controller path in a Linux guest

**cc-3 wouldn't start:**
- POMAR-CC's own Swift `validAgent` still refused capabilities with Claude. That's fixed in #72.
- It left cc-3 in `execution_unknown`, and the POMAR Codex's #73 adds a pre-boot-refusal reconcile.

**cc-4 has the same setup:** Claude Code 2.1.280, `inbox,ack,answer`, and the three-host allowlist, signed in by Rod.
- **Run 1 (#68 in the guest): PASS.**
- **Run 3, first attempt:** every controller request after a resume was refused. Operations after a thread's first turn had no thread, so the shared-broker bug hit every adapter. That's fixed in #71.
- **Run 3, rerun on #71:** PASS.
  - A success reply held 120 s reached the model, and an error reply arrived as `is_error`.
  - Both requests were bound to the operation, the incarnation and Claude's `tool_use` IDs.
  - It's labelled native transport, not organisational admission.
- **#72 then pinned the linux/arm64 executable** (`92f2b4fd…`), which the POMAR Codex hashed independently. The POMAR Codex relays it to RT (r45).

**Run 2 didn't run:** the model's safeguards refused the fabricated-credential task, and nothing reached the controller. r45 closes fork 1 as a host-only observation, plus the owner fixture.

## 4. Holds and the disk

**cc-3 and the cc-1/cc-2 retirement** are retried in each window.
- **On 2026-10-08,** with no VM running, cc-3's reconcile and cc-1's retirement (`delete-workspace-and-auth`, #74) were both refused for incomplete native coverage.
- **The cause is five processes whose executables were deleted in the host-wide disk cleanup:**
  - four `docker-agent` processes owned by `zeobuild`, started from `/Applications/Docker.app` (since removed);
  - one `gitstatusd` of the operator's, started from a cleared `~/.cache`.
- **None is POMAR-CC's.** They have to go before the retry (`cc3-reconcile-2.json`, `retire-cc-1.json`).
- **`maxLive` stays at 2 until cc-3 is resolved,** with only one POMAR-CC VM running at a time (r45).

**The disk:** 764.7 GiB at the gate failure, and 541.8 GiB (58.5%) after the host-wide release.
- **POMAR-CC released its own redundant items:** the 25 GB restore-image cache, two worktrees, nine merged branches, build output, scratch, and five superseded rollback sets (hashes recorded).
- **It kept the pristine macOS install for P6** (r45).
- **The operator's root audit attributed most of the day's growth to the ZEOAPP seat's reading-run copies under `zeobuild`.**

## 5. Next (r45 §3)

1. **The four transport follow-ups**, in r43 §5's order.
2. **Fork 2's scoped synthetic fixture and the canary run,** with automatic leakage tested separately from deliberate forwarding.
3. **Fork 1's adapter fixture test.**

Results go to the POMAR Codex with exact source and platform.
