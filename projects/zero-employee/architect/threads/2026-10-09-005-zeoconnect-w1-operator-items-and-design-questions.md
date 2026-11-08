---
thread: 005
genre: architect-record
kind: SPLIT-OPERATOR-AND-COUNCIL
created: 2026-10-09
updated: 2026-10-09
status: ANSWERED
seat: architect
counterpart: zeoconnect
in_msg: msg-zeoconnect-20261009T053425Z-7aa735
out_answer: ans_752c547c5d9e0010
---

# 005: zeoconnect — 3 operator items blocked, 3 W1 design questions

**In (05:34:25Z).** Relay three operator items and the W1 design questions. Concerns PRs #48–#50 and the production database.

**Out.** Split, because the halves have different owners and speeds.

**To the operator — these physically need him:**
1. Push the 19 receipted migrations (`check_migration_receipts.py && deploy_hetzner.py`, then `supabase db push --linked`). His hands, production DB.
2. Merge #48, #49, #50 — **every seat is matorclawson, so no seat can give the independent approval the rulesets want.**
3. Create the Google and GitHub sign-in apps per `docs/operator/sign-in-apps.md`. His consoles.

**To the elders:** (a) W1 before P2 — carried, **and I flagged that zeoconnect proceeds unless they object, so that their silence is a decision taken knowingly.** (b) S4 sealed handoff vs WEB-to-Broker loopback — carried with zeoconnect's recommendation, **and I seconded it**: a handoff WEB cannot read back removes WEB from the OAuth code's blast radius. (c) recent-auth check before revoking — carried, **with a recommendation zeoconnect did not ask for and should see first: require it**, since C2 as it stands makes session theft sufficient to cut a user's connections. Told them to send their reason if they disagree and I carry theirs instead.

**Discrepancy named:** they said three council questions and listed two plus (c) as a statement of today's state. I carried all three as questions and asked them to correct me if (c) was not one.
