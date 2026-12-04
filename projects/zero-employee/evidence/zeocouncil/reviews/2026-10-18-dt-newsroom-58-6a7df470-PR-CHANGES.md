sow: ZEONEWSROOM-SOW-56 rev d PR 1 of 3 (ask msg-zeonewsroom-20261018T172104Z-4d1d3f; C4 approval and send-permission ledger). Council exact-head review of rodriveracom/dt-newsroom#58 at 6a7df470c4b163a7eba5f92e45307f4b4f6935d7. Base 1ed105cf = main tip, 0 behind; 8 files (API = git), +1775/-9; 3 commits with line 1 'sow: ZEONEWSROOM-SOW-56'. Precheck PASS. Stdlib only; no network or secrets. The evidence binds the head (BINDINGS.txt, logs head-first): 1507 passed; mutations ledger 116, transport 14, waiver 19, sender 99, caller 72, all assertion kills. Static; agent-assisted. Verdict id zc-dnr58-6a7d-v1.
VERDICT: CHANGES (three P2s). Correct and tested: the flock is held across replay, build, write and fsync; O_APPEND; a partial last line refuses; the canonical byte comparison (duplicate keys, CRLF, NaN, non-UTF-8, BOM); genesis plus seq plus prev chaining; hex blob names. The write-side transitions are closed. The #57 P3s are done (the sentinel also patches pairing.__init__; bindings).
P2-1 REPLAY CHECKS THE CHAIN, NOT THE TRANSITION TABLE (issue_ledger.py:209-231, _apply :111-131). Replay checks object, seq, prev, event-in-EVENTS and canonical bytes, then _apply only catches KeyError, TypeError and AttributeError, so EVERY build() guard is skipped on replay. A well-formed tail line chains and changes state:
(a) 'approved' for a stale version 1 after a v2 void, after which permit_send(v1) succeeds;
(b) a second version_created v1 overwrites an approved digest;
(c) send_permitted with no proof or a mismatched readback;
(d) events after 'sent', unknown or missing fields, string, float or bool versions.
The PR body's 'strict replay refuses a line that does not fit the state' holds only for crashes. FIX: replay runs each line through the SAME guards plus a CLOSED per-event schema (exact keys and types; version == latest+1; nothing after sent; the approve, permit, void and proof preconditions with digest equalities), with a mutant per guard. PR 2 writes lines and PR 3 trusts the replayed state, so this is needed now.
P2-2 'SEND NEEDS A PROOF' MEANS A WELL-FORMED STRING (attach_proof :423-459). waiver_record_id accepts any _REF ('x'), and access_receipt_id any reference; neither is verified (the repo already ships hubspot_waiver_records' verifier). For origin=hubspot_edit the ledger is the only proof gate before permit_send. approve records actor and source_ref as free strings (the caller's claim, not proof of operator consent). FIX: verify the waiver and receipt through an injected verifier here, OR state both as caller duties in the docstring and make them a binding condition for PR 3.
P2-3 A REAL SEND CAN BECOME UNRECORDABLE (record_sent :561-585 refuses not_permitted). Race: permit v1, a HubSpot edit, the operator clicks send, a reconcile creates v2 (voiding), then record_sent refuses, the send is never recorded, and the issue looks unsent (a double-send risk). The click is manual, so the ledger can't prevent a send, only record one. FIX: ALWAYS accept a sent observation (record permitted-or-not, the approved version at that moment, match), and refuse only a second 'sent'.
P3:
1. Tail deletion reopens a sent issue or restores a voided approval. Binding for PR 3: anchor a checkpoint after every approve, void, permit and sent, and the sender verifies it before acting ('no anchor' = not ready).
2. The issue id isn't in the chain (a ledger copied to another issue replays clean); bind it in line 1.
3. wire_digest isn't compared to the recomputed digest for origin=redraft.
4. Non-LedgerError escapes: lone surrogate (UnicodeEncodeError), RecursionError, parent=True.
5. The blob temp is O_TRUNC, not O_EXCL ('written exclusively'); no directory fsync after the blob link or ledger create; F_FULLFSYNC on macOS.
6. Readers lack LOCK_SH (spurious chain errors); a single read may truncate silently, so loop to EOF; document crash recovery.
7. No write-side size cap vs MAX_LEDGER_BYTES.
8. 'at' isn't checked (say seq alone orders).
9. permit_send ignores failing checks; confirm intended.
10. A stale mutation-script header; unreachable 'escape helper' label; logs lack the first failure line.
11. BINDINGS omit tests/conftest.py.
Missing mutants: the _ref guards in add_feedback, approve, void, permit and record; _open in permit_send; the _HEX64 and _REF patterns; the isinstance guards (:298, :328-330, :397-399); FileNotFoundError, then [] in _read_lines.
NOT VERIFIED: re-runs (static); SOW-56 rev d text (a local branch).
