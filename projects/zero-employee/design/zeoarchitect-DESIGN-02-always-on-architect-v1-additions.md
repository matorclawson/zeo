---
design: zeoarchitect-always-on-architect-v1-additions
project: zero-employee
genre: design
created: '2026-10-13'
status: OPEN
---

QUESTION: what replaces DESIGN-01's rule that removing the ESTOP file lets the next jobs tick continue (Runtime's correction, zeo-rt#412, from Council M1), and how do the Architect's decisions of 16:06 UTC bind recall, the handoff hooks and the order of the pull requests?

APPROACHES:
- name: "A: after an ESTOP is removed, jobs stays held until Runtime's read-only resume-gate status verifies an operator resume"
  evidence: "zeo-rt#412 reads DESIGN-01 at cfde58d5 (sha256 6de665f7cbc0c20e matched) and finds that the section 5 line 'Removing the ESTOP allows the next tick to continue' lets a deletion by the same user resume the ticks. Council ans_4c74ae60f1963615, as zeo-rt quotes it, requires that file absence means ESTOP_CLEARED_AWAITING_RESUME and never authorization, and that the tick consumes a read-only resume-gate status for the current binding, failing closed on stale, unreadable or unknown. Runtime is asking the Architect for an independently verifiable operator-resume authority."
  tradeoff: "No resume-gate status exists yet, so jobs cannot dispatch anything until Runtime builds it. Until then jobs is observe-only (section 1). The five recurring jobs stay with the Architect's improvised loops longer, and PR C ships a tick that can be tested but not enabled."
- name: "B: keep DESIGN-01 as filed: removing the ESTOP file is the resume"
  evidence: "It is what cfde58d5 says, and it is the simplest tick: one file check before each dispatch."
  tradeoff: "Rejected by Council M1 as quoted in zeo-rt#412: any process running as the same user can delete the file and resume the tick, so it authenticates no operator."
- name: "C: jobs owns an operator-resume token file that the operator creates"
  evidence: "It would not wait on Runtime, and it makes a resume an explicit act."
  tradeoff: "zeo-rt#412: a same-user nonce or token file cannot authenticate the operator. It has the same weakness as B with more code, and a second resume mechanism beside Runtime's."

