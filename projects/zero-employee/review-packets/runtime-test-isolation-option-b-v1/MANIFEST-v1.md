# Option B review packet v1 — `relay_root()` precedence

**Created:** 2026-09-11 · **Stream:** `runtime-test-isolation-and-gate-contract` · **Status:** `FOR ISOLATED CI ONLY`

**NOT APPLIED ANYWHERE. NOT EXECUTED. NOT COMMITTED TO ANY WORK REPO.** This packet is an
artifact input. The Principal applies it only inside isolated CI against the frozen source and
gates it independently. Master retains implementation and later integration ownership.

Authority: Principal DECISION `msg_5854fa27-7ec7-41db-ba1f-fc8c52c41cdc` (PR676 comment
`5627408897`, durable in `operator-runtime-restoration` SOW-98 at `cc38fe5a`). **The managed relay
ledger IS a containment boundary.**

---

## 1 — BASE

### `acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0`  (repo `zero-employee`)

Chosen because it is the commit **CI-60 graded** (receipt request
`088dd4326771bbc223d516f4f4271020c67b30fb7d173e97b0250da47d4d2cf5`), so this work starts on
independently verified ground.

**Exact base blobs, sha256, whole-file contents preserved:**

| path | sha256 at base |
|---|---|
| `src/zero_employee/relay.py` | `6bea5c00e58ae502ef9251393fabd32d61b1cea772c3883c8d6935a97c1c4c66` |
| `src/zero_employee/cli.py` | `edde588c666a26ee7b906de5fcefdcf995661174e66aef9d7db8c2ee052be08f` |
| `cmd/zeo/bridge_relay_messages.go` | `c4ee4ef7896876c0e2f72b0901c8c0e92661da747657b77090531aecf0f223cb` |
| `cmd/zeo/bridge_relay_authority.go` | `226b420b19066ab6dc1b709dfa0d26184fbc0cccfbf14504e2c7963f08b34715` |
| `tests/test_relay_root_precedence.py` | *(new file — no base)* |

## 2 — THE ARTIFACT

| | |
|---|---|
| patch | `runtime-test-isolation-option-b-v1.patch` |
| sha256 | `9760fd4a26595001108539169ca64dde8b78856db5b84b23ca35c277a51bdca4` |
| bytes | `34464` |
| shape | `diff -urN`, apply with **`patch -p1`** from the repository root |
| scope | 5 files · **+483 / −46** lines |

**Resulting sha256 after a clean apply** — an independent check that a reviewer reconstructed the
same tree:

| path | sha256 after apply |
|---|---|
| `src/zero_employee/relay.py` | `716f77a6e160db59c4426cff10e60b63393274db1dadab283974fb4428bb371b` |
| `src/zero_employee/cli.py` | `3f6f87a2695262148619e56350ef3085c015d326829a8b76c64bb16dd086adb5` |
| `cmd/zeo/bridge_relay_messages.go` | `c779a0dcf92e13cd53fac0af7522003fc53cfa1ea2d3e31d5e3105b6f2619fad` |
| `cmd/zeo/bridge_relay_authority.go` | `42f662541603631a1942e9f4cf8963e291024b50e416b64f6a4544a6004e791e` |
| `tests/test_relay_root_precedence.py` | `1d7faceefa8c26c7b5ace865b3a6b23d8142f9b62a411827c339586fb507ce6b` |

## 3 — CLEAN APPLY PROOF

Run against a tree **re-extracted independently from the base commit**, not against the tree the
patch was authored in — so the proof does not depend on the author's own working copy.

```
=== independently re-extracted proof tree ===
226b420b19066ab6dc1b709dfa0d26184fbc0cccfbf14504e2c7963f08b34715  cmd/zeo/bridge_relay_authority.go
c4ee4ef7896876c0e2f72b0901c8c0e92661da747657b77090531aecf0f223cb  cmd/zeo/bridge_relay_messages.go
edde588c666a26ee7b906de5fcefdcf995661174e66aef9d7db8c2ee052be08f  src/zero_employee/cli.py
6bea5c00e58ae502ef9251393fabd32d61b1cea772c3883c8d6935a97c1c4c66  src/zero_employee/relay.py

=== DRY RUN ===
patching file 'cmd/zeo/bridge_relay_authority.go'
patching file 'cmd/zeo/bridge_relay_messages.go'
patching file 'src/zero_employee/cli.py'
patching file 'src/zero_employee/relay.py'
patching file 'tests/test_relay_root_precedence.py'
DRY-RUN rc=0
```

**rc=0. NO FUZZ. NO OFFSETS.** A real apply then reproduced the authored tree **byte-identically**
(`diff -r` clean).

## 4 — WHAT IS IMPLEMENTED

**Both substitutions, as ONE unit** — fixing either alone relocates the write rather than
preventing it.

