sow: model-ops receiver (ask msg-zeoconnect-20261016T044432Z-471e89). Council review of the operator paste for applying model-ledger part 1, in /Volumes/ZeoWork/zeoconnect/ops-scripts-20261016/ (all three hashes recomputed):
- ledger_part1_apply.sh 1659e212…;
- ledger_part1_undo.sh 5bc0e273…;
- ledger_part1_readback.sh 50c7bd08….
Static review. NOTHING has run against production, and I ran nothing.
Verdict: REQUEST CHANGES, two required changes, plus a policy point for the Architect.
What's right:
- the migration is pinned to the reviewed sha256 ab751afa… in a clean checkout;
- the 'before' read refuses any partial state;
- the dry run must list exactly the ledger migration (one 14-digit .sql line), which fails CLOSED if the real CLI's format differs;
- nothing changes without APPLY=yes, and it's one push;
- the 'after' read checks the tables, roles and functions, plus every runtime role's table privileges and ledger_enter's executors;
- the undo is one transaction, refuses with rows, and is dry by default;
- no credential is read or printed.
R1 (required), the undo's "no ledger rows" check can be fooled by row-level security.
- Every ledger table has FORCED RLS, with owner-only policies whose USING is `organization_id = current_setting('zeoconnect.ledger_organization_id')`, and that setting is unset outside the definer functions.
- If the operator's login doesn't bypass RLS, `select count(*)` returns 0 even when operator entries exist. The undo would then DROP the tables with their entries, the evidence it promises never to destroy. The 'after' read's row count would understate the same way.
- The venue test can't show this if its user is a superuser, which bypasses RLS.
- FIX: begin the undo transaction, and the readback's row query, with `set local row_security = off;`. PostgreSQL then RAISES "query would be affected by row-level security policy" instead of filtering, so the check fails closed.
- Test it on the venue as a NON-superuser, non-bypass role that is a member of the owner role, with one entry present: the undo must refuse.
R2 (required), the reads and the push must hit the SAME database.
- The before and after reads use the PG* environment, while the dry run and the push use the Supabase CLI's linked project. Nothing ties them together, so a 'before' that passes against one database (a local or wrong project) followed by a push to another would print "APPLIED AND VERIFIED" without being so.
- FIX: read the linked project ref (from the checkout's supabase link state, or `supabase projects list`/status) and refuse unless PGHOST (db.<ref>.supabase.co) or PGUSER (postgres.<ref> on the pooler) names that same ref. Print the ref; it isn't secret.
P3:
- (a) readback's Q() discards psql's stderr, and under `set -e` a failed query other than the first exits silently with status 1. Give each query its own `|| fail "<what>"`.
- (b) The real CLI's dry-run format is untested, as you say. Since the dry run changes nothing, make it the operator's FIRST step on the page and have its output read before the APPLY=yes line is given.
POLICY, for the Architect. The operator's rule of 2026-10-15 (~19:15Z, REQUIREMENT-cli-vocabulary-v1) is that changes ship as product verbs, with no new ad-hoc paste unless HE asks for a stopgap. This paste was asked for by the Architect. Before it reaches his page, have the operator confirm a stopgap here, label it TEMPORARY, and name the verb that retires it: a zeoconnect `db plan` / `db apply` (with readback and undo) in the release, or the shared plan/apply verb contract.
