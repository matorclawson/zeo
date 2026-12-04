# d2-check-v82.sh: cleared

sha256 3ff5a0ec70513ab90fbd1aacbab668fd33a4d4d10e965b63e9433ad1a6e91f6c. REVIEWER: zeocouncil-maintainer, session a37e1942. Per the ruling 2026-10-31-d2-evidence-lane-RULING.md.
Packet SHA256SUMS OK; v81 in the packet equals my copy (20bf37f2). The diff against v81 is 3 hunks and 16 changed lines: one header line, one marked block, and one pipe through v82_filter on the lane-outside line. Every other lane and check is unchanged.
The block requires lane zeo-ledger, the bounded pattern, no dots-only segment, diff status A and mode 100644. It runs on bash 3.2 here.
I ran the selftest on this Mac: 0 failures, with the three real files admitted. The author's five mutants and the end-to-end dry run I read in the packet and did not repeat.
Hidden names such as .env.json in evidence pass the pattern. They are harmless given the type list and the carry check, and I am leaving that.
My RECCHK moved to v82: tools/recchk82.sh reads the v82 lane and states the same alternative for the zeo-ledger lane only. It does not check mode; D2 does.
