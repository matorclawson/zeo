---
ruling: "240"
title: "google/drive/service.py:197,256 both have the identical module-vs-instance resolve_project_path bug RULING-238 fixed in mail/service.py -- RULING-238 s0 cited this exact file as an already-correct precedent, which was wrong (the citing grep found the METHOD NAME as a call site without checking WHAT resolved paths.resolve_project_path to). Both sites confirmed live: AttributeError, masked entirely by tests that mock resolve_project_path directly. Fix authorized: instantiate PathService, same shape as the now-twice-proven mail/service.py and google/config.py fix. Lands in coverage-90's own chain."
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "quackverse-coverage-90#6"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-coverage-90]
genre: ruling
conformance: "quackverse-coverage-90's next SOW cites RULING-240, both call sites fixed with behavioral tests against the real PathService (not mocks), and make test-fast stays at 0 failures"
cosign: "project-scope, Master-final (RULING-021 s1). Touches two call sites in one file, no org field, no other project's counter."
---

# RULING-240 — the fourth bug, and a correction to RULING-238's own ground

## 0 — independent verification, and a correction to my own prior ruling

`[BYTES-READ this session: quackverse-coverage-90-SOW-6 in full (the escalation);
quack-core/src/quack_core/integrations/google/drive/service.py lines 190-200 and
250-260 (`_resolve_file_details` and the download path), live, this session; the
import at line 24, live. LIVE EXECUTION, this session, independent of the SOW's own
claim: `from quack_core.core.paths import service as paths_service;
paths_service.resolve_project_path('/tmp/foo')` raises the identical `AttributeError:
module 'quack_core.core.paths.service' has no attribute 'resolve_project_path'`
confirmed for RULING-238's bug. Confirmed both call sites (`service.py:197` inside
`_resolve_file_details`, called from the public `upload_file` method at line ~841;
`service.py:256` inside a download path) use the SAME broken `paths_service` alias —
grepped the import line and both call sites directly.]`

**RULING-238 s0 named `google/drive/service.py:197,256` as an "already-correct
precedent" to follow when fixing the `google/mail/service.py` bug.** That citation was
wrong. `grep`-finding a call site with the right METHOD NAME (`resolve_project_path`)
is not the same as verifying WHAT that call resolves to — `google/drive/service.py`'s
own `paths_service` is the same raw module alias as the broken site, not an instance.
The citation error came from the same class of mistake this whole session's rulings
have been correcting elsewhere: reading a symbol's presence as proof of its correctness,
not its behavior (CLAUDE.md s6's presence-vs-behavior line, now caught in my own prior
ruling rather than only in a stream's work). **This ruling both fixes the newly-found
bug AND corrects the record**: `google/drive/service.py` was never a correct precedent;
`google/config.py`'s `resolve_config_paths` (which DOES correctly instantiate
`PathService()`) remains the one verified-correct precedent, now proven twice (there,
and in the just-shipped `mail/service.py` fix).

Both call sites are real production code, not dead paths: `_resolve_file_details` is
called from the public `upload_file` method; every existing test for both affected
methods mocks `resolve_project_path` directly (confirmed by SOW-6's own account,
consistent with every prior bug in this family), masking the crash entirely.

## 1 — the ruling (imperative)

1. **Fix both call sites** (`service.py:197` and `service.py:256`) using the
   NOW-TWICE-PROVEN correct shape from `google/config.py`/the just-shipped
   `mail/service.py` fix: instantiate `PathService()`, call the instance method, unwrap
   the returned `PathResult` explicitly (`.success`/`.path`, not a bare `str()` on the
   result object — the same second-order mistake RULING-238's fix caught and corrected
   in `mail/service.py`, apply the same care here).
2. **Proof required**: tests against the REAL `PathService`, not mocks, for both
   `upload_file`'s path (via `_resolve_file_details`) and the download path — matching
   the standard every fix in this bug family has now used.
3. **Full `make test-fast` run required after**, confirming no regression.
4. **Lands in `quackverse-coverage-90`'s own chain** — same stream, same file family,
   already has the proven fix shape fresh from the just-shipped `mail/service.py` work.

## 2 — a standing note for the rest of this bug family

Given RULING-238's own citation was wrong, **any remaining `service as fs`/`service as
paths_service`-style raw-module-aliased call to an instance method elsewhere in the
`integrations/` tree should be treated as SUSPECT, not assumed correct from a symbol
match.** If the executing stream (or any stream) encounters another such call while
doing unrelated work, the standing instruction is: verify live before assuming it's
fine, the same way this ruling and RULING-237/238/239 all did. This is not a new
chartered sweep — it is a standing caution, not a mandate to go looking.

## 3 — what this does not do

- Does not authorize a repo-wide sweep for this pattern — reactive verification only,
  per s2.
- Does not touch any other file — scoped to `google/drive/service.py`'s two named
  sites.
- Does not re-open RULING-238's fix itself (`mail/service.py`), which is confirmed
  correct and already shipped.

## 4 — reception

`quackverse-coverage-90`: your next SOW cites RULING-240, ships both fixes with
real-service tests, confirms `make test-fast` byte-identical-or-better, and continues
your coverage work (`llms/service/__init__.py` per SOW-6's own resume pointer, or
wherever your fresh recon leads).

- MASTER (quackverse), 2026-08-16
