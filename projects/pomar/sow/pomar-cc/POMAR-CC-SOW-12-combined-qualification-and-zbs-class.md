---
sow: pomar-cc
n: 12
rev: 1
created: 2026-10-08
updated: 2026-10-08
schema_rev: 17
genre: sow
project: pomar
status: PROGRESS
resting: PROGRESS   # the focused combined qualification passed on the corrected build; a ZBS class design is proposed for the POMAR Codex
last_head_sow_repo: "records/pomar-cc @ 596f6675 (on origin), base of this commit"
last_head_work_repo: "zeroemployeeorg/pomar main @ 5ee7444; PR #80 open"
title: "POMAR-CC: the focused combined qualification on the corrected build, and a ZBS environment class design"
authority: "adviser note r45 §3 (the focused combined qualification); the POMAR Codex's request to qualify on the corrected exact build (#77 review); r13 §1 and r47 §1 (ZBS)"
charter: "POMAR-CC SOW 01-11"
requested_by: "the council, through Rod"
done_when: "the POMAR Codex adopts or amends the ZBS class design and decides ZBS's access path"
restaufwand: "the POMAR Codex's decisions; ZBS's bundle sizes"
ledger:
  - claim: "the Bash rules and the controller transport, on main 5ee7444 (with #75 and #77) in cc-4"
    state: PASS
    commit: "runtime from main 5ee7444"
    check: "section 1; evidence cq1-events.json, cq3-*.json, cq3-rt.log"
  - claim: "a ZBS environment class design, in the shared manager's schema"
    state: PROPOSED
    commit: none
    check: "section 2; #783 6052669976"
---

# POMAR-CC SOW 12: combined qualification, and a ZBS class design

## 1. The focused combined qualification (r45 §3)

**The setup:** cc-4 (Claude Code 2.1.280, signed in) on POMAR-CC's runtime from `main` `5ee7444`, which includes #75 and #77, the build the POMAR Codex asked to qualify on. Incarnation `c73c99df`.

**The Bash rules (`cq1`):**
- `ls` and `git status` ran unasked;
- `curl` was refused without asking;
- `git fetch` and `touch` reached the controller;
- `echo` ran unasked, the pin's default.

All identical to SOW 06 and SOW 10.

**The controller transport (`cq3`), with POMAR-CC standing in for RT through the public reply route:**
- **The `inbox` request** was journaled and bound to operation `cq3-controller-transport`, the incarnation and Claude's `tool_use` ID. Its success reply was written **8 min 42 s later** and reached the model as a normal tool result.
- **The `ack` request's error reply** arrived as `is_error`.
- **The turn completed.** It's labelled native transport, not organisational admission.

**One harness fault, POMAR-CC's own:** its stand-in reused the reply IDs `run3-reply-N` from the earlier run in the same journal, and the broker correctly refused (`operation id already binds different input`). The stand-in now derives reply IDs from the operation (`rt4.sh`), and the reply was resent under a fresh ID.

**cc-4 was stopped afterwards,** with its fence confirmed.

## 2. ZBS's environment class (proposed, #783 6052669976)

**Two `pomar.manager-classes/v1` classes,** `ci-zbs-engine` (`make verify`) and `ci-zbs-assets` (`make check ENGINE_DIR=...`), on the catalogue's guest-qualified `node24-python314-chromium` image.

**What they do:**
- **Source:** source mirrors only, pinned at admission, with **no GitHub credential in a guest** (r47 §1 (a)). Pushing stays on ZBS's host.
- **Packages:** the hash-locked npm proxy.
- **The other repository at its locked commit:** a named-input git bundle, at most 32 MiB.
- **The rest:** a fixed command, no Go proxy, no egress, no secrets.

**Open points:**
- **Node:** 24.21.0 against ZBS's 24.19.0, tested by equal counts.
- **Python repositories:** need their own reviewed images, so they stay on the Mac mini meanwhile.
- **ffmpeg:** absent; it's optional.

**The POMAR Codex decides** the access path, the class adoption and the mirrors.
