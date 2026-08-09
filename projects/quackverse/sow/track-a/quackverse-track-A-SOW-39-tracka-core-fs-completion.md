---
sow: quackverse-track-A
n: 39
predecessor: quackverse-track-A-SOW-38-tracka-core-fs-completion.md
legacy_name: SOW-TrackA-core-fs-completion-Rev17.md
project: quackverse
corpus: org
rev: 17
created: 2026-07-09
updated: 2026-07-11
supersedes: 16
status: HANDOVER
lifecycle: HANDOVER
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fs
branch: feat/core-fs-completion
last_host: riverar
last_head_work_repo: fd36bff0
last_head_sow_repo: 776b2ff
ledger:
  - claim: result-contract-transitional-R1
    state: SHIPPED
    commit: 2e592af9
    check: "R-1 transitional (KEEP-ALIAS): .ok canonical + documented .success alias; core/fs-internal consumers migrated. Re-declare against F13 whole-tree core/fs-internal-readers-at-0 audit (a cleanup task below)."
  - claim: step6-stranded-callers
    state: SHIPPED
    commit: "c5200f07 + 871e9b46 + ce865840"
    check: "3 stranded callers fixed; init runs clean (config-not-found, no AttributeError)."
  - claim: allowed-roots-sandbox-R2
    state: SHIPPED
    commit: 85aadd8f
    check: "3 sandbox tests green; rename to match behavior + doc-honesty; MUST-NOT (../ blocked with flag True) verified. RATIFIED by Master (A-SEC-RATIFY: path_escape_attempt with flag True confirmed live)."
  - claim: file-size-formatter-typefix
    state: SHIPPED
    commit: fd36bff0
    check: "_get_file_size_str int→float honest accumulator; behavioral proof all size strings unchanged (0 B/512 B/1.50 KB/1.00 MB/1.50 MB/1.00 TB). cold mypy Success."
  - claim: is-file-locked-resolved-R3
    state: SHIPPED
    commit: "n/a — R-3-A KEEP"
    check: "rg _is_file_locked utility_operations.py:335 present (KEEP)"
  - claim: typedebt-style-cleanup
    state: HANDOVER
    commit: pending
    check: "FULLY SPECIFIED below (§Work-order). 37 anchored fixes across 8 files → 38→~1 core/fs mypy (yaml routes out). Each fix's type READ from code, not guessed. One DIFF-CLEAN commit."
  - claim: yaml-stubs-dependency-gap
    state: FINDING
    commit: fd36bff0
    check: "serialization_ops.py:16 import-untyped yaml = types-PyYAML NOT installed (dev stub). §8 dependency-checkpoint: NOT a code fix, NOT a unilateral install. ROUTE to Master/build-config: add types-PyYAML to dev deps. Then the import-untyped clears with zero code change."
  - claim: service-contract-doc
    state: DRAFT
    commit: pending
    check: "write core/fs/SERVICE-CONTRACT.md (public FileSystemService contract, 'never raises')."
  - claim: paths-own-success-mixed-surface
    state: FINDING
    commit: 901c4905
    check: "core/paths OWN results keep .success (correct per §PATHS-SCOPE); route to a paths charter."
---
# SOW — Track A: core/fs Completion (Rev 17 — HANDOVER: substance SHIPPED, mechanical cleanup fully specified for a fresh session)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-11 · **Status:** `HANDOVER` (all substantive rulings SHIPPED; what remains is one fully-specified mechanical cleanup commit + a doc + the R-1 re-declaration — handed to a fresh Claude because context is deep and the remaining work is well-defined, per §9)

