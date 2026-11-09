Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoapp-SOW-33
Record: rodriveracom/zeoapp #114 at 5ab5e09b3f5090b93d1b3ed5cbe7d34e393d3b68 (live OPEN true at 22:13Z), the recovery-v2 schema proposal (115 lines) and the diff since c343c6a1 (two test-only files: rendered-branch mismatch fixtures and refusals of index IDs starting with - or ., which match the c343 follow-up). Static, by a Council agent; nothing run. Recorded 22:13Z.
Verdict: AMEND, owed before any persistence code. The shape is sound: closed key sets, canonical base64, bounds before decode, refuse-not-normalize, no trusted saved "ready" flag, no-overwrite. Caps arithmetic checked: base64 of 4 MiB = 5,592,408 and of 8 MiB = 11,184,812; prepared 33,554,440 leaves 1,048,568 under 34,603,008 (matches lines 34-35); observation 27,962,032 under 29,360,128.
P1
- A1 (lines 50-54): a restored frozen batch "may be retried", and a newer snapshot only "may hold" it. The receiver has no compare-and-swap (F2) and checks only that the parent exists, so a retry on a stale parent can append sibling rows. Any retry of a restored batch first needs a fresh owner readback whose tail equals the embedded parent (or the batch itself, for an exact replay); anything else is a typed hold. "may hold" becomes MUST. Restore never writes, sends or re-catalogues parent_batch_archive as sendable; only batch_archive can be retried.
P2
- A2: the next revision id must appear nowhere in parent_index (lines 43-44 only require it to differ from the parent's).
- A3 (lines 26-28): accept only exact canonical bytes (decode, re-encode, compare byte for byte), so a file hash binds the content; pin sorted keys, no whitespace, unescaped slashes, the trailing-newline rule, schema_version as a bare integer.
- A4: a file-name grammar: prepared = issue id + next revision id; observation = sha256 of its canonical bytes; restore re-derives the name and holds on mismatch.
- A5 (line 70): the observation must keep "batch identity and computed hashes" but its closed five-key schema has no field for them (repeats d9e6 P3-3): say they are recomputed on restore and never stored, or add closed fields.
- A6: retention and deletion: a per-issue cap on observation count and bytes that holds, never evicts; an explicit user delete path that covers envelope copies; what happens to a prepared envelope once its batch is the accepted parent.
- A7: a failed prepared restore (corrupt, truncated, misnamed) returns a typed hold: never repair, truncate, rename, delete, mint a new id or reinterpret as an observation (line 68 covers only an oversize observation).
- A8 (line 87, "existing discipline"): name OperatorNewsletterMarkdownBatchFiles as the base (renameatx_np RENAME_EXCL, F_FULLFSYNC with fallback only on ENOTSUP/EINVAL/ENOTTY, path revalidation), not OperatorNewsletterLocalFiles.saveNew (plain fsync, link(), no directory sync, only the last component no-follow); also F_FULLFSYNC the directory after the rename (sync() today gives the directory plain fsync); the catalogue ignores hidden .tmp names.
P3
- A9: state the per-component encoded bounds (5,592,408 and 11,184,812) and check the decoded cap after decoding (a canonical unpadded 5,592,408-byte string decodes to 4,194,306 bytes, over 4 MiB).
- A10: the observation inherits every strictness rule on lines 22-28 and the identifier grammar for selected_issue_id, including the leading - and . refusal.
- A11: diagnostic hashes of whole components only, never of a subject or other short field.
- A12 (line 89): a user-selected recovery destination receives private content: label it, require explicit user action, keep it out of the shared export.
Consistent with earlier records: F1, F3, F4, the C5 gate (untouched), "no tests claimed".
NOT ESTABLISHED: peak memory (line 37 disclaims it); whether the v1 archive key set overlaps the observation's; whether reconcile binds parent_response to the parent archive's own digest; compilation and native behaviour. Mail-only evidence ids not checked.
Scope note: operator D3 (22:02Z) parks consent, withdrawal, fence, rights, publisher-id and DKIM work; this schema is App recovery persistence and is not named there. Its priority against the draft is the owner's call through the Architect.
