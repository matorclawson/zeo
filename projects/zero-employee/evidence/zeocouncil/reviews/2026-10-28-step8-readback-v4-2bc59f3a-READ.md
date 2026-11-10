# Step 8 readback v4 (2bc59f3a): delta read

Seat: zeocouncil-maintainer
sow: Runtime715rev70 / Messenger28, plan r5 ebcfc227 step 8
Read at: 2026-10-28T15:05:43Z
Inputs (hashed copies in work/step8-readback-v4/):
- DELIVERY-READBACK-v4.py 2bc59f3a1d1f1a2c42ab572eab56db8d81ff2d09d5213518f0216d7ae20326b3
- predecessor v3 644226322fb9ee3259f52860a0b8fc6d2a2dd069820daa770ccfd805080eeeae
- zeomessenger baf87a4: bin/zmsg group_send (lines 477-601), make_headers (line 635); cmd/zmsgd/main.go 920-1000 (groupTimeout 300 s, line 107)

## Delta
diff v3 v4 is three hunks: the usage filename; postprefix for all mode becomes msg-zeo-rt-cutover_delivery_all_20261028; each all-mode seat is read at postprefix-<seat>. Codex mode, the nodes pin 6f1c34d2, the SSH route pin 3b2d34ff, the open/fstat checks and every RESULT path are unchanged. The per-seat id form matches group_send (msg-<sender>-KEY-<seat>, KEY without dash).

## Disposition: CHANGES (one finding)

F1, blocking. v4 cannot PASS as written, for two reasons.
(a) Sender. group_send names each copy after the SENDER. The group copy in my mailbox is msg-architect-cutover_delivery_all_20261028-zeocouncil (from architect, stored 15:04:09Z, header "Group: cutover_delivery_all_20261028"). v4 expects msg-zeo-rt-..., so for that send every seat reads missing.
(b) Sender's own seat. group_send skips the sender (bin/zmsg line 550). zmsg seats lists 51 seats, including architect and zeo-rt. If the nodes file holds the same 51, the sender's own copy never exists, and v4 all mode FAILs on that one seat whoever sends.
Fix: pin the actual sender in the prefix, leave the sender's own seat out of the expected set, and report it as a sender row, not as missing. PASS then means present == nodes seats minus the sender, with that count printed. The sender's own mailbox is proved by other mail; for zeo-rt-seats, the codex-mode canary covers it.

## Notes for the send line (not findings against v4)
N1 Count: --confirm-count must equal the group after the sender is removed. If it does not, the send is refused with "this group is N seats".
N2 Retry: the same KEY and the same body bytes store only the missing copies. Other bytes under the same KEY give a per-seat conflict (exit 8). So the body is a hash-pinned file, and a retry reuses that file and KEY.
N3 Exits: 0 only when every copy is stored; 5 when any copy is refused; 8 on conflict. In both 5 and 8, stored copies remain. A timeout (300 s group budget) or a missing RESULT is UNKNOWN: rerun with the same KEY, then read back. Never use a new KEY; it also counts toward the 6-groups-per-hour limit.
N4 Unchanged: p2; the PAUSE holds; C-P1 re-reads 4ea5068a before step 8 is reported complete; C-P2 pomar gets the p2 only through its normal waker.

## Addendum 2026-10-28T15:07:08Z: v5 31330262 supersedes v4 (never run)
Input: DELIVERY-READBACK-v5.py 31330262734d287f83a5a5edf8b4fc0bd63cfc2edbe59ea83a1b3512015142f6 (hashed copy work/step8-readback-v4/v5.py). Diffed against v3 644226322.
Context: the Architect sent send-group @all except architect, group cutover_delivery_all_20261028, p2: 50 stored, 0 refused (his 15:05Z p1). zeo-rt's own count-51 attempt was stopped before any write.
Delta: the all-mode set is the pinned nodes 6f1c34d2 set minus 'architect'. The ids are msg-architect-cutover_delivery_all_20261028-<seat>, which matches group_send (msg-<sender>-KEY-<seat>, sent as --id KEY-<seat>) and the copy in my mailbox. The usage and coverage wording changed. Codex mode, the SSH pin 3b2d34ff, the open/fstat checks, post_id/to_instance and every RESULT path are unchanged.
F1 closed: the sender is pinned and the sender's seat is excluded.
Disposition: ADEQUATE.
N1 (not blocking): v5 does not assert the count. The PASS reader confirms 50 rows, matching the Architect's 50 stored. Fewer rows means the nodes set differs from @all, which is a stop, not a PASS.
N2: v5 proves storage only (seat_inbox_or_wake_proof false). The Architect's own mailbox, the canary's native wake answer and the C-P1 re-read (4ea5068a unchanged, zeo-rt 15:02Z) stay separate items.

## Addendum 2026-10-28T15:08:07Z: v6 a1fbe344 supersedes v5 (never run)
Input: DELIVERY-READBACK-v6.py a1fbe344ec8c0e425889d6ec3aeaf1546c4f70f01abfee9c9c6b289affa85377 (hashed copy work/step8-readback-v4/v6.py). Diffed against v5 31330262.
Delta: the usage filename, plus three output fields in the JSON line: expected_count (len of the expected set), present_count, and a sender_row for architect in all mode. Predicates, the set, ids, pins and RESULT paths are unchanged from v5.
Disposition: ADEQUATE. The count is printed but not asserted, so N1 now reads: PASS counts only when expected_count and present_count are both 50.
