---
ruling: "239"
title: "pandoc/service.py convert_directory's find_files(directory=..., pattern=...) call is a confirmed TypeError against the real FileSystemService (the real signature is find_files(path, pattern, ...), no directory parameter), masked entirely by test mocks that accept arbitrary kwargs. Fix authorized: rename the kwarg. The two downstream findings in the same SOW section (list[Path] vs list[str] typing, output_path: None handling) are NOT authorized yet — they need the executing stream's own investigation into whether they are real bugs or already-safe before any fix is chosen. Lands in lint-mypy-backlog's own chain."
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "quackverse-lint-mypy-backlog#28"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-lint-mypy-backlog]
genre: ruling
conformance: "quackverse-lint-mypy-backlog's next SOW cites RULING-239, ships the find_files kwarg fix with a behavioral test against the REAL FileSystemService (not a permissive mock), and reports findings (not necessarily fixes) on the other two named issues"
cosign: "project-scope, Master-final (RULING-021 s1). Touches one call site plus investigation of two adjacent findings, no org field, no other project's counter."
---

# RULING-239 — one confirmed bug, fixed; two adjacent findings, investigated first

## 0 — independent verification, not trust in the summary

`[BYTES-READ this session: quackverse-lint-mypy-backlog-SOW-28 s2 in full (the finding);
quack-core/src/quack_core/integrations/pandoc/service.py lines 450-465 (the
`convert_directory` call site) and lines 385-410 (`_build_conversion_tasks`), live, this
session; quack-core/src/quack_core/core/fs/service/directory_operations.py lines 95-105
(`find_files`'s real signature), live. LIVE EXECUTION, this session, independent of the
SOW's own claim: `get_service().find_files(directory='/tmp', pattern='*.md')` raises
`TypeError: DirectoryOperationsMixin.find_files() got an unexpected keyword argument
'directory'` — confirmed, the real parameter is named `path`. Confirmed via grep this is
the ONLY `find_files` call site in `pandoc/service.py` with this shape (`fs_service.`
calls in that file: `expand_user_vars`, `create_directory`, `get_file_info`, `find_files`
— only the last is broken).]`

The primary finding (`convert_directory`'s `find_files(directory=input_dir,
pattern=pattern)`) is confirmed real, exactly as SOW-28 s2 described: `convert_directory`
is completely broken against the real `FileSystemService` — every call raises
`TypeError` — and every existing test exercising it substitutes a permissive
mock/`SimpleNamespace` for `fs_service`, so the suite has never caught it. This is
straightforward to fix (rename one keyword argument) and straightforward to prove
(a test against the REAL service, not a mock, is what was missing).

The two adjacent findings SOW-28 s2 named — (a) `find_result.files` being `list[Path]`
downstream of a fixed `find_files` call, while `_build_conversion_tasks` type-annotates
`input_files: list[str]`; (b) `html_to_markdown`/`markdown_to_docx` calling
`converter.convert_file(input_path, output_path, fmt)` with `output_path: str | None`
against a callee whose signature wants `output_path: str` and whose
`_create_output_directory_for_file` may have no `None`-handling path — are BOTH real
candidate bugs but **this ruling does not verify them independently** (unlike the
primary finding, s0 above does not report live execution against either). They may be
genuine defects, or the type annotation may be stale while runtime behavior is safe
(e.g. if `get_file_info`'s actual return coerces to `str` cleanly, or if
`_create_output_directory_for_file` has `None`-handling this reading missed). **Ruling
on an unverified claim would repeat exactly the mistake CLAUDE.md s0 exists to prevent**
— a summary cited as settled fact. These need the executing stream's own live
investigation before either is authorized to fix.

## 1 — the ruling (imperative)

**Authorized now — the `find_files` kwarg fix:**
1. Change `pandoc/service.py`'s `convert_directory` call from
   `self.fs_service.find_files(directory=input_dir, pattern=pattern)` to
   `self.fs_service.find_files(path=input_dir, pattern=pattern)` (or positional —
   executing stream's choice of form, matching the file's own surrounding style).
2. **Proof required**: a NEW test (or a strengthened existing one) that calls
   `convert_directory` against the REAL `FileSystemService` (via `get_service()` or
   direct instantiation), not a mock/`SimpleNamespace`, on a real temp directory with
   real files, and asserts real success. This is the one thing every existing test
   failed to do — the fix is worthless without a test that would have caught the
   original bug. A test that still mocks `fs_service` does not satisfy this.
3. Full `make test-fast` after, confirming no regression — same discipline as every
   RULING-236/237/238 fix.

**NOT authorized yet — investigate first, report, then request a fix ruling if warranted:**
4. **The `list[Path]` vs `list[str]` question**: read `get_file_info`'s real signature
   and `ConversionTask`'s real field types (both cited in SOW-28 s2's own trace); run a
   live, non-mocked call and observe the actual type that flows through
   `_build_conversion_tasks`. If it's a genuine type mismatch that would fail at
   runtime (not just a stale annotation), name the exact failure mode with live
   evidence, the same standard s0 used here, and request authorization with that
   evidence attached — do not fix it speculatively.
5. **The `output_path: None` question**: read `_create_output_directory_for_file`'s
   actual body (SOW-28 s2 says it "has no `None`-handling path" but does not quote the
   function) and run `html_to_markdown("input.html")` (no `output_path`) against the
   REAL `converter`, not a mock, and observe what actually happens — crash, silent
   wrong behavior, or does it turn out to be handled upstream (e.g. a default computed
   before `convert_file` is ever called)? Report the live result before proposing a fix.

## 2 — why the split

The `find_files` bug has the same shape as RULING-236/237/238: independently
reproduced, single clear cause, single well-understood fix, no design ambiguity. The
other two are DESCRIBED but not yet independently verified to the same standard — this
ruling's own discipline (bytes-read, live execution, not trust in a summary) applies to
Master's own rulings first (CLAUDE.md s0), so authorizing a fix for a claim this ruling
did not itself verify would be exactly the failure this whole session has been
avoiding. Investigation is cheap; a wrong fix to a misdiagnosed type issue is not.

## 3 — what this does not do

- Does not authorize fixing findings 4 or 5 — investigation only, until a fresh ruling
  (or this one amended, if the investigation is quick and lands in the same session)
  authorizes a specific fix.
- Does not touch the `examples/` cluster or the `Module has no attribute` cluster named
  in SOW-28's resume pointer — unrelated, not this ruling's scope.
- Does not touch the coverage gate — `quackverse-coverage-90`'s charter.
- Lands in `quackverse-lint-mypy-backlog`'s own chain — the stream that found it.

## 4 — reception

`quackverse-lint-mypy-backlog`: your next SOW cites RULING-239, ships the `find_files`
fix with a REAL (non-mocked) behavioral test, confirms `make test-fast`
byte-identical-or-better, and reports (not necessarily fixes) live findings on the other
two questions per s1.4-5 — request a follow-up ruling if either turns out to be a
genuine, fixable bug.

- MASTER (quackverse), 2026-08-16