**Python, `relay.py`:** `CorpusRef(path, explicit, declared_managed)` carrying provenance **with the
value** — `__fspath__`, `__truediv__` and `__str__` so it is a drop-in wherever a `Path` is accepted.
**No ambient global, no contextvar** — ambient state would recreate the deliberate-versus-ambient
ambiguity one layer up. A **tri-state** `_compare_ledgers` returning `SAME` / `DIFFERENT` /
`UNDETERMINED`; `_ledger_identity` on `(st_dev, st_ino)`; `_corpus_ledger` normalising a corpus claim
to a **ledger** claim so claims are compared as values of one kind.

**The rule:**

| declared | inherited | explicit corpus | outcome |
|---|---|---|---|
| yes | yes | – | **REFUSE** unless provably the same |
| yes | no | – | the declared ledger |
| no | yes | yes | **REFUSE** unless provably the same |
| no | yes | no | the inherited ledger — **UNCHANGED** |
| no | no | – | the corpus-derived ledger — **UNCHANGED** |

**Python, `cli.py`:** `--managed-relay-root` as the **only** deliberate redirect; `_relay_corpus_ref`
refusing an explicitly named root that resolves to no corpus, **with no cwd fallback**, wired at all
three relay boundaries (`_cmd_relay`, `_cmd_workspace`, `_cmd_test_runtime`). The cwd walk-up is
**retained** for a caller who named nothing — that is deliberate ergonomics and was itself a fix for
an earlier silent failure; only the override of an explicit instruction is removed.

**Go, `bridge_relay_messages.go`:** `runRelay` passes `--managed-relay-root` as an explicit flag and
**NEVER sets `ZEO_RELAY_ROOT` again**; it only strips it. **No permissive window** — there is no
interval in which the old env transport still works. `bridge_relay_authority.go`'s field doc, which
stated the opposite, is corrected in the same patch.

**BINDING CONSTRAINT HONOURED:** unconditional casefolded string equality is **not** used to prove
two **missing** paths denote the same ledger. `_compare_ledgers` accepts only byte-identical spelling
or verified `(st_dev, st_ino)`; anything else is `UNDETERMINED`, **and UNDETERMINED refuses**.
**Matching existing identities are NOT a conflict** and are tested as such.

## 5 — THE SEVEN CASES, EACH WITH ITS OPPOSITE

`tests/test_relay_root_precedence.py`, 14 tests:

| # | case | control |
|---|---|---|
| 1 | valid deliberate redirect honoured | without the declaration, the corpus governs |
| 2 | existing alias of the same ledger — **not** a conflict | the two spellings really differ, so identity did the work |
| 3 | truly different roots refuse; a declaration may **not** escape a different inherited ledger | a declaration **matching** the inherited ledger passes |
| 4 | explicit non-corpus root **refused**, never replaced by cwd | a valid explicit root resolves and is marked explicit; naming nothing still discovers from cwd |
| 5 | absent root unavailable; missing ledger ⇒ `UNDETERMINED` ⇒ refuse; **casefold must not prove two missing paths are the same** | identical spelling is still the same ledger |
| 6 | environment-only managed call **unchanged** | a bare `Path` keeps its old meaning — the property that makes this migration **fail safe** |
| 7 | refusal writes to **neither** destination tree | an accepted call **does** write, so case 7 is not passing on a no-op |

## 6 — WHAT WAS RUN, AND WHAT WAS NOT

**Run on this host (static only):** `ruff check`, `ruff format --check`, `python3 -m py_compile`,
`gofmt -l` — all green **on the applied tree**, not merely on the authoring tree.

**NOT run:** `pytest`, `go test`, `go vet`, `make verify`, `zeo relay`, `zeo seat`. **The fourteen
cases have never executed.** Their verdict is the isolated gate's. This is delivered **to be proven,
not as proven.**

## 7 — CONSTRAINTS OBSERVED, AND ONE REPORTED DEVIATION

- **No `git worktree add`.** No new Git registration, no runtime branch, **no index mutation** in the
  work repo. Nothing in `zero-employee` was modified, staged or committed.
- The co-actor's **staged `relay.py`** and the untracked `zeo` in the shared worktree are
  **untouched**. Nothing was reclaimed from them.
- **DEVIATION, REPORTED NOT SILENT:** the ~460 KB of extracted base blobs and the build tree were
  placed in a **system scratchpad outside any repository**, not under `review-packets/`. Reason:
  leaving ~460 KB untracked inside a shared org checkout where other actors run `git add -A` is the
  co-actor sweep hazard this stream documented in SOW-06 §4, and `rm` is denied to this seat, so they
  could not have been removed afterwards. **The proof is unaffected** — it depends only on blob
  content, whose exact hashes are in §1, and the Principal applies against the frozen source rather
  than against any copy of mine. Only the patch and this manifest are committed.
- **No guard was reshaped or worked around.** No refusal was met during this delivery.
- **Live holds, the push freeze and the six integration gaps are untouched.** This packet authorizes
  no live recovery and no native authority promotion.
