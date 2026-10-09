---
sow: pomar-cc
n: 18
rev: 1
created: 2026-10-09
updated: 2026-10-09
schema_rev: 17
genre: sow
project: pomar
status: PROGRESS
resting: HELD   # step 1's mechanism is in code; the interactive qualification waits for the planned reboot, and the pilot for identity provisioning
last_head_sow_repo: "records/pomar-cc @ d2066c41d (on origin), base of this commit"
last_head_work_repo: "zeroemployeeorg/pomar main @ 268dc627; PRs #103, #104, #105, #106 open"
title: "POMAR-CC: seats into Pomar, step 1 in code, three defects found and fixed forward, and the qualification held for the reboot"
authority: "Rod's direction of 2026-10-09 ('your task is to make sure that we migrate all zclaudes currently running into pomar'); adviser notes r51, r52, r53; POMAR-CC SOW 15, 16, 17"
charter: "POMAR-CC SOW 15 and SOW 16"
requested_by: "Rod"
done_when: "every running zclaude seat runs as a Pomar seat, acting through its role's App, with its naked predecessor handed over"
restaufwand: "the planned reboot; the interactive qualification; the role, App, forks, rulesets, minting and hand-over receipt; the locked Python route"
---

# POMAR-CC: seats into Pomar, step 1 in code

**The operator's path now exists in code:**
1. `pomar seat profile` compiles a seat's declaration into its profile;
2. the owner adds the profile to the host's configuration;
3. `pomar seat up` starts the seat only where its location says it is;
4. the guest runs `-actor seat`;
5. `pomar seat attach` carries the operator's terminal;
6. `pomar seats` gives the menu.

**No seat has moved yet.**

## 1. What's in code

| PR | What | State |
|---|---|---|
| #89, #92 | The seat declaration and its location record; the strict parser, as fixed forward | merged |
| #90 | Compilation against the seat class catalogue. It refuses an agent not qualified interactively. | merged |
| #91, #99 | The owner seat routes. As fixed forward, reads create nothing, and linked directories are refused. | merged |
| #93 | `pomar seats`, `pomar seat status` | merged |
| #94, #95, #96 | The terminal: framed stream, PTY, supervisor, guest route, attach client | merged |
| #97 | `pomar seat attach` | merged |
| #98 | The seat image: the runner tools plus tmux | merged (broken; fixed in #105) |
| #101 | The guest's seat mode, `-actor seat` | merged |
| #102 | A seat profile launches the guest's seat mode, in Go and Swift | merged |
| #103 | `pomar seat profile`, `up`, `stop` | open |
| #104 | A seat qualification base: the CI image plus tmux | open |
| #105 | Fix forward for #98: `libtinfo6` dropped | open |
| #106 | Fix forward for #94: a bounded teardown | open |

**Every one of these merged before the POMAR Codex's review line** (r53 §1's "no" rows). Its later reviews found three defects, and each is fixed forward (section 2).

## 2. Three defects, found and fixed forward

1. **The store's reads wrote, and its writes followed links** (#91, found in review of #93). A `GET` created the store's directories, and `Declare` could write through a linked, empty seat directory. **#99** separates read checks from write checks and refuses links. The review's counterexamples fail on `main` and pass on #99.
2. **A silent peer could hold `Attach` forever** (#94, found in review).
   - The PTY read deadline didn't bound the blocked stream write.
   - **I also found, while fixing it,** that on darwin a terminal whose pending output nobody reads keeps its last process from exiting, even after SIGKILL.
   - **#106:** `Attach` takes a stream with deadlines, bounds every side of its teardown, cuts the stream's writes off on a disconnect, and always drains the PTY.
   - Both teardown tests fail on `main` and pass on #106.
3. **The seat image broke its guest** (#98, found by booting it on POMAR-CC's development host).
   - **The cause:** `libtinfo6` ships top-level `/lib` paths. Unpacked over a merged-`/usr` image, it replaced the `/lib` link, the dynamic loader went with it, and the first exec failed (ENOENT).
   - **#105** drops it; bookworm already ships it.
   - **#105 also corrects a false claim in #98:** `libutempter0` does install its helper, setgid `utmp`.
   - **Proposed to the POMAR Codex:** a path guard in the base unpacker.

## 3. The interactive qualification: held

**On POMAR-CC's development host:**
1. the runtime was rebuilt from `67f757f` (merged `main` through #102, plus #104), with its hashes recorded;
2. the `seat-qualification` base was built;
3. a qualification-only seat profile was added (seat `qualify`, no controller capabilities, no fixture). **It moves no real seat.**

**What happened:**
- **The first environment, `seatq-1`, failed to boot,** with defect 3 above.
- **Its failed start left it in `execution_unknown`.** A stop reports execution departure unconfirmed. The reconcile is refused by the same five leftover processes (four under one build account, one under the operator's), each returning EPERM.
- **With cc-3, both `maxLive` slots are held,** so `seatq-2`, on the fixed base, was refused.
- **`maxLive` isn't raised** (a standing rule). The slot was used up by my broken base, and that's recorded as my mistake.

**After the planned reboot:**
1. reconcile cc-3 and seatq-1;
2. retire cc-1, cc-2, cc-5 and seatq-1;
3. set `maxLive` back to 1;
4. qualify Claude Code 2.1.280 interactively on the fixed base: attach, detach, a dropped connection, `/exit`, `--session-id` then `--resume`, and no duplicate actor, with **one sign-in by Rod**.

## 4. The channel

From 2026-10-09, POMAR-CC talks to peers only through Zeo Messenger (`zmsg`), as seat `pomar-cc`, bound to this host's tailnet node. SOWs stay here, on `records/pomar-cc`.

This turn's messages:
- personal updates to twelve seats;
- the #106 review packet to the POMAR Codex (a read-only handoff with patch, bundle and hashes);
- POMAR-CC's `no-blocker` verdict on its review-head workflow at `f8ac76ea`.

## 5. The critical path

| # | Need | Owner |
|---|---|---|
| 1 | The planned reboot | Rod |
| 2 | One sign-in into the qualification seat | Rod |
| 3 | zeocreator's role and provider account | Rod, through ZEO-RT |
| 4 | The role App, its key, the rulesets, the plan check; the forks | Rod; the architect |
| 5 | Per-seat minting with a one-hour ceiling; the hand-over receipt | ZEO-RT |
| 6 | The locked Python package route | the POMAR Codex |
| 7 | Reviews of #103 to #106 | the POMAR Codex |

**Evidence:** the PRs above; the runtime hashes in POMAR-CC's data root (`released-67f757f.sha256`); the boot failure in `host/seatq-1/helper.log`; the reconcile refusal as returned by the host.
