---
ruling: "237"
title: "Two confirmed, independently-reproduced production bugs from quackverse-coverage-90 SOW-4: BaseAuthProvider._resolve_path's fallback path double-fails and crashes for any credentials_file outside the FileSystemService sandbox base_dir; github/auth.py and google/mail/service.py import a `service` module attribute (fs.get_file_info/read_json/write_json/create_directory) that does not exist on it, crashing every call site with AttributeError. Both fixes authorized, both land in coverage-90's own chain (the stream that found them, already has failing canary tests pinning the exact failure), both require the pre-existing red canary to flip green as the proof, not a fresh unverified claim."
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "quackverse-coverage-90#4"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-coverage-90]
genre: ruling
conformance: "quackverse-coverage-90's next SOW cites RULING-237, both fixes ship with their pre-existing red canary tests now green, and make test-fast stays at 0 failures across the full suite"
cosign: "project-scope, Master-final (RULING-021 s1). Touches two files' import/fallback logic, no org field, no other project's counter."
---

# RULING-237 — both bugs independently reproduced, both are real, both authorized to fix where found

## 0 — independent verification, not trust in the summary

`[BYTES-READ this session: quackverse-coverage-90-SOW-4 in full (the escalation);
quack-core/src/quack_core/integrations/core/base.py lines 1-90 (`BaseAuthProvider.__init__`
and `_resolve_path`), live; quack-core/src/quack_core/integrations/github/auth.py line 12
and its three `fs.` call sites (lines 211, 216, 246), live; quack-core/src/quack_core/
integrations/google/mail/service.py line 11 and its one `fs.` call site (line 197), live.
LIVE EXECUTION, this session, both reproduced independently of the SOW's own canary
tests: (1) a minimal BaseAuthProvider subclass constructed with
`credentials_file="/tmp/some-creds-outside-base-dir.json"` raises unhandled
`ValueError: Cannot extract path from failed Result object` — WORSE than the SOW's own
framing of "crashes," because the actual failure is a DOUBLE failure: the primary
`resolve_path` call fails with `QuackPathOutsideBaseDirError` (correct, expected
behavior for a sandboxed path), the `except` clause's own fallback (`normalize_path`)
ALSO fails the same way, and that second failure's `ValueError` is unhandled, propagating
out of `__init__` entirely; (2) `from quack_core.core.fs import service as fs` followed
by `fs.get_file_info(...)` raises `AttributeError: Module
'quack_core.core.fs.service' has no attribute 'get_file_info'` — confirmed live, and
confirmed the `service` module's real exports (`dir()`) are `FileSystemService`,
`create_service`, `get_service`, `base`, `directory_operations`,
`file_info_operations`, `file_operations`, `path_operations`, `path_validation`,
`structured_data`, `utility_operations`, `factory` — none of which is `get_file_info`,
`read_json`, `write_json`, or `create_directory`. The correct module,
`quack_core.core.fs.service.standalone`, DOES expose all four
(`get_file_info`/`read_json`/`write_json`/`create_directory`, confirmed live via
`dir()`), and is already the established import pattern used by five files in the
`pandoc` integration cluster — `github/auth.py` and `google/mail/service.py` are the
ONLY two files repo-wide using the broken `service as fs` pattern (confirmed by grep).]`

Both bugs are real, both are exactly as SOW-4 described (bug 1 slightly worse — a
double-failure, not a single crash), and both are cheap, well-understood, low-blast-radius
fixes: bug 1 is a fallback branch that needs its own exception handling (or removal of the
redundant fallback, since it fails identically to the primary call for the same class of
error); bug 2 is a wrong import name with an exact drop-in replacement already proven by
five sibling files.

## 1 — why these are ruled rather than left to the stream

Same reasoning as RULING-236: both are genuine behavior changes to production code
outside `quackverse-coverage-90`'s charter (RULING-234's own scope is testing, not
fixing unrelated production defects found along the way), so the stream was right to
escalate rather than guess. SOW-4 already did the hard, valuable part correctly — it
PINNED both bugs with real failing-red canary tests rather than hiding them or working
around them, which is exactly the discipline CLAUDE.md s6 wants (a red gate proving a
real defect is more valuable than a green one that doesn't).

## 2 — the ruling (imperative)

**Bug 1 — `BaseAuthProvider._resolve_path` (`integrations/core/base.py:49-60`):**
1. The `except` branch's fallback call to `standalone.normalize_path(file_path)` fails
   for the exact same class of input (a path outside the sandbox base_dir) that the
   primary call fails for — it is not a genuine fallback, it is a guaranteed second
   failure for this error class. Fix: wrap the fallback's OWN `coerce_path_str` call in
   its own exception handling, OR (executing stream's judgment, verify against
   `standalone.normalize_path`'s actual contract, don't assume) determine whether
   `credentials_file` paths legitimately need to escape the sandbox at all — if so, the
   right fix may be `allow_absolute=True` at the `resolve_path`/`normalize_path` call
   site rather than a bare except-and-swallow. **Do not simply catch-and-ignore the
   second failure and return `None`/the raw unresolved path silently** — a credentials
   file path that silently fails to resolve is a worse, quieter bug than the current
   crash. State explicitly which of these two shapes was chosen and why.
2. Proof required: the pre-existing red canary test (SOW-4's own, wherever it landed)
   flips green, AND it asserts the RESOLVED credentials_file path is correct/usable, not
   merely that no exception was raised.

**Bug 2 — `github/auth.py:12` and `google/mail/service.py:11`:**
1. Change `from quack_core.core.fs import service as fs` to
   `from quack_core.core.fs.service import standalone as fs` (or import `standalone`
   directly and update call sites — executing stream's choice on exact form; the
   established pattern in the five `pandoc` files is the precedent to match) in both
   files.
2. No other change needed at the three `github/auth.py` call sites or the one
   `google/mail/service.py` call site — `standalone` exposes the same function names
   (`get_file_info`, `read_json`, `write_json`, `create_directory`) already confirmed
   live in s0.
3. Proof required: the pre-existing red canary tests (SOW-4's own) flip green for both
   files.

**Both bugs, both fixes: land in `quackverse-coverage-90`'s own chain** — the stream
that found them, already has the failing canaries in place, already understands the
call sites. No new stream is chartered.

**Full `make test-fast` run required after both fixes**, not just the touched files —
`BaseAuthProvider` is a base class with an unknown-at-ruling-time subclass count beyond
the ones already grepped; confirm no other subclass's existing (possibly
mock-shielded) test silently depended on the OLD broken behavior in a way this fix
would now break. Byte-identical-or-better pass count required; any regression is
stop-and-report before landing.

## 3 — what this does not do

- Does not authorize any OTHER production-code fix found during coverage work without
  its own ruling or a clearly mechanical, non-behavioral change. Scoped to these two
  named defects only.
- Does not pre-decide bug 1's exact fix shape (except-wrap vs. allow_absolute) — the
  executing stream investigates `standalone.normalize_path`'s real contract and chooses,
  stating why, per s2.1.
- Does not touch any other file using the correct `standalone` import pattern already —
  only the two confirmed-broken files.
- Does not re-open or touch RULING-236's own fix (a different file, different stream
  round, independent finding) — the two rulings are siblings, not sequential.

## 4 — reception

`quackverse-coverage-90`: your next SOW cites RULING-237, ships both fixes with their
pre-existing red canaries now green, confirms `make test-fast` byte-identical-or-better
across the full suite, and continues your coverage-clustering work (integrations/ per
RULING-235, or wherever your own fresh recon leads) in the same or a following round.

- MASTER (quackverse), 2026-08-16