> **Why handover now (§9 context health):** this session shipped the ruling-dense substance — R-1 (transitional, through its premature-removal walk-back + restore-forward), §STEP-6 (3 stranded callers incl the Fix-3 behavioral catch), R-2 (sandbox, RATIFIED), and the file_info real-bug fix. Context is long. The remaining type-debt cleanup is now FULLY SPECIFIED (every fix's type read + confirmed from code), which makes it the ideal clean work-order to hand forward rather than grind 37 anchored edits through single-block relay while context degrades. A fresh Claude executes the work-order below deterministically.

## What is DONE (SHIPPED, verified, committed — work HEAD fd36bff0)
- **R-1** transitional (`2e592af9`) — `.ok` canonical + documented `.success` alias.
- **§STEP-6** (`ce865840`/`871e9b46`/`c5200f07`) — all 3 stranded callers; the init death resolved.
- **R-2** (`85aadd8f`) — sandbox rename + doc-honesty; **RATIFIED by Master** on live bytes.
- **R-3** — KEEP (`_is_file_locked`).
- **file_info** (`fd36bff0`) — real int→float type bug fixed, behavior-verified.

## ⇨ WORK-ORDER: type-debt-style-cleanup (one DIFF-CLEAN commit; every type below was READ from code)
Baseline: `cd $WT/quack-core/src && mypy --strict --no-incremental -p quack_core.core.fs` → **38 errors**. Target after: **1** (only the yaml import-untyped, which routes OUT — see finding). Use ANCHORED count-checked edits (NOT regex sweeps — a blanket `\bdict\b` corrupts `dict()` calls; the last session correctly scrapped that approach). Bust `.mypy_cache` before the final cold run (§MYPY-INCREMENTAL-STALE).

**(A) full_class.py — 9 alias signatures, `path` → `path: FsPathLike`** (delegated methods all declare `FsPathLike`; confirmed A4-pathtype-confirm). Add `from quack_core.core.fs.protocols import FsPathLike`. Sites (anchor on full def line): `exists`(45), `resolve`(49), `ensure_dir`(53), `list_dir`(60, also `pattern=None`→`pattern: str | None = None`), `is_file`(65), `is_dir`(77), `stat`(89), `hash_file`(93), `mime_type`(97).

**(B) type-arg `dict` → `dict[str, Any]` — 14 sites, ANCHOR EACH by surrounding context** (ensure `Any` imported per file): results.py(25,45), structured_data.py(25,46,63,84), standalone.py(67,70,73,76), plugin.py(35,37,61,64). READ each line first; anchor on the unique enclosing signature, not bare `dict`.

**(C) protocols.py:37 — `PathLike` → `PathLike[str]`** inside the `FsPathLike: TypeAlias = ...` line (this line both DEFINES FsPathLike and carries the type-arg error).

**(D) results.py — 4 pydantic `@field_serializer` methods** need `_info: Any` + return: `serialize_path`(57)→`str | None`, `serialize_original_path`(110)→`str | None`, `serialize_path_lists`(144,157)→`list[str]`. READ 144 vs 157 bodies to disambiguate the two same-named methods before anchoring.

**(E) results.py — 2 prop-decorator** (48,198): scoped `# type: ignore[prop-decorator]  # pydantic computed_field+property, mypy limitation` on the `@computed_field` line. These are the ACCEPTED transitional-alias cost (F13).

**(F) checksums.py:24 — `return hash_obj.hexdigest()` → `return str(hash_obj.hexdigest())`** (hashlib stub types hexdigest as Any; benign cast).

**(G) 2 service returns `-> None`**: service/__init__.py:59, __init__.py:70 (READ the def line, append `-> None`).

**(H) base.py 2 IntegrationResult type-arg** (267,311, integrations pkg, Fix-1-revealed): parametrize the generic (READ what type-arg IntegrationResult takes — likely the config/result type). May be a sibling commit if it muddies the core/fs scope.

Gate: cold mypy 38→1, ruff no new (stash-baseline each file), one commit, flat message. Route (I) below OUT.

## ⇨ ROUTED OUT (not code — findings for Master)
- **(I) types-PyYAML dependency gap** — `serialization_ops.py:16 import-untyped`. `types-PyYAML` NOT installed. §8: NOT a unilateral install (touches lockfile). Add to dev deps; then import-untyped clears with zero code change. This is the "1" remaining after the cleanup.
- **paths-own-success-mixed** — core/paths OWN results keep `.success` (correct per §PATHS-SCOPE); future paths charter.

## ⇨ REMAINING after cleanup (then whole-subsystem-green → Master's merge gate)
1. **service-contract doc** — write `core/fs/SERVICE-CONTRACT.md` (public FileSystemService contract; MUST contain "never raises").
2. **Re-declare R-1 SHIPPED** against the F13 gate: `grep -rn '\.success\b' src/quack_core/core/fs/` INTERNAL readers → 0 (whole-tree core/fs-internal, NOT product-wide; the 52-read product sweep is Master's `migrate-fs-result-consumers-to-ok` charter).
3. Report whole-subsystem-green to Master → his trigger for merge sequence A→B→C (gated on `examples/` parse-error micro-fix clearing).

## Doctrine banked this session (for DOCS-SORT)
§SCOPE-NARROW-BY-RECON, §SECURITY-DOC-IS-CONTRACT, §MUST-NOT-BEHAVIORAL (all ratified by Master Rev-16), §ORIGIN-BIND-REASSIGN, §INHERITED-ATTR-FALSE-GREEN, §MYPY-INCREMENTAL-STALE, §PATH-ANCHOR-CONSISTENT, §DIAGNOSTIC-QUOTING (nested double-quotes in inline `python -c` break — use `<<'PY'` heredocs; bit throwaway diagnostics 3x), §GATE-COMPLETENESS(F13), and the meta-lesson THIS rev: **a "mechanical" cleanup is only mechanical once each fix's type is READ from code — and even then the edit shape is ANCHORED count-checked, never a blanket regex sweep (a `\bdict\b` sweep that then un-breaks `dict()` calls is patching damage, not avoiding it — scrapped correctly).**

## Resume pointer (fresh Claude starts HERE)
Boot (§1): worktree `quackverse-fs`, branch `feat/core-fs-completion`, HEAD **fd36bff0** (local, unpushed — verify `origin` does NOT yet have it; work is unpushed by design, Master owns push). §0: you are NOT in the worktree until BOOT proves it. First real block asserts location + branch + base + `.venv/bin/python` absolute. Then execute the WORK-ORDER (A–H) as ONE anchored cleanup commit — READ each site before its edit (types are specified above but anchor on live bytes), cold-mypy 38→1, DIFF-CLEAN. Then service-contract doc, then R-1 re-declaration against the F13 whole-tree audit, then report subsystem-green to Master. Route (I) yaml + paths-own findings to Master, don't fix. SOWs: commit yourself, Track-A path only, supersede this rev's `^status: HANDOVER$`. last_head_sow_repo 776b2ff. Master has RATIFIED R-2 (both scope + security). No open ruling blocks you.
