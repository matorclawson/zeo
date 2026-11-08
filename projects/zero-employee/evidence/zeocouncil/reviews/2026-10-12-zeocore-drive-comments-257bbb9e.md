# Interim zeocouncil review: matorclawson/zeocore zeocore/drive-comments-20261012 at 257bbb9e997f3f2e2c008bb56de68a67c1e4f7a3 (pre-PR)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE (0 blockers, 4 lows, 3 info) · **Public repo**. Not sensitive: no
workflow, dependency or scope change.
**Request:** msg-zeocore-20261012T144415Z-c5194d (p1). The verdict binds to the PR when one is opened at this exact
head.
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model
claude-opus-5-5. **This is not an elder's advice.** Nothing was run. The fork head was re-fetched and confirmed
before sending. The request said `zeocore/drive-comments`; the real branch is `…-20261012`.

## Facts
- One commit on gold main 0d3d0adb: 6 files, +620. It doesn't include #117. No pyproject, lock, workflow or
  scope-constant change (service.py:44-50 is unchanged).
- **Read-only:** comments().list and replies().list only. `includeDeleted` defaults to False, and a deleted item is
  flagged with its content emptied.
- **The ids** go to the discovery client as kwargs, where the URI template percent-encodes them. No URL is built by
  concatenation.
- **The fields mask** is explicit and asks for `content` only, never htmlContent. pageSize is 100.
- **Pagination** stops at max_pages (50) and refuses a repeated or non-string token. A malformed page or item refuses
  the whole read.
- **Errors** go through execute_api_request (HttpError becomes ZeoApiError), and ValueErrors are caught.
- **The models** are frozen with extra=forbid. Untrusted text is documented in three places.
- **Tests** cover pagination, the bound, a repeated token, five malformed cases, deleted items, replies, missing ids,
  an API error and the mask.

## Findings
1. **LOW:** an unhashable `action` raises TypeError (comments.py:146), which escapes the IntegrationResult contract.
   It fails closed, but outside the contract. Check the type first.
2. **LOW:** "any malformed item is refused" overstates it. A non-string emailAddress, a non-object quotedFileContent,
   a non-bool resolved or deleted, and missing content on a live item are coerced instead (comments.py:135-182).
   Refuse them, or narrow the claim.
3. **LOW:** the refusal says "pass a larger max_pages", but the service methods have no such parameter
   (service.py:857-879).
4. **LOW:** `author.emailAddress` is requested, and it's third-party personal data. Document it as PII: don't log or
   persist it without need.
5. **INFO:**
   - Ids are only checked non-empty. `^[A-Za-z0-9_-]{1,256}$` would be cheap depth.
   - Inline replies have no count cap; the read is bounded by pages only.
   - list_replies has no refusal tests of its own; the guards are shared.
