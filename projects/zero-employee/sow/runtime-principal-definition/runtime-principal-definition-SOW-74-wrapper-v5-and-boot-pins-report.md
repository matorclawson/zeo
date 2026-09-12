---
sow: runtime-principal-definition
n: 74
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: DESIGN-MEMO
created: '2026-09-11'
updated: '2026-09-11'
done_when: "A clearance decision on wrapper v5 is recorded, citable by path, and the boot-pins report below is accepted as current or corrected. This SOW authorizes no execution, no register(), no promote_principal_authority(), no zeo relay/zeo seat invocation, by this stream."
restaufwand: "Root's isolated-CI run against v5 (the full required matrix: valid positive, second invocation, all six refusal cases, a real successful ACT followed by an injected timeout with passing AFTER proof) is still outstanding. Packet 2 remains open pending the missing values enumerated in s3, each awaiting its named supplier. A concrete boot/handover packet -- covering the four-layer separation and explicitly superseding SOW-18's stale CLI-relay recipe in its own text -- has not yet been drafted by this stream; this filing is the pins report and wrapper repair only, not that packet."
binds: [operator-runtime-restoration]
resolved_by: "n/a -- a pins report plus one wrapper repair; not itself resolving Packet 1 or Packet 2"
supersedes: runtime-principal-definition-SOW-73-ci69-three-failures-fixed.md
requested_by: "Master zeoruntime-master-g5, four dispatches this round. (1) FREEZE then FREEZE LIFTED for an operator-directed PR consolidation (runtime PR109 merged 2bcc12f1..., org PR676 open 4942745f), reported and held per instruction, no commits made during the freeze. (2) A new operator-appointed Principal (principal-zeroemployee-zep8-20260911-codex) and boot authorization, requesting report-only current pins for the v12 transition script, harness v4, the approval packet, the Claude principal definition, and the seating note Rev 2 -- re-derived this round, not quoted from the chain -- plus Packet 1/2 status and confirmation of whether wrapper v4 had been re-run. (3) CI-70's result on wrapper v4: four failures, root-caused precisely -- the before-state provisioning-directory gate called the real receipt_dir(), which itself mkdirs every missing path component (pinned provisioning.py:80-85 calling :694-712), so the precondition created the state it then refused for; and retire_instance() (:166-169) calls the same creator, so its no-op-on-absence claim is false for directory creation specifically, a second bug hiding behind the first. Forbidden explicitly: patching the fixture to hide either effect, deleting the created path to bless a run. Required: a non-mutating preflight observer; refusing existing entries including dangling symlinks, which bare exists() silently misses; retire_instance's own creation effect either narrowly enumerated as reviewed or repaired in owned source and repinned (this stream's call to make, stated explicitly); strict original preimage and honest post-act failure reporting preserved unregressed; and a sharper standard that refusal proofs must show no new filesystem paths, not only unchanged target JSON. Separately affirmed: the operator has authorized Claude boot preparation with a real provider/session identity, no speculative native identity or promotion from a pane name; the handover shape is a single explicit cutoff with a ResumeReceipt so authority never overlaps; Packets 1 and 2 stay separately reviewable per SOW-68 and the wrapper repair must not serialize the boot if Packet 2 can be prepared and reviewed on its own evidence in parallel. (4) A further report-only sharpening: zeoruntime-principal-g1-v2.spec's pins verified current by the Principal with no activation receipt existing beside the two prepared spec files; SOW-18's boot packet is stale, proposes CLI relay calls, and pins a different runtime commit -- it must be explicitly superseded in text by any new packet, never silently produced around; and the four boot layers (preparation, an observed provider process, native registration, deciding handover) must never collapse into one receipt -- a standby launch may establish the identity Packet 2 cites without granting it authority, and a receipt claiming all four because one ran is a fabricated receipt. Continue the wrapper repair and Packet 2 preparation in parallel absent a genuine dependency. Source only, local commits, Master publishes."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 008b432c30351210ec3016f58e9f764366d0e0cb
last_head_work_repo: 91f1090e5bddc78a906ff9d21090fe3158acb9ac
issue_first: true
ledger:
  - claim: mutating-preflight-fixed-and-directory-creation-effect-narrowly-reviewed
    state: SHIPPED
    commit: "ad37cd560b8921dc339f551fa8bb19c75068a9fc"
    check: "Read pinned provisioning.py this round against the already-verified bundle: receipt_dir() (lines 80-85) calls _ensure_plain_contained_dir(root, folder) before returning; _ensure_plain_contained_dir (lines 694-712) walks every path component and calls current.mkdir() on any missing one -- confirming CI-70's citation exactly, independently, against the pinned blob, not merely trusting the report. retire_instance() (lines 166-169) calls the same receipt_dir(), confirming its absent-folder no-op is false for directory creation. retire-test1-wrapper-v5.py (1143 lines, sha256 3ef15fd1fc97dd23544aa206bf25d326e13255af500a4e52fae46efdcf5a0909) adds _observe_receipt_dir(), a pure mirror of receipt_dir()'s path construction and _ensure_plain_contained_dir()'s per-component is_symlink()-then-is_dir() checks that never calls mkdir() -- verified this round to check is_symlink() before any exists()-based check, catching a dangling symlink that bare Path.exists() would silently report as absent. The BEFORE gate in capture_preimage() now calls this pure observer exclusively; grep confirms no remaining code call to the mutating provisioning_mod.receipt_dir() anywhere in the file (the only two hits are docstring prose naming the historical defect). The AFTER check in diff_after() no longer expects the leaf to stay absent -- it now requires the leaf to exist, be a plain directory (never a symlink), and be completely empty via a direct iterdir() count (not only the *.json glob view), refusing on any other post-ACT state. This is the DESIGN CHOICE named explicitly per the instruction to state one or the other: retire_instance()'s directory-creation is treated as a REVIEWED, NARROWLY ENUMERATED intended effect (an empty leaf directory, nothing else), not repaired in owned source -- this stream holds no authority to edit or repin provisioning.py, and the effect is fully bounded (confirmed by direct read of retire_instance()'s body: the created folder is only ever glob'd for *.json immediately after creation, never written to). `python3 -m py_compile` and `ruff check`/`ruff format --check` exit 0 on the finished file. Not executed by this stream in either mode."
    gate: "sed -n on the pinned provisioning.py's exact cited line ranges (read-only, this round), a whole-file grep for remaining mutating calls (0 in code), python3 -m py_compile and ruff check/format --check on the finished wrapper, all run this round"
  - claim: reviewed-boot-spec-pins-re-derived-this-round-not-quoted-from-chain
    state: FINDING
    commit: none
    check: "v12 transition script: work_repo scripts/phased-daemon-transition-v12.py, committed b7ceab00862cc1aefa8fd16942c937840fa49598, re-hashed fresh this round via git cat-file blob -> sha256 18d9dfe6498c54e3ee23d9e2ce1ec23d61452beef47830e6a9a602775f4832b3 (matches every prior handover's recorded value; git log confirms this path was never touched again after that one commit). Harness v4: work_repo scripts/phased-daemon-transition-v12-harness-test-v4.py, committed 45907869d55dddf2028cd0f7274a18115079c475, re-hashed fresh this round -> sha256 72e7f34594fade149cb879987788e00244ed1cc12b44e852902a01d4a6f8dbe0 -- this specific digest was not previously recorded in any prior SOW's ledger (only v12.py's and harness v3's digests were; v4's own digest is newly established this round). Approval packet: CI-45 passed AT THIS EXACT harness-v4 commit (45907869...), root's own 35 harness cases plus 7 unchanged real-entrypoint cases, log 14242 bytes sha256 357cebfe9dcfded91b538ae1e483e24d80eac415264a90232c891232900902b9, request ec27f73f0e305216ba8eafb092240190ad4a59ab6d86710d5cf551a382c880dc -- this content is recorded in an on-disk file, runtime-principal-definition-SOW-63-ci45-passed-require-design-closed-world-guard.md, which is UNCOMMITTED (git status shows it untracked), of unclear provenance to this session, HELD status, superseding the committed SOW-62 -- flagged here as UNKNOWN-AGE/UNCOMMITTED per standing SOW-13-class discipline, its content read and cited for the CI-45 facts only, never treated as an authoritative filed chain entry. Claude principal definition: no file under that exact name exists; the nearest artifact is projects/zero-employee/design/runtime-principal-definition-DESIGN-01-successor-transport-and-ready-to-resume-session.md, committed d07e1c0982827800746d2ed969e925278dde1091, sha256 5bcb65246dfcc42e2c4187bff88e30ae2d2e6b21f2231ee951deadb1b946deea (re-hashed this round). Seating note Rev 2: roles/PRINCIPAL-CLAUDE-CODE-DEFINITION-SEATING-NOTE-2026-09-10-Rev2.md, committed d3ba9010621990d9a24dd5db65c6ea95286102c8 (same commit as Rev 1, both landed together), sha256 54d4a4e17710136bc5562b479ee3be675168d105393d50a7c5e12d17531d40ef (re-hashed this round), header confirmed Status: ACTIVE."
    gate: "git log -1 --format=%H -- <path> and git cat-file blob <commit>:<path> | shasum -a 256, per artifact, all run fresh this round; shasum -a 256 directly on the two roles/ files and the DESIGN-01 file as currently checked out"
  - claim: packet-1-wrapper-pin-is-v5-not-v4-v4-confirmed-executed-by-ci-70-not-unrun
    state: FINDING
    commit: none
    check: "Corrects the question posed: wrapper v4 (sha256 239759fe76ec58b5191dce3adf8b8e135c348119af71fe6b039f7f03f052dacc) WAS re-run -- CI-70's own report, received this round, executed it and found the four failures fixed above. It was not unrun; it was run and found defective in a way this filing repairs. Packet 1's current wrapper pin is therefore v5 (sha256 3ef15fd1fc97dd23544aa206bf25d326e13255af500a4e52fae46efdcf5a0909, commit ad37cd560b8921dc339f551fa8bb19c75068a9fc), NOT v4 -- any packet or receipt drafted from this point forward must cite v5. Packet 1 status: still unexecuted by this or any stream in --mode live; --mode fixture has never completed a full positive run end to end (blocked first by the loader, then by the key-set mismatch, now by the mutating preflight fixed here) -- CI-70's own account states positive, repeated-after-success, and timeout-after-success are NOT yet accepted, only heartbeat/branch/authority/pre-existing-directory refusals execute. Packet 2 (native Principal promotion): unchanged, still HELD, not resubmitted by this filing."
    gate: "n/a -- a direct restatement of CI-70's own reported scope plus this round's fix, no code executed"
  - claim: packet-2-missing-values-named-exactly-with-a-supplier-per-value
    state: FINDING
    commit: none
    check: "Enumerated against register()'s and promote_principal_authority()'s pinned signatures (relay.py, re-confirmed present in the already-extracted bundle): (1) runtime_address/thread_id -- the new Claude Principal's own genuine live transport identity; supplied only by whoever operates the actual live session once booted (the operator or the boot process itself reading it from the real running process), never invented by this stream. (2) instance_id -- a reviewed, assigned seat identifier for the new native Principal row; supplied by Master, a naming-convention decision, not a value this stream picks. (3) write_authority -- the target authority level for the new Principal at registration; supplied by an explicit Principal/operator ruling naming the level (p-second's own workspace-write is a precedent, not an assumed default -- the equivalence itself needs stating, not inheriting silently). (4) native_session_name and its bound_at/history cluster (RULING-442 Amendment 1, schemas/relay.py:64-70) -- bound via the SEPARATE bind_native_session() call, never register() itself; supplied by whoever can independently enumerate the live, running session (a real PID/tmux pane/ListAgents-equivalent observation), matching this round's four-layer instruction: an OBSERVED provider process, not a name inferred from a pane label. (5) supersedes_instance_id -- already known, p-second, not missing. (6) the reviewed authority level Packet 2 was held for is this same write_authority decision (3) plus the explicit ruling that promotion itself (not just registration) should proceed once (1)-(4) exist and are reviewed -- these are two different gates (register() needs 1/2/3/4 to exist and be true; promote_principal_authority() needs a SEPARATE ruling that THIS now-registered row should become the decider), named separately so a reviewer can clear registration without that implying promotion is also cleared."
    gate: "n/a -- an enumeration against register()'s and promote_principal_authority()'s pinned signatures and RULING-442 Amendment 1's own field cluster, this round, no code executed"
  - claim: four-layer-boot-separation-and-sow-18-supersession-requirement-recorded-forward
    state: FINDING
    commit: none
    check: "Recorded for whenever a concrete boot/handover packet is next drafted by this stream: the four layers named this round -- (1) preparation, (2) an observed provider process, (3) native registration, (4) deciding handover -- must never collapse into one receipt; a standby launch may establish the identity Packet 2 cites without that implying registration or handover occurred, and a receipt claiming all four done because one step ran is fabricated. Separately: SOW-18's boot packet (proposing CLI zeo relay calls and pinning runtime 50d28c5) is stale under the standing CLI-relay-precedence containment (SOW-67, still standing per this round's own confirmation that Option B did not merge and relay_root still prefers ZEO_RELAY_ROOT unconditionally) -- any future packet from this stream must say in its own text that it supersedes SOW-18's recipe under current containment, not merely produce different bytes silently. No boot/handover packet is drafted in this filing; this is a forward-binding note so the requirement is not lost between rounds."
    gate: "n/a -- a forward-binding record of an instruction, not itself a built artifact"
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** RULING-REQUESTED

