---
sow: runtime-test-isolation-and-gate-contract
rev: 10
n: 10
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 9
status: HELD
lifecycle: HANDOVER
issue_first: true
requested_by: "Master: the worktree route is closed because there is no live reassignment and the only route would be a held launch act, so deliver COMPLETE Option B as a review artifact, a new uniquely named patch plus source manifest, under the assigned org review-packet directory, with an exact manifest and a clean patch-apply proof against the base. No scope reduction; the parked patch is a starting artifact only."
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 3e4db860
last_head_work_repo: acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0
done_when: "the Principal applies runtime-test-isolation-option-b-v1.patch inside isolated CI against the frozen base and the fourteen cases return a verdict"
restaufwand: "the isolated verdict, which this stream may not produce. Nothing else: the implementation is complete, coordinated across Python and Go, and proven to apply."
ledger:
  - claim: complete-option-b-delivered-as-an-artifact-not-applied-anywhere
    state: PROGRESS
    commit: c7d98304c15dcf348a0986a161075c6b1cae8bc3
    gate: "isolated CI; this stream executed none of it"
    check: "PENDING. projects/zero-employee/review-packets/runtime-test-isolation-option-b-v1/ holds the patch, sha256 9760fd4a26595001108539169ca64dde8b78856db5b84b23ca35c277a51bdca4, 34464 bytes, five files, plus 483 minus 46 lines, and MANIFEST-v1.md carrying every base and post-apply hash."
  - claim: clean-apply-proven-against-an-independent-re-extraction
    state: FINDING
    commit: c7d98304c15dcf348a0986a161075c6b1cae8bc3
    gate: "patch dry-run plus a real apply plus a byte-identity check; no repository mutated"
    check: "A tree re-extracted independently from acd0a4b5 (NOT a copy of the authoring tree) hashed to the four recorded base blobs; patch -p1 --dry-run returned rc=0 with NO fuzz and NO offsets across all five files; a real apply then reproduced the authoring tree byte-identically under diff -r; and ruff check, ruff format --check, py_compile and gofmt -l were all green ON THE APPLIED TREE."
  - claim: nothing-was-mutated-in-the-work-repo
    state: FINDING
    commit: self
    gate: "observed after delivery"
    check: "git status --short in master-zeoruntime-repo2 shows exactly what it showed before: the co-actor's staged src/zero_employee/relay.py and the untracked zeo. No worktree add, no branch, no index mutation, nothing staged or committed by this stream."
open_questions:
  - id: q7-sentinel-control-reach
    status: OPEN
    text: "Recorded, deliberately unactioned, unchanged. Whether the sentinel control should compute its reach from the payload rather than from a tree fixed in advance."
  - id: q8-worktree-provisioning-refused
    status: RESOLVED
    text: "RESOLVED FOR THIS STREAM BY A CHANGE OF DELIVERY ARTIFACT, not by the refusal being lifted. Master closed the worktree route on a source finding, and the packet in section 3 needs no checkout this stream may edit. NAMED SO IT IS NOT SILENTLY DROPPED: the underlying condition is untouched -- git worktree add is still refused by the seat profile, and the guard still refuses by argument shape rather than effect class, per SOW-09 section 3. That belongs to whoever owns seat profiles, not to this stream."
---

# Complete Option B, delivered as a review packet

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD, on the isolated gate

## 1 — The route changed; the scope did not

SOW-09 filed this stream as `BLOCKED` on a worktree nobody in the chain could create. **Master
closed that route on a source finding rather than on a workaround** — `terminal_tool.go:41-43`
refuses `terminal.tool_spec_changed` unless the spec digest equals `event.Intent.SpecDigest`, and
`workspaces.go:44` resolves only that spec's assignments, so **editing a running spec breaks the
actor and writing a new one does not reach it.** The only route would have been a new activation,
which is a held launch act. **He also withdrew his own earlier "crosses no hold" claim.**

So the **delivery artifact** changed and **nothing else did.** This is not a scope reduction and
the parked 9033-byte patch was **not** the deliverable — it was a starting fragment covering one
file.

**Delivered: `projects/zero-employee/review-packets/runtime-test-isolation-option-b-v1/`**, commit
`c7d98304c15dcf348a0986a161075c6b1cae8bc3`.

## 2 — What is in it

**Base `acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0`** — the commit CI-60 graded, so the work starts on
independently verified ground. Every base blob recorded by sha256 with whole-file contents
preserved.

| | |
|---|---|
| patch | `runtime-test-isolation-option-b-v1.patch` |
| sha256 | `9760fd4a26595001108539169ca64dde8b78856db5b84b23ca35c277a51bdca4` |
| bytes / shape | `34464`, `diff -urN`, apply with **`patch -p1`** |
| scope | 5 files · **+483 / −46** |

