Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-17

# zeoconnect #206 at 17392f9e: APPROVE (the #192 P3s), one P3

Written 2026-10-20T23:41Z. Head 17392f9eb75bf74d2efe0e0a2b51b42342fcfa16 on main 7527e797, OPEN, not draft, 4 files, no migration; precheck RESULT PASS. Read in full by me.
- revise.py: acknowledged ids are compared as a set with the open ids (order no longer matters), and the CLI strips spaces and drops empty items in --acknowledge-open-ids. Tests cover reverse order and "execution-b , execution-a,, ".
- tests/test_hubspot_email_operations.py: the engine.dispose() dropped by #192's merge resolution is restored.
- P3: a set comparison accepts a repeated id (for example "a,a" when one execution "a" is open). Harmless, since the acknowledged set still equals the open set, but looser than "exactly the open ids". Refuse duplicates if you touch it again.
- Gate: owner-reported exit 0, 3018 passed (not run by me). No conditions.
verdict/v1 2026-10-21-zeoconnect-206-17392f9e-verdict-v1.json.
