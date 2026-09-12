---
sow: runtime-principal-definition
n: 75
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: ESCALATION
created: '2026-09-11'
updated: '2026-09-11'
done_when: "Wrapper v6 receives a clearance decision, citable by path. Separately, Master either corrects the principal.json citation to its real path (and this stream re-verifies before building on it) or confirms the fact is not load-bearing for the standby launch, so the standby wrapper can be finalized without an unverified precondition."
restaufwand: "Root's isolated-CI run against v6 (exercising the whole-subtree proof against CI-72's own planted-sibling-file scenario) is still outstanding. The standby-registration wrapper for zeoruntime-principal-g1 is DESIGNED but not finalized -- it cannot cite an unverified principal.json digest as a precondition; it needs either the correct path or confirmation the check is not required. Everything else this round's commission asked for (register()'s pinned signature, exact corpus/environment construction, write_authority: none, no promotion, no stale SOW-18 CLI-relay calls) is ready to encode the moment this one fact is settled."
binds: [operator-runtime-restoration]
resolved_by: "n/a -- a wrapper fix plus an escalation; not itself resolving Packet 2 or the standby launch"
supersedes: runtime-principal-definition-SOW-74-wrapper-v5-and-boot-pins-report.md
requested_by: "Master zeoruntime-master-g5, relaying: the zeo-principal.md citation confirmed at 18685 bytes sha256 3a321c5a... (independently re-verified this round, exact match); zeoruntime-principal-g1's worktree and a cited principal.json confirmed by the Principal's own read, with an explicit instruction that if this stream's own read finds a mismatch, report it rather than proceeding past it; authority policy supplied (standby write_authority: none, eventual deciding authority ruling-only not p-second's inherited workspace-write, promotion not executed by standby); a commission, effective now, to deliver the executable standby launch sequence and fresh boot instructions with explicit current source/spec/interpreter references, no stale SOW-18 CLI-relay calls, a finite route rather than another missing-values report, and any daemon/install/custody effect beyond the authorized Claude boot enumerated in the same packet rather than discovered mid-execution. Separately and explicitly told to proceed in parallel, not blocking the above: CI-71/72's result on wrapper v5 -- the original failures closed, but the Principal caught its own CI-71 sibling probe returning a false green (a second in-process wrapper invocation refused pinned-module reuse before the injected operation ran, found in the probe's own complete log, not counted as proof), rebuilt as CI-72 in a fresh process with an explicit injection_reached assertion, and CI-72 found a real gap: a real successful retire, then corpus/.zeo/provisioning/unreviewed.txt created before the after-check, injection confirmed reached, and the wrapper still returned COMPLETED because diff_after checked only the target leaf, not sibling paths. Fix specified: snapshot the actual provisioning subtree before and after -- directories, file contents, symlinks -- allow only the specifically missing ancestor directories and the target leaf to appear, preserve every prior entry, report any unexpected change without erasing it; correct SOW-74's own claim that the reviewed effect is one leaf directory -- it is up to four when every ancestor was absent. Source only, local commits, git status --short first. Master publishes."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 901aacff717d912fec9b70019138358035e3277a
last_head_work_repo: 91f1090e5bddc78a906ff9d21090fe3158acb9ac
issue_first: true
ledger:
  - claim: whole-provisioning-subtree-after-proof-shipped-replacing-single-leaf-check
    state: SHIPPED
    commit: "5788806735b846aeb50b616e788b6e5cbe2eeef1"
    check: "retire-test1-wrapper-v6.py (1256 lines, sha256 77985bd70a3ff62ccf94cf0809d63109990f9edcda6eb4de5941068c657b7a06) adds enumerate_zeo_subtree(), snapshotting every directory/file-digest/symlink-target under <corpus>/.zeo, captured in the Preimage as zeo_subtree_before and re-captured in diff_after() as zeo_subtree_after. The comparison partitions all paths into appeared/disappeared/changed against the four-member allowlist from _allowed_new_zeo_dirs() (.zeo, .zeo/provisioning, .zeo/provisioning/receipts, .zeo/provisioning/receipts/test-1, each required to be type dir) -- confirmed this round by direct source read that ANY disappearance, ANY type/content change, or ANY appearance outside that exact set raises WrapperRefusal with all three lists attached in the message, and that the check performs no deletion or mutation of its own, matching 'preserve every prior entry, report without erasing.' The old single-leaf is_symlink/is_dir/iterdir-emptiness check is removed as subsumed (a stray file anywhere under .zeo, not only directly inside the leaf, now surfaces as an unexplained appeared/changed entry in the whole-subtree diff). SOW-74's prior 'one leaf directory' claim is corrected in-file (module docstring section 11) and in this ledger: the reviewed effect is up to four directories, named explicitly, not one. python3 -m py_compile and ruff check/format --check exit 0. Not executed by this stream in either mode."
    gate: "direct source read of enumerate_zeo_subtree(), _allowed_new_zeo_dirs(), and diff_after()'s rewritten comparison, plus python3 -m py_compile and ruff check/format --check, all run this round, no code executed"
  - claim: zeo-principal-md-citation-independently-reverified-exact-match
    state: FINDING
    commit: none
    check: "wc -c and shasum -a 256 run fresh this round on /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/principal-zeoruntime-g1-org/.claude/agents/zeo-principal.md: 18685 bytes, sha256 3a321c5a39fbe1cbc96ede939feb2b1b07550beacd77173389f08b21fed5e485 -- exact match to the Principal's own citation. DESIGN-01 is retired from this stream's boot-spec citations going forward per this correction; the definition the console's --agent zeo-principal actually references is this file."
    gate: "wc -c and shasum -a 256, run this round, read-only"
  - claim: principal-json-citation-not-found-anywhere-on-host-reported-not-proceeded-past
    state: FINDING
    commit: none
    check: "Ran an UNBOUNDED find (no maxdepth) across the entire /Users/rodbot/.local/share/zeo/runtime-operating-20260909 tree, stderr captured, exit 0, for the literal filename principal.json: zero matches, anywhere on the host. Separately enumerated every *.json file under the zeoruntime-principal-g1 worktree itself (workspaces/principal-zeoruntime-g1-org) by name: config.json, settings.json, several intake/tools files -- no file named principal.json among them. The corpus root (projects/zeoruntime/) contains master.json and sparring.json as siblings of master-allocations/ and sparring-allocations/, but no principal.json and no principal-allocations/ directory. The worktree ITSELF is confirmed to exist (ls -la, this round, non-empty, .agents/.claude/intake/tools present) -- only the specific principal.json file and its cited sha256 c183c2ebd6813d5a1cb5fd32741260f662ffe2dad7f7340336db2df6dcd941b0 could not be independently located or verified. Per the explicit instruction accompanying the original citation -- report the exact discrepancy rather than proceeding past it -- this stream is NOT building the standby-registration wrapper's precondition checks on this specific fact until Master either supplies the correct path or confirms it is not required for standby registration. Nothing else in the commission is blocked by this -- register()'s signature, the corpus/environment construction, and the write_authority: none / no-promotion design are all independent of this one fact and are stated in s2 below, ready to encode."
    gate: "find (unbounded, stderr visible, exit 0) across the whole host tree, plus a targeted find inside the g1 worktree by extension, plus ls -la on the worktree root, all run this round, read-only"
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** RULING-REQUESTED

