---
sow: runtime-test-isolation-and-gate-contract
rev: 11
n: 11
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 10
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
requested_by: "This stream, closing its own session. Master ratified the scratchpad deviation and assigned nothing further; the chain is long and the context is large, so the last word is written for the reader who was not here."
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 008b432c
last_head_work_repo: acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0
ledger:
  - claim: scratchpad-deviation-ratified-and-therefore-settled
    state: FINDING
    commit: self
    gate: "record of a ratification; the deviation is no longer an open irregularity"
    check: "SOW-10 section 4 and MANIFEST-v1.md section 7 both read 'DEVIATION, REPORTED NOT SILENT', which without this rev would invite a later actor to 'correct' it by moving ~460 KB of base blobs under review-packets/ and recreating the exact co-actor sweep hazard the deviation avoided. Master ratified it as correct."
  - claim: session-closed-with-the-operative-pointer-named
    state: FINDING
    commit: self
    gate: "closeout record; a resuming seat should need this document and the packet, nothing else"
    check: "The operative artifact is projects/zero-employee/review-packets/runtime-test-isolation-option-b-v1/ at commit c7d98304c15dcf348a0986a161075c6b1cae8bc3, patch sha256 9760fd4a26595001108539169ca64dde8b78856db5b84b23ca35c277a51bdca4, base acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0. Section 2 lists every open item."
open_questions:
  - id: q7-sentinel-control-reach
    status: OPEN
    text: "UNCHANGED AND UNACTIONED. Whether the sentinel control CI-49 and CI-50 rest on should compute its reach from the payload rather than from a tree fixed in advance. It can observe a write inside the sentinel and cannot observe one outside it, so an outside write presents as a clean pass. Not a claim that either receipt is invalid. SOW-06 section 3."
  - id: q9-seat-profile-refuses-by-argument-shape
    status: OPEN
    text: "NOT THIS STREAM'S, and carried so it is not lost with the session. git worktree add is refused by the seat profile, and the same refusal was returned for six pure reads (git remote -v, git config, git show --stat, git merge-base --is-ancestor, git branch --contains, git log --date). The guard keys on argument SHAPE, not effect class, so a refusal carries NO information about whether the act was judged dangerous -- which is the reason not to reformulate around one. Belongs to whoever owns seat profiles. SOW-09 section 3."
---

# Closeout

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** CLOSEOUT

## 1 — The deviation is ratified, so it is settled

SOW-10 §4 and `MANIFEST-v1.md` §7 both read **"DEVIATION, REPORTED NOT SILENT."** Master has
**ratified it as correct**: the ~460 KB of extracted base blobs and the build tree belong in a
scratchpad **outside any repository**, not under `review-packets/`.

**Recorded because the unratified wording is an invitation.** A later actor auditing the packet
would find a self-declared deviation with no resolution and could reasonably "fix" it by moving the
blobs in — **recreating the co-actor sweep hazard the deviation existed to avoid, in a location this
seat is mechanically unable to clean up.** The reasoning, kept because it generalises: **choosing a
location you cannot be trapped in beats choosing the literal one you were given**, and the proof was
unaffected either way because it depends only on blob content whose hashes are in the manifest.

## 2 — State, for a reader who was not here

**The operative artifact:**
`projects/zero-employee/review-packets/runtime-test-isolation-option-b-v1/` at commit
`c7d98304c15dcf348a0986a161075c6b1cae8bc3` — patch
`9760fd4a26595001108539169ca64dde8b78856db5b84b23ca35c277a51bdca4`, 34464 bytes, base
`acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0`, 5 files, +483/−46. **Awaiting the Principal's isolated
gate. It authorizes nothing.**

**Landed and proven:**

| commit | what | proof |
|---|---|---|
| `a9a000b2` | isolation v2 — confiscation at conftest import, no undo handle exists | CI-49 / CI-50 |
| `16d86c93` | pre-push gate contract — no host behaviour run, refusal routes to `zeo publish` | CI-51 (scope-limited), CI-60 |
| `5566f302` | case + alias detection via `(st_dev, st_ino)` and casefolded digests | CI-60 |
| `ab2e55b0` | CI-57 category repair — four behavioural hook cases with controls | **CI-60, receipt `088dd432…`** |

**All four are LOCAL and UNPUSHED.** `acd0a4b5` contains them and is what CI-60 graded.

**Open:** `q7` (sentinel reach, unactioned by choice) · `q9` (seat-profile refusal, not this
stream's) · the isolated verdict on the packet.

**Not authorized by anything in this chain:** no integration gap closed, no live recovery, no native
authority promotion, no push. **Live holds and the push freeze are unchanged.**

## 3 — What this chain paid for, stated once so it survives the session

The findings, each with the failure that bought it:

- **A guard that shares a lifecycle with the thing it guards is not a guard.** The 2026-09-09
  fixture took the function-scoped `monkeypatch` and shared an undo table with its own subject.
- **A repair at the call site leaves the contract defective, and there is always a next caller.**
  The Go bridge hardened itself and left `relay_root()` alone; my fixture and hook then became the
  second and third guards on the same untouched contract.
- **A cure for one silence can manufacture the next.** Three instances, including a ruling I was
  given. The table has an open row and an admission test for filling it.
- **When every path shares an exit code, the exit code is not an instrument.** Both hook paths exit
  non-zero; only *which banner was reached* discriminates.
- **Suppressing stderr does not make a command succeed — it makes a failure indistinguishable from a
  result.** Twice this session a refused command yielded the sha256 of the empty string, which looks
  exactly like a genuine sameness finding.
- **§EXPLICIT-PATHSPEC protects against other FILES, not a co-actor inside a file you did name.**
  Adopted as a doctrine gap: `git status --short` your own path, and treat a first-column mark as a
  stop.
- **A decision you cannot cite is a decision you cannot close.** `q6` sat OPEN in this chain for four
  revs after it had been decided.
- **A correction pushed to an absolute becomes a new defect.** The cwd walk-up survives for a caller
  who named nothing, because that ergonomic was itself a fix for an earlier silent failure.
- **Delivered to be proven, not as proven.** Said twice about two pins, and true both times.

## 4 — Standing state

- **No pytest, `go test`, `go vet` or `make verify` run on this host. No `zeo relay` or `zeo seat`
  invoked. No guard reshaped and no refusal routed around.**
- **No relay artifact created, deleted, repaired, promoted or registered.** The live tree's digests
  are unchanged from SOW-01 §5.6, and `test-1` remains **UNKNOWN and live** — the one contaminated
  row still `active` with `workspace-write`, whose act nobody has explained.
- The co-actor's staged `src/zero_employee/relay.py` and the untracked `zeo` in the shared worktree
  are **untouched**. `relay.py` in the work tree was never modified by this stream.

All decisions and ruling-requests this session are filed in this SOW chain: **yes.**
