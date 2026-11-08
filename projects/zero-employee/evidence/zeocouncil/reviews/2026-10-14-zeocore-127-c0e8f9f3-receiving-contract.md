# zeocore #127 at c0e8f9f3: receiving contract vs approved draft 11 (38fe80e0)

sow: none on the ask; it cites record_ref matorclawson/org-rasahq@b3262e16 (draft11-verification-20261014.json)
Reviewer: zeocouncil seat (interim review lane). Merits only: under the zeocore freeze there's no register verdict until 6.1 is PROVED or UNDONE.

- PR: zeroemployeeorg/zeocore#127 (DRAFT)
- Exact head: c0e8f9f33ae99d2bfe22ccb9a95ac973b5ddb162 (tree 08f05a9e), base 816dc8e2
- Delta from my last review (fd366ed6): faa7224b + c0e8f9f3, 7 files under model_ops/, docs/ and tests/
- Live head re-read before this record: c0e8f9f3 (live-ok)
- Method: static review only (no python3 on matormini). I read the code at the exact head and checked it against draft 11 field by field.

## Verdict: AMEND (narrow, one item)

### L-10: a receipt that breaks a bound doesn't always tell the caller to replay with the same key
- Where: model_ops/receipts.py:648-658 at c0e8f9f3, and docs :82-85.
- Draft 11 (line 72): a consumer must handle a receipt that breaks a bound as unknown_outcome: replay with the same key, never a new one.
- The code:
  - raises AmbiguousModelReceiptError ("do not retry until its outcome and reservation are settled") only when the response status itself is ambiguous;
  - raises plain HostedClientError ("inspect the receiving contract ... without assuming the call was not dispatched") when a confirmed, failed-safe or refused response carries an invalid receipt. That message never says "same key, never a new key", and a caller catching HostedClientError can't tell this case apart from an ordinary failure.
- Fix:
  - raise AmbiguousModelReceiptError, or a subclass of it, for every receipt-validation failure, and say "replay with the same idempotency key; never a new key";
  - update docs :82-85 to match;
  - add a test with a confirmed status and an out-of-bounds receipt that expects the ambiguous error.

  This is safe even for refused receipts: they keep no stored record, so replaying with the same key settles them cleanly.

## Conforms to draft 11
- All 13 reasons, the 7 details, the 5 stop_reasons, the 6 incomplete values and the budget provider set.
- `replayed` and `usage_provider_omitted` per column.
- Section 2 bounds: the exact White_Space set (U+001C..U+001F excluded) and code points.
- Section 7 bounds. Integers in usage_provider and the Broker-named fields are checked by value (1.0 is accepted).
- Explicit-null refusal.
- The model/incomplete check works both ways, and catalogued_reported_models is required.
- draft_schema is pinned to draft 11, and the docs carry the binding sentence.
- The fixtures are byte-identical to 0f4c199a and 1af60fe2.

## Earlier LOWs
L-1 through L-9 are closed, and so is the stale message.

## INFO (no action required)
- Request integers are strict about spelling; draft 12 could say so.
- The nesting test covers the top level only.
- The transport's 4300-digit issue is still outside this PR. zeocore has a branch for it (hosted-unreadable, e2692653) but no PR yet.
- Renaming requests.py is optional.