# runtime-principal-definition SOW-75 — wrapper v6 (CI-72's whole-subtree fix) plus a stop-and-report on principal.json (supersedes SOW-74)

## 0. Two items, in the order they resolve

Wrapper v6 is finished and committed — no dependency on anything open.
The standby launch commission is **designed but not finalized**, because
one of its two cited preconditions (`principal.json`, sha256
`c183c2eb...`) could not be independently located anywhere on this host,
and the explicit instruction attached to that citation was to report a
mismatch rather than proceed past it. This is that report.

## 1. Wrapper v6

CI-72 rebuilt its own probe after catching CI-71's sibling probe
returning a false green in its own complete log — a discipline worth
naming precisely because it is the same one this stream has been held to
all session, demonstrated back by the verifier catching itself first.
CI-72's real finding: `diff_after()` in v5 proved exactly one path
(`.zeo/provisioning/receipts/test-1`) and returned `COMPLETED` once that
one path matched, while a sibling file planted during the same real
retirement went unseen. `enumerate_zeo_subtree()` now snapshots the whole
`<corpus>/.zeo` tree, before and after; only the four ancestor
directories `receipt_dir()`'s own `mkdir()` walk can create are allowed
to newly appear, each as a plain directory; anything else appearing,
disappearing, or changing refuses with the full diff attached, never
erased. SOW-74's "one leaf directory" claim is corrected: up to four.

## 2. The standby launch: what is ready, and the one fact that is not

Independently re-verified this round and **confirmed exact**:
`.claude/agents/zeo-principal.md` at 18685 bytes, sha256 `3a321c5a...`
— this is now this stream's cited definition, replacing `DESIGN-01`.
`zeoruntime-principal-g1`'s worktree (`workspaces/principal-zeoruntime-g1-org`)
**exists**, confirmed by direct listing.

**Not confirmed**: a file named `principal.json` with sha256
`c183c2eb...`. An unbounded, stderr-visible `find` across the entire
host tree returns zero matches for that filename anywhere. The g1
worktree's own `.json` files were enumerated by name and none is
`principal.json`. The corpus root has `master.json` and `sparring.json`
as siblings of `master-allocations/`/`sparring-allocations/`, but no
`principal.json` and no `principal-allocations/`.

**This is a stop, not a substitution.** No path was guessed, no digest
was assumed, and the standby-registration wrapper's design (below) is
withheld from finalization on this one point specifically, per the
instruction that accompanied the original citation.

`register()`'s pinned signature (re-confirmed against the already-
extracted bundle this round) — `register(corpus, *, seat, instance_id,
runtime, thread_id=None, ..., write_authority=None, ...)` — and the rest
of the standby design are otherwise ready: `instance_id="zeoruntime-principal-g1"`,
`seat="principal"`, `write_authority="none"`, `runtime=` the real
provider name, `thread_id=` supplied only at actual launch time by
whoever operates the live session (never invented here) — no
`promote_principal_authority()` call anywhere in this design, matching
"standby establishes identity, nothing more." The wrapper will reuse the
same pinned-bundle, environ-copy-plus-override, non-mutating-preflight,
whole-subtree-proof machinery already proven across `retire-test1-wrapper-v1`
through `v6`, never a `zeo relay`/`zeo seat` CLI call, explicitly
superseding SOW-18's stale recipe in its own text once filed. It is held
back from this filing only pending the one fact above.

## 3. Holds, unchanged

No execution, no `register()`/`retire()`/`promote_principal_authority()`,
no `zeo relay`/`zeo seat` invocation, no registry write, by this stream,
under any disposition of this SOW. Packet 2 stays held.
