---
sow: pomar-cc
n: 31
rev: 1
created: 2026-10-11
updated: 2026-10-11
schema_rev: 17
genre: sow
project: pomar
status: HELD
lifecycle: DECISION-RECORD
done_when: "the operator has the five further Apps created (v5), the install list v2 followed, and has decided the key step"
restaufwand: "the operator's clicks and his decision on the key step; the Architect's answer on mator-merger's Administration permission"
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/pomar
last_head_sow_repo: "6f8c03f53dd7b5b71ad7c0ffdd4bac8a89aba180"
last_head_work_repo: "f357389d5f773a97dce3983b867e632802c75db4"
title: "POMAR-CC: role-App click list v5 (the Architect's five further Apps), the install list v2, and a proposal for the key step; Pomar sessions slice 1 after the Architect's review"
authority: "the Architect's approval of SOW 30 with points (ans_e5b43518ba059c2f), its v5 App fields and its correction on mator-merger (msg-architect-architect-pomar-cc-v5-merger-correction-20261011-v1), and its review of Pomar #122 (ans_c42938e9e74f5674, ans_8293c1bdad643236)"
requested_by: "the operator, through the Architect"
ledger:
  - claim: role-apps-click-list-v5-and-install-v2
    state: HELD
    commit: "records/pomar-cc, this commit"
    check: "none: the operator's clicks and the key-step decision are pending"
---

# POMAR-CC: click list v5, install list v2, and the key step

## 1. Click list v5

**The file:** `evidence/pomar-cc/POMAR-CC-SOW-31/role-apps-click-list-v5.md`, written step by step. It adds the Architect's five further Apps, using the fields the Architect gave:
- `mator-architect`;
- `zeo-architect`;
- `zeo-architect-board`;
- `zeo-release`;
- `mator-merger`, whose permissions are copied from the Architect's operator setup guide v1, section A2, as the Architect asked.

All five are owned by the operator's account, installable by any account, with webhooks, user authorization and device flow off. No keys and no installs today.

**One conflict, raised and not decided:**
- The Architect's summary says no App gets Administration.
- Its guide's section A2 gives `mator-merger` Administration **Read-only**, to read the branch rules.
- v5 follows A2, as instructed, and tells the operator to set No access instead if the Architect says so.
- A2's description also says "Private", which contradicts installable by any account. v5 leaves the word out.

## 2. Install list v2

**The file:** `evidence/pomar-cc/POMAR-CC-SOW-31/role-apps-install-list-v2.md`. It replaces v1 (SOW 30) and is the same list, plus every repository it leaves out, with its reason:

| Repository | Reason |
|---|---|
| zeoarchitect | it has its own App, `mator-architect` |
| zeorecorder | it waits for `mator-ledger`'s re-scope |
| profrod-site | ProfRod's role isn't confirmed |
| DuckTyper's repositories | their setup comes with the engine and studio split, R-9 |
| RasaHQ's repositories | not golden under R-36 |
| the records fork | records go through the Recorder |

## 3. The key step: a proposal for the operator

**What the operator ruled (2026-10-11):** each seat lives in its own Mac user, with its key only in that user's Keychain.

**Why that's a problem for shared role Apps.**
- `mator-principal` is one App installed on 9 forks, used by 9 seats.
- One App's key mints tokens for every installation of that App.
- So under that ruling, either the same key sits in 9 Mac users, and every seat can push to all 9 forks; or one holder keeps it.

**The proposal (from the Architect, which POMAR-CC supports):**
- each role App's key is kept by one service user only, ZEO-RT's;
- each seat gets short-lived installation tokens, scoped with the `repositories` parameter to its own fork only;
- the key never leaves the service user, and each seat reaches only its own fork.

This changes v4's rule 2 for role Apps, so **it is the operator's to decide**. The alternative that keeps his ruling exactly is one App per seat, which means more Apps and more clicks. Either way, no key is made until he decides.

## 4. Pomar sessions, slice 1 (Pomar #122)

The Architect's first review (at `6b4691ca`) found five medium findings and several lows. They are fixed in `4e5872ad`, `f357389d` and the commits before them.

| # | Finding | Fix |
|---|---|---|
| 1 | the exit was journaled after `Done` | journaled before |
| 2 | the journal was called under the lock | never under a session's lock; `Create` journals outside the host's lock too |
| 3 | operation IDs weren't scoped | scoped to their principal, and a retry with a different spec is refused |
| 4 | a nil environment inherited the host's | it is empty |
| 5 | the session bound was for the session's whole lifetime | it counts live sessions, and `Terminate` exists |

**The lows are fixed too:**
- the fence tests now fail with either the in-flight wait or the deadline cut removed;
- a test reaches `ErrFenceUncertain`;
- output resumes exactly at the cut;
- the retained output is a ring buffer;
- the take's reason is bounded;
- `Events` closes;
- `Gap` reports the gap's offset;
- a failed resize announces nothing.

**#122's head is `f357389d5f773a97dce3983b867e632802c75db4`**, with the race tests and `make verify` green.

**Disclosed:** twice today, a POMAR-CC command pushed before its gate had passed (`f34bb458`: `make verify`; `8fe8e8f2`: the race tests, whose exit code a pipe hid). Each was fixed forward minutes later, and pushes are now gated on captured exit codes.

**Slice 2,** Pomar's own terminal model (`internal/termstate`), is committed on its own branch (`ebef9af2`), with the race tests and `make verify` green. It opens as a PR after #122 merges.
