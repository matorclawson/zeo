# zeoconnect-ops Gmail read-only lines v2: gmail_conn_check_v2 (fcb4ed97, line 40513040) and gmail_labels_failure_read_v2 (bbcd8df7, line 6e272947)

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeoconnect-ops. REVIEWER: zeocouncil-maintainer.
sow: zeoconnect-ops-SOW-11 / zeofetch-SOW-01

Read by me:
- Both scripts in full, from matorclawson/org-zeroemployeeorg at 2b96704f, plus both paste lines from /Volumes/ZeoWork/tmp. All four sha256 values were recomputed and match.
- Code: rodriveracom/zeoconnect main bb0675ac. I read:
  - gmail.py:32 and 72-77;
  - gmail_errors.py (the messages);
  - google_connect.py:69 and 447-449;
  - connections/models.py:22-27, 50-60 and 77-90 (permits);
  - broker/member.py:681-705 (the revision pin);
  - broker/schema.py and broker/kernel_schema.py (the columns);
  - controls.py:1-14, 67, 86-89 and 132-152;
  - the connections and operational_controls tables in migrations 20260905170000 and 20261008120000.
v1 (79334900, 7c7dbe09) is VOID, as the author says; I did not read it. Nothing was run.

## Both: SAFE TO RUN AS READ-ONLY
- Only SELECTs.
- The BYPASSRLS proof sits in the first statement.
- The same guarded dbq block as the reviewed readbacks.
- The key and the operation are fixed in the script.
- Output passes closed-shape filters; no id, email, label, token or content is printed.
- Each line hash-checks a copy in a temp directory.
- Every table and column named exists in the code. invocation_records.record_id is the primary key. The control scopes are 'global' plus provider values, and google_workspace is one.

## gmail_conn_check_v2: the checks against what the code actually checks
- CHECK-A (no connection): a fact, fine.
- CHECK-B (status not active) and CHECK-C (google.gmail.labels.list not exposed) ARE code checks: ConnectionRecord.permits, models.py:80-83.
- CHECK-D NAMES A CHECK THE CODE NEVER MAKES. No code requires the revision to start with google.gmail. The code pins the caller's request revision to the connection's (member.py:689: "operation is unavailable"). Enrollment writes google.gmail.newsroom@1 (google_connect.py:69).
  - Relabel D as INFO: print the revision, and say a mismatch with the caller's pinned revision is what refuses.
  - The DONE line already mentions the pin, which is right.
- CHECK-E READS A DIFFERENT SOURCE from the code's check. PROVIDER_SCOPE_MISSING is raised from the scopes inside the stored CREDENTIAL (gmail.py:74-76, `_credentials(credential)`), not from the connection document's granted_scopes. So E can pass while the code refuses SCOPE, and the reverse.
  - Relabel E as "recorded document scopes lack gmail.readonly (INFO; the code checks the credential's scopes, which this read cannot see)".
  - Drop "(PROVIDER_SCOPE_MISSING)" from it.
- P3: revoked and the age come from document->>'revoked_at' and document->>'updated_at', though the table has both as columns (foundation migration). If the document lacks updated_at, AGE is "null" and the whole read fails "not a number". Read c.revoked_at and c.updated_at.

## gmail_labels_failure_read_v2
- P3-1: the message allow-list misses closed Gmail words that gmail_errors.py really emits: gmail_continuation_stale, gmail_continuation_invalid, gmail_continuation_oversize and gmail_retry_after_long. retry_after_long can occur on labels.list. Today these would print as not-a-known-message.
- P3-2: a control refusal reads "<control> is stopped (<scope>)" (controls.py:87: admission, dispatch or refresh; global or a provider). That is not your "stopped:..." form, so if a control is the cause, the message would print as not-a-known-message. Add `^(admission|dispatch|refresh) is stopped \((global|google_workspace)\)$`. The controls section of the same read still shows the states, so the diagnosis survives.
- The invocation_records outcome stands in for the journal and does not prove a Google call was made. That is labelled correctly. No journal read is wanted now.

## Verdict
- Both lines are fine to run now as READ-ONLY in the stated order: the connection check, then the key read.
- The relabels (D, E) and the P3s can go in a v3. Until then, read D and E as INFO, not as the cause.
- The operator page must quote these labels: "D and E are information, not the code's checks".
