---
sow: quackverse-track-A
project: quackverse
corpus: org
rev: 22
n: 22
predecessor: quackverse-track-A-SOW-21-tracka-core-fs-completion.md
legacy_name: SOW-TrackA-core-fs-completion-Rev22.md
schema_rev: 12
created: 2026-07-09
updated: 2026-07-12
supersedes: 21
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fs
branch: feat/core-fs-completion
last_host: riverar
last_head_sow_repo: pending
last_head_work_repo: 2646c6c6
issue_first: true
ledger:
  - claim: track-A-core-fs-completion-MERGED
    state: SHIPPED
    commit: 2646c6c6
    gate: "make verify-full (whole-subsystem-green, certified twice)"
    check: "Merged into feat/7 at 2646c6c6, certified twice, C's fs-directionality contracts confirm A's migration KEPT (directionality holds post-rebase). All A DoD durable: cleanup (348872f2, mypy 38→0, DIFF-CLEAN), SERVICE-CONTRACT.md (f3b0218d), R-1 re-declared (F13 zero core/fs-internal readers). Master-ratified subsystem-green on 4 byte-sealed hinges."
  - claim: remove-hasdata-type-DEFERRED-to-charter
    state: FINDING
    commit: 2646c6c6
    check: "REMOVE-HASDATA-TYPE (drop HasData from FsPathLike TypeAlias in protocols.py) is DEFERRED, folded into the fs-result-linter-coordination charter — it changes the surface C's success/.data linter keys on, so it lands WITH C's linter reactivation (generic-unwrap scope), not separately. NOT resumed by A2. Scope: remove `HasData` from the FsPathLike union once C's linter is ready to key on the reduced surface. Master owns the charter + trigger."
---
# SOW — Track A: core/fs Completion (Rev 22 — CLOSEOUT: postmortem + case study for how the org handles error)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-12 · **Status:** `CLOSEOUT` (Track A merged into feat/7 at 2646c6c6, certified twice; this is the closeout postmortem — the case study Master flagged for future little Claudes)