# runtime-principal-definition SOW-74 — wrapper v5 (CI-70's mutating-preflight fix) plus the current boot-pins report (supersedes SOW-73)

## 0. Two threads, one filing

This round carried a FREEZE (complied with, nothing committed during
it, reported and held), a report-only request for current boot pins,
CI-70's four-failure result on wrapper v4, and forward guidance on the
four-layer boot separation and SOW-18's stale recipe. All four are
recorded here together rather than split, since they arrived in one
continuous exchange and share one current state.

## 1. Wrapper v5: the preflight no longer mutates

CI-70's root cause was exact and is confirmed independently against the
pinned source this round: `receipt_dir()` (`provisioning.py:80-85`)
calls `_ensure_plain_contained_dir()` (`:694-712`), which `mkdir()`s
every missing path component before returning. v4's before-state gate
called this function to locate the path it was about to check for
existence — creating the directory it then refused for. `v5` adds
`_observe_receipt_dir()`, a pure mirror of the same path construction
and the same per-component symlink/type safety checks, that never calls
`mkdir()`.

The second failure — `retire_instance()` (`:166-169`) calling the same
creator, so a no-op retirement still leaves behind a freshly created,
empty receipt directory — is real, pinned production behavior. Per the
explicit instruction to choose and state one of two paths: this filing
treats it as a **reviewed, narrowly enumerated intended effect**, not a
defect to repair in owned source. The AFTER check now requires exactly
that effect (leaf exists, plain directory, completely empty via
`iterdir()`, not only the `*.json` glob view) and refuses on anything
else — including the leaf remaining absent, which would now itself be
unexplained.

