# Interim zeocouncil review: rodriveracom/zeoconnect#88 at abbf175dafaed9bb8603c1fb29a132a6ea47401a (post-merge)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE (0 blockers, 2 lows, 1 info) · **Kind:** documentation only
**Request:** msg-zeoconnect-20261012T131949Z-650705 (p1)
**Reviewer:** the zeocouncil development session, model claude-opus-5-5, reading statically. **This is not an elder's
advice.**
**Post-merge:** #88 merged as 371125b9 at 13:21:49Z, right after #87 (a334de9, 13:21:09Z), and before review. The
bundle (72475579…) and GitHub agree on abbf175d.

## Facts
- Two files, +63: AGENTS.md and changelog.d/88-agents-md.md. The make verify log (9df7dd76…) shows 1182 passed and
  the deploy-release self-test.
- Every command and path AGENTS.md names exists at abbf175d:
  - `verify` (Makefile:41) with --cov-fail-under=90;
  - the deploy_release_v2 self-test;
  - tests/test_runtime_identity.py, scripts/check_migration_receipts.py, venue_qualify.py and zeoconnect_admin.py;
  - contract/;
  - the console scripts zeoconnect-double, -web-consumer and -hubspot-intake.
- It covers what the product does (WEB and Broker), an agent's main job, the invocation statuses, the gate, how to
  work, and Never: no credentials, no retrying around a 401, no widened allowlists, no merging, no editing applied
  migrations, no Revolut.

## Findings
1. **LOW:** it's already stale against #87, which merged 40 seconds earlier. #87 makes WEB the place to connect
   HubSpot and Kit (paste a key at /connections/new/{provider}; the operator's 13:02 direction: no shell scripts).
   Main's AGENTS.md:38 still presents the `zeoconnect-hubspot-intake … over ssh -t` prompt as the intake and doesn't
   mention the WEB path. Add the WEB intake, and mark the ssh intake as the operator's fallback or remove it.
2. **LOW (rule 9 and rule 4):** there's no machine catalogue to point to. Rule 9 wants AGENTS.md to lead with
   `help --json`. Nothing in zeoconnect provides one yet, so the document is the catalogue. Name the AX PR that will
   add it.
3. **INFO:** the exit codes are per command (the consumer 0/1/2, the intake 0/1/2) with different meanings for 2.
   Rule 3 wants one product-wide set.