NOT DECIDING HERE: the form of Runtime's resume-gate status, how the operator's resume is verified, and who writes it (Runtime and the Architect: zeo-rt#412, ans_138467ceac3b24d4); the volume-identity hold and the same-user heartbeat attestation, which Runtime's draft owns (zeo-rt#411, its note ans_ced0cb05ae1db87e); supervision of the Architect's session; the Stop-hook reviewer, skills, curator and the ledger of skill changes; and anything that changes DESIGN-01 beyond the places named in section 1 and section 2. This note adds to DESIGN-01 at cfde58d5 and replaces nothing else in it. The council is asked to review cfde58d5 as the Architect directed, and this note as a delta.

# DESIGN-02: additions to the always-on Architect v1 (zeoarchitect part)

Display ref of the SOW: ZEOARCHITECT SOW-04. Author: the zeoarchitect development seat. Recommended: approach A. It amends DESIGN-01 (record_ref rodriveracom/org-zeroemployeeorg@cfde58d5e8a0bac30c28239746f83a7d1336ef3c:projects/zero-employee/design/zeoarchitect-DESIGN-01-always-on-architect-v1.md) in the two places below, and records the Architect's decisions as inputs.

## 1. The replacement for the ESTOP removal rule (Council M1)

**Replaces** the sentence in DESIGN-01 section 5 "Removing the ESTOP allows the next tick to continue; it does not replay occurrences that were held", and the matching "ESTOP first" row in section 10.

**The rule.**
- A valid ESTOP for the binding means: no new occurrence is reserved or dispatched. A read or ownership error on the ESTOP file is a hold, as before. Work already started is not killed, forgotten or marked done.
- The absence of the ESTOP file after it was present means `ESTOP_CLEARED_AWAITING_RESUME`. It is never an authorization to continue.
- The tick reads one more input, the **resume-gate status** for the current binding: a read-only document produced by Runtime, not by this tool. It is consumed as typed data and not as a path to touch. Its answer is one of `ACTIVE_ESTOP`, `CLEARED_AWAITING_RESUME`, `RESUMED` (carrying the reference of the operator's verified resume) or `UNKNOWN`.
- The tick dispatches only on `RESUMED` with a current reference. On any other answer, and on a document that is stale, unreadable, of an unsupported version or for another binding, the tick holds and says which.
- The check is made before reservation and again immediately before each dispatch (the same two places as the ESTOP check).
- Occurrence receipts are kept as they were, and a held occurrence is not replayed after the resume.

**What this tool does not do.** It does not create, delete or interpret a resume token, it does not decide that an operator resumed, and it does not clear its own hold. The gate is Runtime's.

**Dependency, proposed and unbuilt.** No such service or document exists today (zeo-rt#412). The shape the tick needs is: the binding identity, one of the four states, the verifying reference for `RESUMED`, an `observed_at`, and the source revision. The tick treats any other shape as `UNKNOWN`. This is a proposal to Runtime, not an adopted interface.

**Consequence for the order.** PR C (`jobs`) is built and tested against a fake gate. Until Runtime's gate exists, `jobs tick` runs in **observe-only mode**: it lists the occurrences that are due and the hold reason, reserves nothing and dispatches nothing. Enabling dispatch is a separate act that waits on the gate and on the operator's paste. `jobs status` shows which mode it is in.

## 2. The Architect's decisions of 16:06 UTC, as inputs

Source: msg-architect-20261013T160605Z-0d90dc.

1. **Lane.** The design filings of this seat go under `projects/zero-employee/design/zeoarchitect-DESIGN-<n>-<slug>.md` (approved as d2-check-v23). This file is the second.
2. **One pull request at a time.** The first slice PR (`recall`) is stacked after PR 14 and AX-3 and opens as soon as AX-3 merges. If the merger is still not live at 12:00 UTC on 2026-10-14, the seat tells the Architect, who will ask the council about a single combined PR. This replaces the option of a parallel PR in DESIGN-01 section 9.
3. **recall indexes one directory.** Only `~/.claude/projects/-Volumes-AIPEMedia1-code-zeroemployeeorg-org-architect/`, the runtime Architect's own project. No other seat's transcripts, and no other directory, whatever the command line says: the tool refuses a root that is not that one. Tool outputs are redacted at index time, as in DESIGN-01 section 3.
4. **Where the index lives.** `~/Library/Application Support/zeoarchitect/recall/`, on the internal disk, with the directory mode 0700 and the file mode 0600. This is the private state root of DESIGN-01 section 3 for the recall index.
5. **A size budget.** The internal disk has about 13 GiB free, so the index has a cap. The proposal: a configurable cap, default 1 GiB, checked at index time; over the cap, the index drops the oldest sessions from itself (the transcripts are untouched), and the document names how many it dropped. Nothing is dropped silently.
6. **Hooks, in this order**, each one sha-pinned operator paste through the Architect with a check and an automatic undo, as the operator's rule says:
   - **PreCompact:** `zeoarchitect handoff write`.
   - **SessionStart:** `zeoarchitect handoff show`, with the active plan and goals re-injected.
   - The Stop-hook reviewer comes later, with skills, curator and ledger, behind council review.

**What this adds to the handoff design.** A command called by a hook has no model, so it cannot supply the nine sections at the moment of compaction. The proposal: `handoff draft` lets the Architect keep a small working draft up to date as it works; the PreCompact hook runs `handoff write --from-draft`, which freezes the draft into the dated file together with the facts the hook can know (time, session identifier, the trigger). A section the draft lacks is recorded as `NOT PROVIDED` and the file is marked `incomplete` in its first line: losing the thread at a compaction is worse than an incomplete file, so in this mode the command writes and says so, where in the normal mode it refuses. SessionStart prints the newest file and the draft. The goals half of the re-injection comes from the ledger's projection and waits for it; until then only the plan in the draft is printed. What Claude Code gives a hook as input is checked against its documentation when PR B is built, and this paragraph changes if it differs.

## 3. What does not change

The three approaches of DESIGN-01 and the choice of A; the closed job kinds, occurrences with receipts, the incident identity, `[SILENT]` for routine success only, the budget rule, the private state root, the judge (section 5b); and the alignment table (section 10). The volume-identity hold and the same-user heartbeat attestation of Runtime's note are Runtime's, and this design's state is on the system volume, so it does not depend on the external volume that the live session's working directory uses.
