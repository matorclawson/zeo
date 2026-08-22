---
ruling: "238"
title: "google/mail/service.py:194's paths.resolve_project_path(...) call is a confirmed AttributeError, silently swallowed by a broad except-Exception, because resolve_project_path is a PathService INSTANCE method, not a module-level function on core.paths.service. Fix authorized, following the already-proven precedent in google/config.py (which documents this exact bug pattern in its own comment) and google/drive/service.py, pandoc/service.py — instantiate PathService and call the instance method. Lands in coverage-90's own chain."
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "quackverse-coverage-90#5"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-coverage-90]
genre: ruling
conformance: "quackverse-coverage-90's next SOW cites RULING-238, the fix ships with the pre-existing red canary (test_initialize_config_real_storage_path_hits_bug_c) now green, and make test-fast stays at 0 failures"
cosign: "project-scope, Master-final (RULING-021 s1). Touches one call site, no org field, no other project's counter."
---

# RULING-238 — third bug, same family, and the fix already exists three times in this codebase

## 0 — independent verification, not trust in the summary

`[BYTES-READ this session: quackverse-coverage-90-SOW-5 in full (the escalation);
quack-core/src/quack_core/integrations/google/mail/service.py lines 1-20 and 185-210,
live, this session (the import and the `_initialize_config` call site); grepped every
call site of `resolve_project_path` repo-wide. LIVE EXECUTION, this session, independent
of the SOW's own canary: `from quack_core.core.paths import service as paths;
paths.resolve_project_path('/tmp/foo')` raises `AttributeError: module
'quack_core.core.paths.service' has no attribute 'resolve_project_path'` — confirmed;
`dir()` on that module lists `PathService`, `PathResolver`, `PathResult`, etc., not the
function itself. `resolve_project_path` IS defined, but as a method on the `PathService`
class (`core/paths/service.py:64`), confirmed via grep.]`

The call site (`google/mail/service.py:194`, inside `_initialize_config`) imports the
raw `core.paths.service` module aliased as `paths` and calls
`paths.resolve_project_path(self.storage_path)` as if the module itself exposed the
function. It doesn't. The `AttributeError` this raises is caught by the method's own
broad `except Exception as e:` (line ~208), logged, and `_initialize_config` returns
`None` — a completely silent failure with no crash, no test failure until someone
specifically tests initialization with a real storage path (which SOW-5's new canary,
`test_initialize_config_real_storage_path_hits_bug_c`, is the first thing in this repo
to do).

**This is the SAME bug family as RULING-237's bug 2** (a module imported and called as
if it exposes functions it doesn't) but a DIFFERENT symptom (silent `None`-swallow via
broad except, not an unhandled `AttributeError` propagating up) and a DIFFERENT root
attribute (`resolve_project_path` is a class method here, not a missing module
function like `get_file_info` was). Distinct enough to need its own ruling rather than
be folded into 237's scope, which named only the two `fs`-import sites.

**The fix already exists, proven, in three other places in this exact codebase**,
confirmed by grep and read: `google/config.py:330-342` (same package family, and its own
inline comment already documents this exact bug pattern almost verbatim — *"
resolve_project_path is a PathService INSTANCE method, not a module-level free
function"*), `google/drive/service.py:197,256` and `google/drive/operations/{download,
upload}.py`, and `pandoc/service.py` (which takes a `PathService` instance via
constructor injection, defaulting to `PathService()`). This is about as low-risk as a
production bug fix gets — not a novel design decision, a known, already-shipped pattern
being applied to the one remaining site that never got it.

## 1 — the ruling (imperative)

1. **Fix `google/mail/service.py:194`** to instantiate a `PathService` and call the
   instance method, following `google/config.py`'s own precedent shape (same package
   family, most directly comparable): either `from quack_core.core.paths import
   service as paths_module; path_service = paths_module.PathService()` then
   `path_service.resolve_project_path(...)`, or constructor-injection matching
   `pandoc/service.py`'s pattern if `GmailIntegration`'s `__init__` already accepts
   service dependencies (executing stream's judgment — verify the class's actual
   constructor shape first, don't assume either pattern fits without checking).
2. **Proof required**: the pre-existing red canary
   (`test_initialize_config_real_storage_path_hits_bug_c`) flips green, asserting real
   success (a resolved path, `self.storage_path` set correctly, no swallowed
   exception) — not merely that no exception was raised.
3. **Full `make test-fast` run required after the fix**, not just the touched test file
   — `_initialize_config`'s broad except may have been silently masking OTHER latent
   issues in the same method that a working `resolve_project_path` call now exposes;
   confirm byte-identical-or-better pass count, any new failure is stop-and-report
   before landing, not a reason to loosen the except further.
4. **Lands in `quackverse-coverage-90`'s own chain** — same reasoning as RULING-236 and
   RULING-237: the stream found it, has the canary in place, understands the file.

## 2 — what this does not do

- Does not touch `google/config.py`, `google/drive/service.py`,
  `google/drive/operations/{download,upload}.py`, or `pandoc/service.py` — all four
  already use the correct pattern; they are cited as PRECEDENT, not as sites needing
  work.
- Does not widen or narrow `_initialize_config`'s broad `except Exception` — that is a
  separate design question (should initialization failures be silent-and-logged or
  raise?) this ruling does not reopen; the fix makes the specific call succeed, it does
  not change the method's error-handling philosophy.
- Does not authorize any OTHER production-code fix found during coverage work without
  its own ruling. Scoped to this one call site.

## 3 — reception

`quackverse-coverage-90`: your next SOW cites RULING-238, ships the fix with the
pre-existing red canary now green, confirms `make test-fast` byte-identical-or-better,
and continues your coverage-clustering work (`google/drive/service.py`,
`llms/service/__init__.py`, or `github/operations/pull_requests.py` per SOW-5's own
resume pointer) in the same or a following round.

- MASTER (quackverse), 2026-08-16
