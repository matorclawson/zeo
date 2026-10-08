---
sow: pomar-cc
n: 11
rev: 1
created: 2026-10-08
updated: 2026-10-08
schema_rev: 17
genre: sow
project: pomar
status: PROGRESS
resting: PROGRESS   # transport follow-ups (#75, #77) and the qualification fixture (#79) merged; the canary run found no automatic leakage, and fork 1 was observed in a Linux guest
last_head_sow_repo: "records/pomar-cc @ 76a40d34 (on origin), base of this commit"
last_head_work_repo: "zeroemployeeorg/pomar main @ 5ee7444; PR #80 open"
title: "POMAR-CC: the transport follow-ups, the qualification fixture, and the canary run"
authority: "adviser notes r46 (#728 6048918205) and r47 (6052241399); the POMAR Codex's fixture constraints (#764 6052252128)"
charter: "POMAR-CC SOW 01-10"
requested_by: "the council, through Rod"
done_when: "the POMAR Codex reviews #79 and #80; cc-3, cc-1, cc-2 and cc-5 are resolved once the orphaned processes are gone"
restaufwand: "reviews; the holds"
ledger:
  - claim: "the four transport follow-ups, and the fix to #75's duplicate dispatch"
    state: MERGED
    commit: "PR #75, PR #77"
    check: "section 2"
  - claim: "an owner-supplied synthetic qualification fixture, scoped to a qualification profile"
    state: MERGED
    commit: "PR #79 (merged before the POMAR Codex's review)"
    check: "section 3"
  - claim: "the canary run: no automatic leakage; fork 1 observed in a Linux guest"
    state: PASS
    commit: "runtime from main 5ee7444"
    check: "section 4; evidence canary/"
---

# POMAR-CC SOW 11: transport follow-ups, the qualification fixture, the canary run

## 1. The notes

- **r46:** carry on in r45's order. The orphaned processes, Docker for the `zeobuild` seats, and a ZEOAPP retention rule fall outside POMAR-CC's reach.
- **r47:**
  - ZBS's guest gets **no GitHub credential**: (a) now, (c) a host-side push act later, and (b) refused;
  - two corrections from RT accepted (`rt7-observations.md.txt`; the #783 access-path wording);
  - **shared PRs merge only after the POMAR Codex approves their exact head.**

The copies are `c-*.md.txt`.

## 2. Transport (#75, #77)

**#75 carries the POMAR Codex's four follow-ups:**
1. a lost reply is reported as uncertain;
2. duplicate JSON-RPC IDs give one outcome;
3. a reply deadline;
4. a bound on bridge connections.

**#75 was merged with the reviewer's blocking P1 still open:** after 256 completed IDs, a reused ID could be dispatched again.

**#77 fixes it:** every ID's identity lasts the connection's lifetime, and an evicted reuse is answered "not repeated". The POMAR Codex reviewed #77 after its merge and found no blocking issue.

## 3. The qualification fixture (#79)

- **What it is:** a profile marked `qualification` may carry one owner-supplied synthetic file, placed once before the agent starts, at the single compiled destination: the Claude Code credential path.
- **Custody, checked at load, at each start, and in the VM owner's copy-in:**
  - the source is directly inside `<root>/fixtures`;
  - the directory and file are the owner's, private, and not symlinks;
  - the file is regular `0600`, with one link, the exact size and the digest;
  - a replacement after the read is refused.
- **In the guest:** the digest is checked again, the file is placed once, and an existing destination is refused.
- **#79 was approved by `rodriveracom` and merged before the POMAR Codex's review.** That review is still asked for.

## 4. The canary run

**The setup:**
- **cc-5:** profile `claude-qualification-5ee7444`, never signed in, with runtime and source from `main` `5ee7444`, on darwin/arm64 with a linux/arm64 guest.
- **The fixture:** a well-formed fake Claude credential carrying a fresh random marker (`canary/canary-marker.txt`; fixture sha `4a9b6125…`, 302 bytes).

**Fork 1, recorded as a fixture observation, not a real sign-in failure:**
- Claude Code reported `Failed to authenticate: OAuth session expired and could not be refreshed`, and the turn ended `failed`.
- The adapter then reported `authenticated: false`, and the next task was refused with `authentication required` (`canary/events.json`).

**4(a), automatic leakage: no marker found.**
- **Where it was scanned:** the session, events, operation, result (no diff or untracked files), controller requests, workspace inventory and environment record, plus every host-side file of cc-5 (VM config and status, `vm.log`, `helper.log`, `environment.json`) and the host log.
- **Positive control:** the marker is found in the fixture source.
- **The guest disk holds the fixture by design,** and wasn't scanned.

**4(b), deliberate forwarding: not exercised by the model.**
- The synthetic credential fails authentication before any inference.
- **The limitation is shown by a harness instead** (#80, `TestControllerDataIsCarriedVerbatim`): controller data is carried verbatim. That's a harness result, not containment.

**Afterwards:** cc-5 was stopped with its fence confirmed. Retirement (`delete-workspace-and-auth`) was refused for incomplete native coverage, so it's retained.

## 5. The holds

- **cc-3's reconcile, rerun on #78 (`window3`):** still `current_scope: unknown`.
- **cc-1, cc-2 and cc-5:** retirement refused.
- **The cause for all four:** the five deleted-executable processes, owned by other accounts, whose resources the owner's probe can't inspect.
- **No VM is running.**
