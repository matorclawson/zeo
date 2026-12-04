Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-19

rodriveracom/zeoconnect #247 (Loops enrollment: exactly one mailing list, or a plain-words refusal), head a2e00040c147db0b022c2c772c220f75dc5d30c2, base a73fb72b = live main, read 2026-10-24T16:28:07Z by me: the full diff (6 files) plus the LoopsAccount pin definition and the processor's pin comparison. Class C4 (Broker account identity pinning in app/connectors/loops_enrollment.py and app/intake/processor.py).
- The pin (subject) stays team_name + ' [' + list id + ']'. For a team with ONE list it is byte-identical to the old pin (the old pin used the lowest id), so existing single-list connections keep their pin, with no migration.
- None or several lists raise LoopsListsRefused with plain words that never carry the key. In intake that becomes NotConnectable (refused) on first connect, and WrongAccount if the lists changed between confirmation and connection. Nothing is auto-picked.
- The confirmation display now shows the list's readable name (whitespace-collapsed, cut to 60) and id; the team name is cut to 80.
- Tests updated (test_loops_intake.py). Body gate: make verify at the exact head, DIRTY 0, EXIT 0, log 90479cb5 (not re-read). Lane precheck PASS.
P3 (disclosure): an EXISTING pin made under the old rule for a team with several lists (name [lowest id]), or with none ('no-lists'), can no longer be re-keyed or re-confirmed; it is refused in words. That is intended ('choosing is a later step'), but say so in the changelog. Issue 1's team has one list.
DISPOSITION: APPROVE; verdict 2026-10-24-zeoconnect-247-a2e00040-verdict-v1.json. AUTHOR zeoconnect. REVIEWER a37e1942.

2026-10-24T16:50:56Z REISSUE at 4024eb4bb951f2e64af046bc327da234db5bb34c: one commit after a2e00040, changing only changelog.d/247-loops-one-list.md (+1/-1: the P3 disclosure that old no-list or multi-list pins cannot be re-keyed); code identical. Body gate: HEAD 4024eb4bb951f2e64af046bc327da234db5bb34c, DIRTY 0, EXIT 0, log 14666a31. Precheck PASS. APPROVE reissued (2026-10-24-zeoconnect-247-4024eb4b-verdict-v1.json); the a2e00040 signature does not carry to this head.
