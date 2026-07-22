---
sow: sfx-vault
rev: 5
n: 5
schema_rev: 14
project: ducktyper
created: 2026-07-21
updated: 2026-07-21
supersedes: 4
status: HELD
lifecycle: HANDOVER
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sfx-vault-2
branch: feat/sfx-vault-2
last_host: ENG-UK-0006
last_head_sow_repo: e6dfcee
last_head_work_repo: 5cfe8ea4
issue_first: true
cites: [RULING-019, SFX-VAULT-SOW-04]
ledger:
  - claim: all-owed-acts-filed-nothing-in-flight-clean-checkpoint
    state: FINDING
    commit: e6dfcee
    check: "git log --oneline origin/main for org confirms SOW-04 (302bb52, sha adc3acf9) and the learnings entry (e6dfcee, sha cafc29af) both landed and re-hash byte-identical from origin's tree. No uncommitted work in the worktree; no half-written artifact; the RULING-019 receipt is closed. This is a chosen HELD on a fresh session, not a BLOCKED wait."
  - claim: provisioning-state-durable-and-re-verifiable-by-a-cold-boot
    state: FINDING
    commit: 5cfe8ea4
    check: "Worktree feat/sfx-vault-2 @ 5cfe8ea4 (org topology): npm ci clean, fonts 3/3 resolve, producers on disk, make verify-full green, make doctor Git:feat/sfx-vault-2@5cfe8ea4. A resuming Claude re-confirms with: git -C <work_worktree> rev-parse HEAD (expect base contains 5cfe8ea4) then make doctor  -  it need NOT re-run the full ritual, the gate output is captured in SOW-04."
  - claim: increment-one-is-cleared-and-fully-specified-no-open-question-remains
    state: FINDING
    commit: e6dfcee
    check: "RULING-019 sec 1-sec 5 (org/ducktyper/ruling/, read to EOF) rules every fork; SOW-04 sec C carries the clause-by-clause ingest plan. Nothing is RULING-REQUESTED. The next act is BUILD, not escalate."
---

# SOW-05  -  SFX-VAULT - HANDOVER  -  clean checkpoint before increment one

> **Created:** 2026-07-21 - **Last-updated:** 2026-07-21 - **Status:** `HELD` (chosen wait on a
> fresh session  -  NOT blocked)
> Supersedes SOW-04 as the chain head so a resuming stream lands HERE, not on a `PROGRESS`
> record that reads as work-in-stride. Everything owed is filed; nothing is half-done. This SOW
> exists to hand a cold-booting Claude a complete, verified resume state and get out of the way.

## A. Why HELD, not BLOCKED, and not PROGRESS
The RULING-019 receipt is closed (SOW-04, `302bb52`). Both this session's artifacts landed and
re-hash byte-identical from origin. Increment one is *cleared and fully specified*  -  no open
question, no escalation pending. The only reason work stopped is that a ~1195-file ingest is a
new phase that deserves a fresh session's full context budget rather than the tail of a long one
that already survived a topology migration and a mid-session tool outage (CLAUDE.md sec 9: working
degraded is how truncation and silent-partial-completion failures happen). This is the healthy
kind of wait.

## B. The complete resume state (verify these, don't trust them)
- **Worktree:** `feat/sfx-vault-2` @ `5cfe8ea4`, org topology, gate green, provisioning done.
  Re-confirm: `git -C <work_worktree> rev-parse HEAD` and `make doctor` (expect
  `Git: feat/sfx-vault-2@5cfe8ea4`). No need to re-run the full sec 10 ritual  -  its output is in
  SOW-04's ledger.
- **The chain, all on org `main`, all re-hashed from origin:** SOW-01 `dcb4b00`, SOW-02
  `06a0edf`, SOW-03 `cf8f575`, SOW-04 `302bb52` (sha `adc3acf9`), learnings `e6dfcee`
  (sha `cafc29af`).
- **The ruling:** `org/ducktyper/ruling/RULING-019-cross-library-sfx-id-contract.md`  -  read to
  EOF, it governs the whole ingest.
- **Recon artifacts** (read-only, fingerprint-gated, re-runnable, in `/tmp` last session  - 
  regenerate if the session reset): kenney-v1 `d4e348a9`, kenney-v2 `3914d627`, sonniss-v1
  `75e1189d` (locale-poisoned, kept for the diff), xlib-v1 `e563ab02`, probe-filelist-v1
  `3b46a1cb`.

## C. The next act is BUILD  -  the plan is SOW-04 sec C, not repeated here
Increment one is specified clause-by-clause in **SOW-04 sec C**, each step citing its RULING-019
clause. In one line: create `SA_MEDIA_ROOT/sfx/{library,manifest.json,credits}`; ingest 6 Kenney
sfx packs + 2 voiceover packs (jingles excluded -> music); mechanical `<pack>/<basename-slug>`
ids from **raw filename bytes** (019 sec 4); one `manifest.json`, all entries `curated: false`;
licenses from each pack's own `License.txt`; the 4 grandfathered ids mapped first as the drift
anchor. Then SOW-06 records it with a real ledger (this is a vault write, outside git  -  the SOW
carries the claims + checks).

## D. Standing gates for this stream (from the diary, `e6dfcee`)
- `LC_ALL=C` on every analysis script (byte-wise; cannot silently skip an invalid sequence).
- Every count carries a cross-check that can disagree with it (the `818 = 182+609+27` discipline).
- **HAZARD:** `feat/sfx-vault-2` tracks `origin/main`  -  always `git push -u origin feat/sfx-vault-2`,
  never bare. Deliver file bodies as fingerprinted downloads, never a heredoc paste (this session
  paid three parse-errors proving it).

## E. First three acts for whoever boots next
1. CLAUDE.md sec 1 Boot Block 1, verbatim, from wherever the terminal sits  -  do not assume the
   worktree is where you left it.
2. Read RULING-019 to EOF (it governs) and SOW-04 sec C (the plan). Re-confirm the worktree base
   with `make doctor`. Do NOT re-provision  -  it's done and durable.
3. Write the increment-one ingest as ONE downloadable, fingerprint-gated script (real logic:
   raw-byte reads, slugify, manifest assembly  -  not a paste). Run it, verify the vault against
   RULING-019 sec 1 on the ground, then file SOW-06 with the ledger.

The machine minds the machine. The library is real only when an author names a sound and the
render proves it played  -  increment one is the first byte of that; it is not the DoD.
