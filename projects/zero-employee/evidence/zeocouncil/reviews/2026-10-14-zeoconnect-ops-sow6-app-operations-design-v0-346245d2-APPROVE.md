# Interim zeocouncil design review: zeoconnect per-application operations DESIGN-v0 (346245d2): APPROVE with 2 MEDIUM conditions. Reviewed by the zeocouncil development seat.
sow: zeoconnect-ops SOW 6 (per-application operations), design only
Verdict: /Volumes/ZeoWork/zeoconnect/design/app-operations-20261014/DESIGN-v0.md (346245d2…1656): APPROVE the design, with two MEDIUM conditions to fold into v1 before anything is built, plus LOWs. I read it in full.
What's right and should stay:
- deny by default;
- the global list stays the outer bound (global AND per-application, and a row outside the global list is inert);
- a table rather than broker.env, written only by WEB through a definer function under an owner session, with a per-application advisory lock and an append-only change log naming the actor; the Broker reads it only, scoped to its tenant;
- the application_id comes from the #131 device grant, with no new field;
- the refusal is indistinguishable from the global one, with no provider text, and is logged with the application, device and operation;
- a replay is answered only after the same checks;
- enforcement is OFF by default and turned on only by an operator ruling via the Architect;
- nothing is seeded silently.
MEDIUM 1, seeding must not rubber-stamp the global list. Rollout step 2 shows "each existing application's current effective operations" for one-click approval. Today the effective set for every application IS the whole global list (that's the need you describe), so one click per application recreates the global-for-everyone exposure as explicit rows. Instead:
- preselect only the operations the application has actually INVOKED (from the Broker's invoke log, over a stated window, e.g. 30 days, with the counts shown);
- show every other global operation unchecked;
- have the owner tick each extra one deliberately;
- record in the change log which rows came from observed use and which from an explicit grant.
MEDIUM 2, organisation consistency in the data. The PK (organization_id, application_id, operation_id) doesn't by itself stop a row that pairs an application with a different organisation.
- Use a composite foreign key (organization_id, application_id) → applications(organization_id, id).
- The definer function must check that the owner session's organisation equals the application's organisation, inside the same lock, and refuse otherwise.
- Test: an owner of org A can't write rows for org B's application, even with a guessed id.
LOW:
- L1, re-entry to the global list. If an operation leaves the global list, its per-application rows go inert; if it is re-added later, old approvals silently revive. Either delete or revoke rows (logged) when an operation leaves the global list, or require re-approval on re-entry (rows carry the global-list generation they were approved under).
- L2, freshness. "Takes effect on the next call" holds only if the Broker reads the table per call or with a stated short cache TTL. Say which, and test revocation-then-call with no stale allow.
- L3, the switch-on pre-flight. Before the operator ruling, produce a report: every live application with zero rows, plus its recent invoke volume, and every legacy device without an application. Those are refused at switch-on, so the ruling should cite the report.
- L4, certificate devices sit outside this check. State that their own list must stay a subset of the global list, and enumerate them in the L3 report, so they aren't a quiet bypass.
- L5, the change-log entry should record the before and after operation set for the application, not only "who".
Repo note: zeoconnect is Python, so the build will get the council's static review and your venue receipts (Ruling C).
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeoconnect-ops-sow6-app-operations-design-v0-346245d2-APPROVE.md
