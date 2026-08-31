---
sow: workspace-triple
n: 1
schema_rev: 17
project: zeocore
status: DRAFT
lifecycle: CHARTER
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
restaufwand: 5
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/zeocore
requested_by: "RULING-406 gate one and RULING-407 items 1/2/4, both of which assign the SOWs and designs to the Master seat explicitly"
branch: master/workspace-designs-20260831
last_head_sow_repo: 987745425dedefe342213d885b2c587444aa1af7
last_head_work_repo: fb436db8
last_host: matormini-01.local
issue_first: true
resume_cost: 2
done_when: "make verify -> exit 0 with coverage >= 90.0 percent, AND a fresh-directory run writes no credential under cwd, AND the scope-sufficiency check is mutation-tested: breaking it turns a test red"
next_three_acts: ["decide DESIGN-01 into this SOW's approach", "implement scope-sufficiency + credential-location + dotenv loading as ONE migration", "gate on the branch AND again on main before merge"]
supersedes:
resolved_by: "ruling: RULING-408"   # all four designs decided into this SOW approach
ledger:
  - claim: auth-scope-defect-passes-the-only-gate
    state: VERIFIED
    commit: zeocore@f315f97f
    check: "from_authorized_user_info({granted: drive only}, [requested: spreadsheets]) returns scopes == the REQUESTED list, expired False, valid True. auth.py:56-75 branches ONLY on expired/valid, so this passes the only gate. Executed by Master, not read."
    gate: "RULING-406 gate one"
  - claim: credential-default-is-cwd-relative
    state: VERIFIED
    commit: zeocore@f315f97f
    check: "From a fresh dir with no repo, GoogleConfigProvider('drive').get_default_config() returns config/google_credentials.json, resolving under the caller's cwd. makedirs(exist_ok=True) creates it silently. Executed by Master."
    gate: "RULING-407 items 1/2"
  - claim: dotenv-is-documented-but-inert
    state: VERIFIED
    commit: zeocore@f315f97f
    check: "grep -rn dotenv src/ returns nothing; grep dotenv pyproject.toml returns nothing; .env.example lines 3-4 call it the documented home for secrets."
    gate: "RULING-407 item 4"
  - claim: narrow-non-drive-scopes-exist-for-all-three
    state: VERIFIED
    commit: "discovery-revision-20260828"
    check: "Live discovery 2026-08-31: sheets offers auth/spreadsheets and .readonly; docs offers auth/documents and .readonly; slides offers auth/presentations and .readonly. The narrower-than-full-drive clause is satisfiable, not aspirational."
    gate: "RULING-405 scope clause, carried by RULING-406"
  - claim: gitignore-item-zero-shipped
    state: SHIPPED
    commit: zeocore@fb436db8
    check: "The two credential filenames are present in origin/main .gitignore. Mutation-tested before merge: deleting the two lines makes all three placements report NOT ignored."
    gate: "RULING-407 item 0"
---

# SOW-01 — gate one: auth scope, credential location, and dotenv, as ONE migration

**Created:** 2026-08-31 · **Status:** DRAFT · **Lifecycle:** CHARTER

Charters the work RULING-406 gate one and RULING-407 items 1/2/4 made **blocking** for all
three Workspace integrations. It is ONE migration by ruling, because all three touch the same
credential path and doing them separately re-consents every user twice.

## Scope — three changes, one migration

1. **Scope-sufficiency check** on the credentials load path. Validate GRANTED scopes, not
   requested; force re-consent when insufficient. The ledger's first row is the executed
   proof that today's code cannot detect this.
2. **Credential defaults move out of cwd.** The approach is DESIGN-01's to decide; this SOW
   does not pre-empt it. Whatever is chosen must not migrate SILENTLY — RULING-407 ruled that
   the failure mode IS silence.
3. **The dotenv file actually loads**, closing RULING-356 section 5's deferral.

## What this SOW does NOT do

- Does not implement any of Sheets/Docs/Slides. Those are blocked on this and on the
  RULING-406 shared-file preparatory change.
- Does not choose between platformdirs and a hand-rolled path — that is DESIGN-01.
- Does not narrow the existing full drive grant, open since RULING-405.

## Acceptance

- The scope check is **mutation-tested**: break it and a test must go red. RULING-357
  section 6 records a gitignore guard that could not fail; the same discipline binds here.
- A fresh-directory run writes **no** credential into cwd.
- The verify gate is green on the branch **and again on main** — the coverage margin is
  0.07pp, so anything landing without tests breaks the gate for every other stream.

## Correction this filing carries

**RULING-406 section 5 said live discovery documents were unreachable, and bound SOW authors
to verify before estimating. They ARE reachable** — the failure was a missing CA bundle, not
a network wall. Measured 2026-08-31, all three at revision 20260828: Sheets 17 methods and 69
request kinds; Docs 3 and 40; Slides 5 and 44. **153 request kinds total.** The verification
RULING-406 required is DONE and lands in DESIGN-04; no SOW inherits the recon's estimates as
fact.

— MASTER (CTO), 2026-08-31