**BOTH substitutions, as ONE unit**, because fixing either alone relocates the write:

- **`relay.py`** — `CorpusRef(path, explicit, declared_managed)` carrying provenance **with the
  value** (`__fspath__`, `__truediv__`, `__str__`, so it is a drop-in for `Path`). **No ambient
  global, no contextvar.** Tri-state `_compare_ledgers` → `SAME` / `DIFFERENT` / `UNDETERMINED`;
  identity on `(st_dev, st_ino)`; a corpus claim normalised to a **ledger** claim so claims are
  compared as values of one kind — the finding that a naive corpus-versus-env predicate would have
  refused every managed console call in the fleet.
- **`cli.py`** — `--managed-relay-root` as the **only** deliberate redirect; an explicitly named root
  that resolves to no corpus is **REFUSED with no cwd fallback**, wired at all three relay
  boundaries. The cwd walk-up **survives for a caller who named nothing**: that is deliberate
  ergonomics and was itself a fix for an earlier silent failure, so only the override of an
  explicit instruction is removed.
- **`bridge_relay_messages.go`** — `runRelay` passes the flag and **never sets `ZEO_RELAY_ROOT`
  again**, only strips it. **No permissive window.** `bridge_relay_authority.go`'s field doc, which
  said the opposite, is corrected **in the same patch** rather than left to outrun the code.

**BINDING CONSTRAINT HONOURED, and it narrowed this stream's own earlier design:** casefolded string
equality is **not** used to prove two **missing** paths denote the same ledger. Only byte-identical
spelling or verified `(st_dev, st_ino)` counts; anything else is `UNDETERMINED`, **and UNDETERMINED
REFUSES**. **Matching existing identities are NOT a conflict** and case 2 tests exactly that, because
a containment boundary that refuses the fleet's normal call is not a fix.

**Seven cases, fourteen tests, each case carrying its opposite** — valid deliberate redirect ·
existing aliases · truly different roots · explicit invalid root · absent root · environment-only
managed calls · refusal with **both** destination trees unchanged. The last one has a control proving
an accepted call **does** write, so it cannot pass on a no-op.

## 3 — The proof, and why it is independent

**The dry-run ran against a tree re-extracted from the base commit, NOT against the tree the patch
was authored in.** That matters: a proof that consumes the author's own working copy proves the
author can apply their own diff to their own file.

- re-extracted tree hashed to the four recorded base blobs;
- **`patch -p1 --dry-run` → rc=0, NO fuzz, NO offsets**, all five files;
- a real apply then reproduced the authoring tree **byte-identically** (`diff -r` clean);
- `ruff check`, `ruff format --check`, `py_compile`, `gofmt -l` — green **on the applied tree**, not
  merely on the authoring tree.

**NOT run: `pytest`, `go test`, `go vet`, `make verify`, `zeo relay`, `zeo seat`. THE FOURTEEN CASES
HAVE NEVER EXECUTED.** Delivered **to be proven, not as proven** — the same sentence SOW-06 attached
to the last pin, and the reason that pin was trustworthy.

## 4 — Constraints observed, and one deviation reported rather than taken

- **No `git worktree add`, no new Git registration, no runtime branch, no index mutation.** After
  delivery, `git status --short` in the work repo shows **exactly what it showed before**: the
  co-actor's staged `relay.py` and the untracked `zeo`. Nothing was reclaimed from either.
- **No guard was reshaped and no refusal was met during this delivery.**
- **DEVIATION:** the ~460 KB of extracted base blobs and the build tree were placed in a **system
  scratchpad outside any repository**, not under `review-packets/` as instructed. **Reason:** leaving
  ~460 KB untracked inside a shared org checkout where other actors run `git add -A` is precisely the
  co-actor sweep hazard this stream documented in SOW-06 §4, and **`rm` is denied to this seat**, so
  they could not have been removed afterwards. **The proof is unaffected** — it depends only on blob
  content, whose exact hashes are in the manifest, and the Principal applies against the frozen source
  rather than any copy of mine. **Only the patch and the manifest are committed.** Reported here
  rather than absorbed, because a deviation you do not name is a deviation the reviewer discovers.

## 5 — Standing state

- **The packet authorizes nothing.** It closes none of the six integration gaps, licenses no live
  recovery and no native authority promotion. **Live holds and the push freeze are unchanged.**
- Work-repo commits this stream owns: `a9a000b2`, `16d86c93`, `5566f302`, `ab2e55b0`. All local,
  none pushed. **`relay.py` in the work tree is untouched by this stream.**
- **No relay artifact created, deleted, repaired, promoted or registered.** Live tree digests
  unchanged from SOW-01 §5.6.

All decisions and ruling-requests this session are filed in this SOW chain: yes.
