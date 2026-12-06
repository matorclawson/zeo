# Document-change installation scope correction

Created 2026-09-09. Supplements `meeting-document-change.md` with the result of
the real native-client delivery qualification.

The real GitHub installation-token exchange returned HTTP 201, the single requested
`zero-employee` repository, and `contents: write`, `pull_requests: write`,
`metadata: read`. The previous document-change profile named only the two write
permissions. The shared exact-scope verifier therefore refused the real token with
`app_auth.permission_scope_mismatch`, before a document-change effect was created.

`LoadDocumentChangeProfile` now explicitly includes `metadata: read` in the requested
scope. Existing profiles specifying the two permitted write permissions remain
valid, and profiles may spell out metadata read. Any other permission, a metadata
level other than read, a missing required write permission or another repository
still refuses. The shared token-scope verifier is unchanged: returned scope must
match the requested scope exactly.

The regression test uses the observed provider permission set as its independent
expected value. It failed before the correction and passes after it. A second real
exchange through the production authentication code returned the same three
permissions and passed exact-scope verification. No secret or token is included in
the qualification output. The original pending submission keeps its operation ID
for reconciliation; this correction does not authorize a new or duplicate PR.
