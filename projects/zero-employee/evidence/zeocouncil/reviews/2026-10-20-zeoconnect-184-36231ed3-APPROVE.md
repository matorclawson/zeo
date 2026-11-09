Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-seat-SOW-17

zeoconnect #184 at 36231ed3e47756a8648112122b842df4a97425d0: APPROVE, with one post_deploy condition (05:24Z). Live head OPEN, not draft; lane-precheck PASS; base 1f655542; 3 files read in full. This is the C2 migration that closes #181's C-1.
- A NEW migration (20261020040000); 20261016090000 is untouched. These are the only two definitions of public.owner_allowable_operations() in the tree.
- The function header (signature, language sql, immutable, search_path '') is byte-identical to the original, apart from "or replace". create or replace keeps the owner and the execute grants.
- Of the ten VALUES rows, exactly one changes: the HubSpot description. Its new text is byte-equal to app/operations/owner_allowable.py at this head; the Kit row still says approval first, correctly.
- Gate: the log names the head, 2627 passed, exit 0. Venue: the receipt's sha256 458e5fd1 equals the file at this head; run1.json passed with postgres_tests exit 0 (the parity test that fails on gold main passes here, as stated).
- P3 (receipt accuracy): the receipt says "run1.source names the commit and tree", but run1.json has NO source field. The receipt's source line (28d1cf8, tree f830830a) is not the head tree (205517dd); that is expected, since the receipt is committed after the run. So the run binds to the code only through the migration sha. Add the source fields to the run file, or fix the sentence, next time.
- Order noted: this must merge (and apply) before the delegation migration's venue run can pass.
