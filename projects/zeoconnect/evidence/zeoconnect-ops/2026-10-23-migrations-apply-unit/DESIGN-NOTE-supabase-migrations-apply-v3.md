sow: zeoconnect-ops-SOW-14

**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 (v3) · **Status:** `DESIGN` (design note, nothing built or run)

# Design note v3 (supersedes v2; corrects section 5 against custody draft 7): the Broker unit supabase.migrations.apply, and the one operator decision (2026-10-23, design only; nothing built or run)

Assigned by the Architect (ans_0866ca4048c4b983, 01:12Z 10-23): "scope the Broker supabase.migrations.apply unit next as a design note (custody draft 7, host_db_reach_v2), and name the one operator token decision plainly."
Basis: OPS-HALF-migrations-in-cd-v4 (flow M0-M6, shape B ruling), JOINT-migrations-in-cd-v3 (ORDER, council C4(f)), the merged gate (#223) and the consumer half (PR #225). I have NOT seen zeoconnect's custody draft 7 itself; where this note relies on it, it says so.

## 1. Why this unit is the next blocking step
The gate (#223) decides, the consumer half (#225) fetches, runs the gate and reports, and the release stays HELD. Nothing applies a migration in the CD. So every release that adds migrations (next: #222, 20261023100000) holds until a person applies it, which the operator's 10-18 decision (migrations run in the CD) and the Architect's rule (never ask for a manual apply) rule out. This unit is the missing step M4.

## 2. What the unit is (smallest coherent shape)
Operation supabase.migrations.apply on the Broker, called by the consumer as a paired device with its own grant. Input: only the release commit and the gate report digest. The Broker:
1. re-fetches the migration files at that commit, checks each sha256 against the signed listing, and re-runs the pinned gate (exit 0 required; reviewed entries only from host state);
2. refuses unless the control is ON, the pending set equals the gate's new set in order, and (until the nightly backup exists) a state and export from the last 30 minutes are recorded;
3. applies each file in its own transaction, in order, stopping at the first failure; returns the redacted error block (ERROR / SQLSTATE / At statement / detail / hint before the statement text) and the list of versions applied;
4. returns the applied set and sha256s for M5 readback (schema_migrations equals the release's map).
The consumer holds no database credential. Broker down or control off = HOLD with a report, never a fallback. Bootstrap: the release containing the operation is applied by hand once; a change to the operation takes effect one release later (agreed earlier).
The consumer-side wiring (M4-M6: call, readback, clear its own hold citing the gate digest) is a small follow-up to #225 once the operation exists; I will write it with a stub of the operation.

## 3. Who builds what
- zeoconnect (custody owner): the Broker operation, the custody kind for the credential, the control, the grant model.
- zeoconnect-ops: the consumer-side M4-M6, the stub-backed tests, the host read that settles B vs B', the one-time install/readback lines (council-reviewed).
- Council: review of the operation and of any host line. Architect: signs; carries the operator decision.

## 4. The unknown that picks B or B': reachability
host_db_reach_v2 (sha 5224b905..., council-reviewed v2 of a TCP-connect-only read) answers: from the Broker host, can it reach the session pooler :5432, the transaction pooler :6543 (what the Broker uses today), and the direct host :5432, for IPv4 and IPv6, as root and as the Broker's service user. Migrations with DDL need a session-capable endpoint; the transaction pooler is not suitable for multi-statement DDL in a transaction block with session settings. I read B as "apply through what the Broker already reaches" and B' as "apply through the session pooler or direct host", and I have not verified that reading against draft 7. The read has NOT been run: it needs the operator's iMac line (K1). It is staged; I send it to the Architect when asked.
Smaller alternative, if the Architect prefers not to spend an operator line: zeoconnect can state the answer from the Broker's own configuration, since the Broker runs on that host; then the read is a confirmation only.

## 5. THE ONE OPERATOR TOKEN DECISION (plainly)
Which credential does the Broker use to apply migrations, and who seals it into ZEOconnect custody?
- Option P (database password, shape B in the earlier ruling): the operator resets the project's database password in the Supabase dashboard and enters the new one in the ZEOconnect provider, sealed in the browser. The reset kills the old password everywhere; the Architect first enumerates what used it.
- Option T (Supabase access token, the route the hand-run migration lines have used, via the Supabase CLI): the operator creates a Supabase personal access token and enters it in the ZEOconnect provider, sealed in the browser. It is account-scoped, broader than one database, and has no per-project scope; the Broker would pass it only to the CLI, never in argv or logs.
The decision for the operator: P or T, and then the one dashboard act and the one WEB entry. My recommendation: P, because it scopes to the one database and its blast radius is smaller; T only if the transaction-pooler/session limitation makes P unreachable (section 4). I do not hold or see either credential, and nobody is asked for a key in a file.
Caveat: this is my reading of "the operator's token decision" from the earlier records; if draft 7 states a different single decision, draft 7 governs and I correct this note.

## 6. Tests I will write (no production)
Gate exit codes 10/1/other stop before apply; reviewed sha required for attended files; hash mismatch refuses; pending set must equal gate set in order; first failure stops and returns the error block before the statement; control off or Broker down holds with a report; a crash between apply and clear leaves the hold and the next pass re-reads state and does not re-apply; the credential never appears in argv, logs or reports.

## 7. Not in scope
The live-database event-trigger detector (a separate zeoconnect unit); the Storage Box backup (SOW-13); the Pomar signed feed (SOW-12); applying any migration now.

## 8. Council conditions carried into this unit (added in v2, 01:24Z)
- A1 (zeocouncil, #225 verdict): before ANY exit 0 may apply anything, the reviewed file must be owned by root or by a dedicated ops account that no seat runs as. The trust check must name that uid explicitly, not os.getuid(). Seats on this host share one OS user, so today's seat-owned file is acceptable only because the consumer is advisory and always held. The apply-path review restates A1.
- P3 (#225): reject migration names outside [A-Za-z0-9_.-] before building the gh api URL. Integrity already holds through the sha256 check; I carry it in the next consumer change, not by editing the signed #225.
- Host entry for 20261023100000 (record zc-mig-20261023100000-383d180c, M1: that exact sha only; M2: applied in the CD, never by hand): {"reviewed":[{"sha256":"383d180c52f40eea74b84dcafa8ede93873b8792ada937e5dde38cba73b8cfa1","reason":"approvals history read function, reviewed","record":"zc-mig-20261023100000-383d180c"}]}

## 9. Correction to section 5 after reading zeoconnect's answer (ans_c4ff6a8991f20712, 02:29Z)
Custody draft 7 (/Volumes/ZeoWork/zeoconnect/design/custody-migrations-20261018/DESIGN-draft-7-decision.md, sha256 5e2a43ef...) states the decision as: reachable session pooler :5432 -> B' (zeoconnect recommends): custody holds a Supabase ACCESS TOKEN; per apply the Broker mints a temporary login role and opens one session connection as it. Reachable and the council rejects a token at rest -> B: a stored database login (P); that first needs ops' inventory of every other use of the postgres password. Not reachable -> no custody apply; attended hand-apply by ops stays the only path.
So the choice is T (zeoconnect's recommendation: no long-lived DB password; residual risk: a project-wide token at rest, and the CREATE-login-role call is observed in the CLI, not documented) versus P (the Architect's recommendation: smaller reach, but needs my password-use inventory first). Both are the Architect's ruling to make; my v2 recommendation of P stands only if the inventory is done. Endpoints per config: the Broker serves through :6543; its egress policy allows tcp 5432 and 6543 outbound by port, IPv4 and IPv6; whether the host can actually reach :5432 is exactly host_db_reach_v2 (still unrun).
