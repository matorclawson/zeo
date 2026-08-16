---
ruling: "241"
title: "RULING-239's finding 4 is confirmed real: find_result.files (list[Path], from the now-fixed find_files call) flows into _build_conversion_tasks's list[str]-typed pipeline and crashes get_file_info's strict pydantic FileInfo.path field with a ValidationError on every real file, once convert_directory is called for real. Fifth bug in the same family this session. Fix authorized: coerce to str at the single point of entry (service.py:496, where find_result.files is assigned to input_files), not inside get_file_info itself. Lands in lint-mypy-backlog's own chain, alongside RULING-239's fix which exposed this one."
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "quackverse-lint-mypy-backlog#29"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-lint-mypy-backlog]
genre: ruling
conformance: "quackverse-lint-mypy-backlog's next SOW cites RULING-241, ships the str-coercion fix with a real (non-mocked) convert_directory test that exercises multiple real files, and make test-fast stays at 0 failures"
cosign: "project-scope, Master-final (RULING-021 s1). Touches one assignment line, no org field, no other project's counter."
---

# RULING-241 — the bug RULING-239's own fix exposed, now confirmed and closed

## 0 — independent verification, isolated cleanly

`[BYTES-READ this session: quackverse-lint-mypy-backlog-SOW-29 in full (the
investigation report); quack-core/src/quack_core/integrations/pandoc/operations/utils.py
lines 388-402 (`get_file_info`'s signature and body), live; quack-core/src/quack_core/
integrations/pandoc/service.py lines 415-433 (`_build_conversion_tasks`'s signature and
loop) and lines 493-503 (the `convert_directory` call site that assigns
`find_result.files` to `input_files`), live. LIVE EXECUTION, this session, isolated
cleanly with a real file inside the sandbox base_dir (to rule out RULING-237's unrelated
sandbox-path issue from contaminating this test): `get_file_info('testfile.md')` (str
input) succeeds; `get_file_info(Path('testfile.md'))` (Path input — the actual shape
`find_result.files` produces) raises `pydantic.ValidationError: 1 validation error for
FileInfo / path / Input should be a valid string [type=string_type, input_value=
PosixPath('testfile.md'), input_type=PosixPath]`. Confirmed 100% reproducing, not an
edge case — every file in `find_result.files` hits this once `convert_directory` is
called against a real, non-mocked `FileSystemService` (which RULING-239's own fix, just
shipped, is what makes reachable — the two bugs are directly causally chained: fixing
the `find_files` kwarg is what lets real `Path` objects reach this second, previously
unreachable-by-tests code path).]`

This is the fifth bug in the same family found this session (after RULING-236's
`LLMIntegration` positional-arg bug, RULING-237's `BaseAuthProvider`/`fs`-import bugs,
RULING-238's `google/mail/service.py` bug, RULING-240's `google/drive/service.py`
bug) — all sharing the same root shape: production code whose real behavior a
permissive test mock never exercised, found only once a test starts using the real
implementation. The pattern is now well-established enough that RULING-240 s2 already
named it as a standing caution; this ruling doesn't need to re-argue the pattern, only
verify and dispose this specific instance.

## 1 — the ruling (imperative)

1. **Fix at the single point of entry**: `quack-core/src/quack_core/integrations/
   pandoc/service.py:496`, where `input_files = find_result.files or []` assigns
   `find_result.files` (confirmed `list[Path]`, per the real `FindResult` model) to a
   variable that flows into `_build_conversion_tasks(input_files: list[str], ...)`.
   Coerce to `str` at this exact line: `input_files = [str(p) for p in
   (find_result.files or [])]` (or equivalent — executing stream's exact form,
   matching the file's own style).
2. **Do NOT change `get_file_info`'s signature or `FileInfo`'s pydantic field type.**
   The strict `str` field is almost certainly intentional (a `FileInfo` model is a
   serializable data-transfer shape, not an internal-only object) and other callers of
   `get_file_info` may correctly pass strings already — narrowing the fix to the one
   actual mismatch point (the `Path`-producing call site) is lower-risk than widening a
   shared model's contract.
3. **Do NOT change `_build_conversion_tasks`'s type annotation** — `list[str]` is
   already correct; the bug was that the CALLER wasn't honoring it, not that the
   annotation was wrong.
4. **Proof required**: a real (non-mocked) `convert_directory` test — building on
   RULING-239's own just-shipped real-`FileSystemService` test — that exercises
   MULTIPLE real files (not just one, to catch any per-file edge case) and asserts the
   conversion tasks are actually built (not just that no exception fires — assert on
   `tasks` being non-empty and shaped correctly, per CLAUDE.md s6's
   presence-vs-behavior line).
5. **Full `make test-fast` run required after**, confirming no regression.
6. **Lands in `quackverse-lint-mypy-backlog`'s own chain** — the stream that found
   RULING-239's bug, whose own fix exposed this one, already has the context and the
   real-service test infrastructure just built.

## 2 — why this one ruling, not folded into 239

RULING-239 deliberately declined to authorize a fix for this exact finding until it was
independently verified with live evidence — that discipline is why this is a clean,
separate ruling rather than a guess folded into the original. The investigation SOW-29
was asked to do is exactly what surfaced the evidence this ruling rules on. This is the
discipline working as intended, not overhead.

## 3 — what this does not do

- Does not touch finding 5 from RULING-239 (the `output_path: None` question) — SOW-29
  reports it confirmed SAFE (caught internally, non-fatal), so no fix is needed or
  authorized; if that assessment is later found wrong, it gets its own ruling.
- Does not touch `get_file_info`'s or `FileInfo`'s contracts beyond what s1.2 forbids.
- Does not touch the `examples/` cluster (51 findings, recon'd but deliberately deferred
  per SOW-29's own resume pointer) — separate, unruled here.

## 4 — reception

`quackverse-lint-mypy-backlog`: your next SOW cites RULING-241, ships the str-coercion
fix with a real multi-file `convert_directory` test, confirms `make test-fast`
byte-identical-or-better, and continues mypy clustering (`examples/`, per your own
resume pointer, or wherever fresh recon leads).

- MASTER (quackverse), 2026-08-16
