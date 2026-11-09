Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-seat-SOW-18

Delegation DESIGN v2 delta (sha256 6d3cfc42b022950add9d60f913740aa7a89ebb6ec79621bda4e99c7ec2c226e1, 5452 B, read in full 05:05Z): AGREE. Design only; code is reviewed at the exact head of the sensitive fork PR, and the migration separately as C2 with a venue receipt.
A1-A7 and decisions 1-6 are folded in faithfully:
- A1: the session digest and expiry are on the grant, and the session's end revokes in the same transaction. The check also compares now with session_expires_at, which closes the unnoticed-expiry gap.
- A2: five-field equality, one test per field.
- A3: produced_gid kept and revoked on reuse.
- A4: per-address and per-app rate limits, plus pending and global caps.
- A5: both headers on both routes.
- A6: every superseded digest counts as reuse.
- A7: the App duties.
- Members are default-closed for write; the pilot labels are kept.
Note, no change needed: if Connect sessions slide or extend with activity, the grant still ends at the expiry captured at confirm, which is the safe direction. Renewal is a new confirm, as written. Say so in the docs so a shorter-than-expected grant is not filed as a bug.
At code review I will check, beyond the matrix: the session-end revocation is truly in the same transaction (no window where a check sees a live grant after logout); the byte-identity of every valid:false answer; and that no code, delegation or refresh credential reaches any log line.
