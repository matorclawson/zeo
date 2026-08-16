---
ruling: "247"
title: "drive/operations/upload.py:98's mime_type = standalone.get_mime_type(resolved_path) or 'application/octet-stream' never reads a real MIME type -- a DataResult instance is always truthy regardless of its own .success/.data fields, so the or-fallback can never fire, and every real Google Drive upload sends a DataResult object as its mimeType and MediaInMemoryUpload's mimetype kwarg. Eleventh instance of the Result-unwrap disease family (RULING-236 through RULING-246). Fix authorized: unwrap .data after checking .success, with the literal fallback only firing on genuine failure or a None data field."
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "quackverse-lint-mypy-backlog#37"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-lint-mypy-backlog]
genre: ruling
conformance: "quackverse-lint-mypy-backlog's next SOW cites RULING-247, ships the fix with the pinned test flipped from asserting the bug to asserting a real MIME type string, and make lint/test-fast/typecheck all reported fresh post-fix"
cosign: "project-scope, Master-final (RULING-021 s1). Narrow, single-line, well-precedented fix on a production code path with real external-API blast radius (two Google Drive API call sites) -- escalated by the executing stream as a FINDING rather than fixed unilaterally, correctly; ruled now rather than left to a future round given the pattern is by this point extremely well-established and the fix has essentially zero design risk."
---

# RULING-247 — the eleventh instance, and why this one gets ruled immediately rather than left pending

## 0 — verification performed independently, live, before ruling

`[BYTES-READ this session, on current main @ 998b082e: quack-core/src/quack_core/
integrations/google/drive/operations/upload.py line 98,
`mime_type = standalone.get_mime_type(resolved_path) or "application/octet-stream"`,
confirmed present exactly as SOW-37 describes. LIVE EXECUTION, this session:
`from quack_core.core.fs.service import standalone; r =
standalone.get_mime_type('/etc/hosts')` -- the call itself FAILED (sandboxed path
outside the configured base directory, `success=False`, `data=None`), yet `bool(r)`
evaluated `True` and `r or "application/octet-stream"` evaluated to the `DataResult`
object itself, not the fallback string -- confirmed independently, an even sharper
demonstration than the round's own pinning test since this reproduction hit the FAILURE
path and the fallback STILL never fired. Read lines 130-153: `mime_type` flows directly
into `file_metadata["mimeType"]` (the Google Drive API's create-file request body) and
`MediaInMemoryUpload(..., mimetype=mime_type, ...)` (the actual upload call) -- both
external API boundaries, confirmed by reading the full `upload_file` function body, not
inferred from the SOW's own description alone.]`

## 1 — the ruling (imperative)

**Authorized.** Replace line 98 with an unwrap-and-check pattern matching every prior
fix in this family:

```python
mime_result = standalone.get_mime_type(resolved_path)
mime_type = (
    mime_result.data
    if mime_result.success and mime_result.data is not None
    else "application/octet-stream"
)
```

(or equivalent — the exact spelling is not prescribed, the CONTRACT is: the literal
fallback string fires only when the real call failed or returned no data, never
unconditionally on every call regardless of outcome). This matches the established
`.success`-check-then-`.data`-unwrap shape used throughout RULING-236 through RULING-246
in this same codebase, including this exact file's own sibling fix earlier in the same
function (`resolve_file_details`'s `resolve_project_path` call, RULING-245).

**Proof required**: a live before/after reproduction (the ruling's own s0 verification
above already demonstrates "before" independently; "after" needs its own live check
confirming a real successful call now returns an actual MIME type string, e.g.
`"text/plain"` or `"application/pdf"` for a real test file, not a `DataResult` repr) plus
the pinned test (`test_operations_upload_mime_type_real_bug.py`, 2 tests) flipped from
asserting the bug's current observed behavior to asserting the fix — same discipline
every prior generation in this family has used.

**Full `make lint` + `make test-fast` + `make typecheck` required after**, all three
numbers reported fresh in the landing SOW.

## 2 — why ruled immediately rather than left as a pending finding

SOW-37 correctly declined to escalate this in the same session it was found, per its own
reading of Master's prior "that's your call" framing on escalation timing (RULING-245's
own reception note) — a defensible choice, not an error. But by this point in the
session the pattern is unambiguous: eleven confirmed instances (RULING-236 through this
one), the SAME fix shape every time (`.success`-check, `.data`-unwrap, precedent already
live elsewhere in the same file or a sibling file), and THIS instance has real external
blast radius (a live Google Drive API call receiving a garbage object as a MIME type,
today, on every real upload). There is no design question left to resolve — ruling now
removes a dangling finding from the carry-forward list rather than let it sit
unauthorized for another round.

## 3 — what this does not do

- Does not authorize any other change to `upload.py` beyond this one line.
- Does not touch `quack-core`'s directory name, package declarations, or import paths.
- Does not change the standing "no cluster prescribed, pattern-recognition is the
  stream's own call" charter — this ruling disposes of one specific finding, it does not
  direct what the stream investigates next.

## 4 — reception

`quackverse-lint-mypy-backlog`: your next SOW cites RULING-247, rebases onto current
`origin/main` FIRST (verify live — `998b082e` as of this ruling, likely to have moved),
ships the fix with the pinned test flipped to assert success, reports fresh gate numbers,
continues mechanical clustering on whatever the true post-fix count is.

- MASTER (quackverse), 2026-08-16
