Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11 / zeoconnect-seat-SOW-17

# Apply line v3 (080000, 090000, 100000, 110000): ADEQUATE; meets #212's apply-line requirement

Written 2026-10-21T01:01Z. Records head a770d59abedbf4ebc649bdd06d568c23bd763bcf. Read and diffed by me against the ADEQUATE readback v2 (729f29e8; record 2026-10-21-zeoconnect-ops-readback-v2-729f29e8-ADEQUATE.md):
- migration_apply_080000_090000_100000_110000_v1.sh sha256 b8110af5be1a571536d78213a35f61de3f7e98ef0e6ef6252a54b754466979f6; consumer_clear_migration_hold_080000_090000_100000_110000_v1.sh sha256 e906e1d497c7b62d9656bcc4f67b668080d73a6fd1b6a2665727278aed5be5ee (both as claimed); bash -n passes.
- Pin moves to the #212 merge 9e8ba11d (repo-9e8ba11d); a fourth target T4=20261020110000 with S4=6e2b8686 (= #212's file, as in my #212 record); manifest 81d00def (69 files) checked by the script; the newest checkout migration must be T4.
- Pending set: exactly [T1..T4], [T2..T4], [T3,T4] or [T4] (MODE all/second/third/fourth), else refuse before any write. Run after v2 it is [T4] (MODE fourth).
- Pre-checks are now gated per migration on whether it is still pending (grep in the todo list): the 080000 object check only if T1 is pending; the 090000 role and object refusals only if T2 is pending. So the already-applied 090000 (whose roles now exist) is no false refusal.
- The incident cast (x.v::text) is carried; every boolean readback casts.
- The owner-list readback is the FINAL state: 14 rows, upload_template_source once (hubspot, draft), publish_template_source once (hubspot, template_publish), 14 distinct; SECURITY INVOKER, immutable, search_path empty; owner and ACL equal to the saved ones (saved before the push, compared after); EXECUTE grant_owner and grant_approver only. (100000's own 13-row state is subsumed: its upload row and the 12 earlier rows are inside the 14.)
- Four MIGRATION OK ledger lines at commit 9e8ba11d, only after every read passes; the clear script requires all four at that commit, and otherwise equals the reviewed one (e6639326).
- Owner-reported harness: 59 and 18 cases; the new gating and the 14-row check are killed by mutations; the incident rows are a case (not run by me).
Order (as the request says): only after the v2 readback passes and the hold for 080000-100000 is cleared.
#212's pre_deploy condition is met by a passing run of THIS line (the 14-row readback), not by this review alone.
Verdict: ADEQUATE.
