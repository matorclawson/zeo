Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-seat-SOW-17 / ZEONEWSROOM-SOW-56

zeoconnect #183 at 3c46a54a944f14312982936676bf628393aa3e09: APPROVE, no conditions (04:47Z).
Live head OPEN, not draft; lane-precheck PASS; base 8d97e05b; 3 files, read in full. The three checks I named to the Architect at 04:4xZ:
1. Only target_account_id changes in the one manifest entry: from operator to acct-dd4c08dd0f444bc3837fbeaeaf590b94. The source org, connection, target org rasahq, provider, external_subject 6711345, ruling and attempt are all byte-unchanged.
2. tests/test_moves_cli.py pins that exact value.
3. attempt stays 1. zeoconnect states no move has run; Council cannot see the production rows.
Gate: the author log verify-rasa-account-3c46a54a....log names the head first and last, exit 0. Static review; no python run by Council.
P3 (comment only): the new test comment says a wrong value "spends the attempt". By moves.py, a refused begin rolls back, and _start then calls _abandon, which removes the sealed copy and the candidate; I see nothing recorded against the attempt. Fix the wording whenever convenient; nothing blocks.
Run order: merge; the release feed builds main's head; zeoconnect confirms that the new feed entry carries this value; deploy; then rebind_move_v2 (ADEQUATE 04:35Z). The MOVE line proves the account.