> **Authored against `schema_rev: 12`.** Skill teaches Rev 11 (§13 staleness in the skill's own header — routed to DOCS-SORT).

## Why this postmortem matters
Track A was the hardest stream in the fleet and it did NOT run clean. That is precisely why it is the case study: the org's thesis is not that workers don't err — it is that errors are made cheap to catch and honest to correct. Every failure below was caught by an instrument, a mock, or a behavioral check BEFORE it reached the trunk, recorded in a dated adjudicable SOW, and — where it crossed scope — escalated rather than self-authorized. None reached `main`. This is the ledger of what the verification discipline caught.

## A. The failures, and what caught each (the banked lessons)

**1. The premature R-1 removal (stranded 20 files) → restore-FORWARD recovery.**
An earlier rev removed the `.success` alias outright, stranding ~20 readers. The recovery was NOT `git revert` (backward motion) — it was **restore-forward** to a *transitional* state: re-add `.success` as a deprecated computed alias delegating to `.ok`, so readers keep working while the migration proceeds forward. §5 "finish forward, never revert backward" in practice. The alias then rode until a whole-tree audit (this rev's R-1 re-declaration) proved zero core/fs-internal readers.
- **§GATE-COMPLETENESS:** a REMOVAL claim needs a WHOLE-TREE reader audit, not a neighborhood grep. The premature removal passed a local check and still stranded 20 files because the check's scope was narrower than the claim. A removal is only safe when the audit covers every consumer, tree-wide.

**2. The count-vs-setdiff DIFF-CLEAN gap (F15) → caught by running the STRONGER check.**
Master's R-A gate-proof was specified as "ruff count == base's." A count cannot distinguish a swap (remove N pre-existing, add M new, net favorable) from a clean landing. I ran the SET-DIFFERENCE on an identical fileset instead, which exposed 18 new violations a count would have masked. The commit was held (local, unpushed) — the gate worked, later than the count-spec would have, but before push.
- **F15 §DIFF-CLEAN-IS-SET-DIFF:** a DIFF-CLEAN lint gate is a set-difference of findings vs base, never a count.
- **Rev-20 sharpening:** the set-diff must key on **(file, rule)**, NOT (file, line, rule) — a line-SHIFTING change (wraps) makes a line-keyed diff report false new-findings from pure coordinate drift (I hit a false 57-new from exactly this, caught by suspecting the instrument when a surgical fix reported impossible counts). A comparison is only as valid as its key.

**3. Three false-or-empty greens in Master's own ratify blocks → caught by the stream.**
The discipline points at Master too; no one's green is trusted.
- **F11 (interpreter anchor):** a block false-greened on an unanchored interpreter.
- **F15 (count gate):** the count-vs-setdiff gap above.
- **Wrong-worktree target:** `make arch-check` in A2-GREEN-RATIFY printed nothing because that target lives in Track C's worktree, not A's — silence-as-pass. Re-ran with the grep-level directionality contracts that exist in A's worktree (`_internal↛service`, `_ops↛results` both clean) on printed bytes. An empty output is not a passing verdict (§6).

**4. §TOOLING-GREEN-INSUFFICIENT — the editor's own green is an instrument, not the verdict.**
My anchored editor reported `applied=N` (edits made). That says nothing about whether the result type-checks. The `Any`-not-imported miss (added `-> Any` to two `__getattr__` without confirming the file imports `Any`) was caught by mypy (38→2), NOT the editor's green self-count. §6 at the tooling layer: green self-count is necessary, never sufficient — the gate is the verdict.
- **§NAME-IN-SCOPE-PER-FILE:** an edit introducing a name must confirm that name is imported in THAT file; sibling files having the import proves nothing.

**5. §HANDOVER-VERIFY — inherited a deep handoff, verified the base BEHAVIORALLY before trusting it.**
The Rev 17 handoff claimed a green base. I verified it behaviorally rather than by hash alone: cold-mypy baseline == 38 (full enumeration, not a tail window), file_info size strings intact, and — a real second-instance catch — confirmed the `_ops` `_get_file_size_str` was a pure delegator to the ratified `_internal` one, not a divergent second copy that could have hidden a bug. A handoff's claimed-green base is a summary until the successor runs the bytes.

**6. Editor discipline — mock before the live tree.**
Both editors (cleanup, R-19 fixes) were self-tested against a mock built from recon bytes BEFORE touching the live tree, catching ~5 real script bugs pre-apply (idempotency-superset-marker, marker collisions between identical continuation lines, FieldSerializationInfo-makes-lines-long, noqa-too-long, wrap-insufficient). Anchored count-checked edits, never a regex sweep — the scrapped `\bdict\b` sweep would have corrupted `dict()` calls and `isinstance(data, dict)`.

## B. The other banked doctrine (from the arc's SOWs)
§SCOPE-NARROW-BY-RECON, §SECURITY-DOC-IS-CONTRACT, §MUST-NOT-BEHAVIORAL (R-2 ratified), §PATH-ANCHOR-CONSISTENT (one cwd per block — cost one wrong-dir block), §MYPY-INCREMENTAL-STALE, §DIAGNOSTIC-QUOTING (nested quotes in inline `python -c` break — use `<<'PY'` heredocs), F14 §WORKTREE-UPSTREAM (`git worktree add -b <name> <path> origin/<other>` tracks the start-point as upstream; first push must be explicit `git push -u origin <name>`, never bare — this bit A's branch, fixed at push), §CHANNEL-DISCIPLINE (decisions/rulings/findings → SOW, never chat), §SOW-COMMIT (commit your own SOWs by explicit path). The meta-lesson threading all of it: a "mechanical" cleanup is only mechanical once each fix's type is READ from code, and even then the edit is anchored-count-checked, never a blanket sweep.

## C. What shipped (the durable record)
- Cleanup: `348872f2` — mypy 38→0, DIFF-CLEAN sealed on (file,rule) set-diff.
- SERVICE-CONTRACT.md: `f3b0218d` — "never raises" scoped to the operation guarantee, normalization/sandbox raising boundary named.
- R-1 re-declared SHIPPED: F13 whole-tree gate, zero core/fs-internal `.success` readers (the claim walked back at Rev 13→14, landed on verified bytes).
- Prior substance (SHIPPED+ratified across the chain): R-1 transitional, §STEP-6 (3 stranded callers), R-2 (sandbox, ratified), R-3, file_info.
- **MERGED into feat/7 at `2646c6c6`, certified twice, C's directionality contracts KEPT.**

## D. Deferred (NOT resumed by A2 — routed to charter)
- **REMOVE-HASDATA-TYPE** — drop `HasData` from the `FsPathLike` TypeAlias union (protocols.py). Folded into the `fs-result-linter-coordination` charter: it changes the surface C's `success`/`.data` linter keys on, so it lands WITH C's linter reactivation (generic-unwrap scope), not separately. Master owns the charter + trigger. Scope recorded here so it is not re-derived: remove `HasData` from the union once C's linter keys on the reduced surface.
- Master's standing charters (NOT A's): `migrate-fs-result-consumers-to-ok` (product `.success` sweep + final alias removal), core/paths-own-`.success`, base.py IntegrationResult type-args (integrations). Operator config: sows trunk push (Rev 18–22 durability), canonical remote URL.

## Resume pointer (final)
Track A is CLOSED and MERGED. HEAD of A's work lives on feat/7 at `2646c6c6` (certified twice). Nothing to resume — this is a terminal CLOSEOUT-RECORD. If core/fs work reopens, it is a NEW charter, not this chain: read this postmortem first for how the error-handling went (§GATE-COMPLETENESS, restore-forward, set-diff-by-file-rule, tooling-green-insufficient, handover-verify). Do NOT resume REMOVE-HASDATA (charter-owned), do NOT touch product `.success` readers or base.py or the remote URL. A2 offline after this files. last_head_work_repo `2646c6c6`.