## 2. Boot pins, re-derived this round

- **v12 transition script**: `scripts/phased-daemon-transition-v12.py`,
  `zero-employee@b7ceab00862cc1aefa8fd16942c937840fa49598`, sha256
  `18d9dfe6498c54e3ee23d9e2ce1ec23d61452beef47830e6a9a602775f4832b3`.
- **Harness v4**: `scripts/phased-daemon-transition-v12-harness-test-v4.py`,
  `zero-employee@45907869d55dddf2028cd0f7274a18115079c475`, sha256
  `72e7f34594fade149cb879987788e00244ed1cc12b44e852902a01d4a6f8dbe0`
  (newly recorded this round — no prior SOW had captured v4's own digest).
- **Approval packet**: CI-45 passed at harness v4's exact commit, log
  sha256 `357cebfe9dcfded91b538ae1e483e24d80eac415264a90232c891232900902b9`,
  request `ec27f73f0e305216ba8eafb092240190ad4a59ab6d86710d5cf551a382c880dc`.
  This content currently lives only in an **uncommitted, untracked**
  on-disk file (`SOW-63`), read for its facts and flagged, not cited as
  chain-authoritative.
- **Claude principal definition**: no file exists under that literal
  name; the nearest is `DESIGN-01-successor-transport-and-ready-to-resume-session.md`,
  `org@d07e1c0982827800746d2ed969e925278dde1091`, sha256
  `5bcb65246dfcc42e2c4187bff88e30ae2d2e6b21f2231ee951deadb1b946deea`.
- **Seating note Rev 2**: `roles/PRINCIPAL-CLAUDE-CODE-DEFINITION-SEATING-NOTE-2026-09-10-Rev2.md`,
  `org@d3ba9010621990d9a24dd5db65c6ea95286102c8`, sha256
  `54d4a4e17710136bc5562b479ee3be675168d105393d50a7c5e12d17531d40ef`,
  Status: ACTIVE.

## 3. Packet 1 / Packet 2 status, corrected

Wrapper v4 **was** re-run — CI-70 executed it and found the four
failures this filing repairs; it was not left unrun. The current wrapper
pin is **v5** (sha256 `3ef15fd1...`, commit `ad37cd56...`). No mode has
completed a positive run through to a passing AFTER check yet in any CI
round to date. Packet 2 stays exactly HELD, not resubmitted.

## 4. What Packet 2 lacks, named exactly, one supplier each

1. `runtime_address`/`thread_id` — the new Principal's genuine live
   transport identity — supplied by whoever operates the actual booted
   session.
2. `instance_id` — a reviewed seat identifier — supplied by Master.
3. `write_authority` — the target authority level — supplied by an
   explicit Principal/operator ruling (not inherited silently from
   `p-second`).
4. `native_session_name` (+ its bound_at/history cluster) — bound via
   `bind_native_session()`, a separate call — supplied by whoever can
   independently **observe** the live process (PID/pane), never inferred
   from a pane name.
5. A separate ruling that promotion, not only registration, should
   proceed — distinct from (3), since a reviewer may clear registration
   without that implying the decider handover is also cleared.

## 5. Forward note: four layers, SOW-18 supersession

Recorded, not yet built: any future boot/handover packet from this
stream keeps preparation, an observed provider process, native
registration, and deciding handover as four **separate**, individually
gated facts, and states in its own text that it supersedes SOW-18's
stale CLI-relay recipe under the standing containment.

## 6. Holds, unchanged

No execution, no `register()`/`retire()`/`promote_principal_authority()`,
no `zeo relay`/`zeo seat` invocation, no registry write, by this stream,
under any disposition of this SOW.
