---
sow: zeo-release
project: zero-employee
n: 17
rev: 1
schema_rev: 17
created: 2026-08-31
updated: 2026-08-31
supersedes: 16
sow_repo: zeroemployeeorg/org
sow_worktree: /tmp/zes2-closeout
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: matormini
requested_by: "Operator, live in-session 2026-08-31: zeo-release ownership
  assigned to Sparring (zes2); 'we have made so many updates today ... we
  can't wait until the go version is ready'; release + tag + notes directed
  explicitly."
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: false
restaufwand: 0
done_when: "v0.11.0 live on production PyPI with release notes (met: pypi
  latest reports 0.11.0; publish run 33430929995 completed success after
  Operator approval); GitHub release with house-style notes at tag v0.11.0
  on merged main 881a28e2a73dd0994e71784213f07ad2d51f5181 (met); clean
  smoke install from production PyPI reports 0.11.0 for both the zeo entry
  point and zero_employee.__version__ (met, uv tool run --no-cache);
  make verify-python GREEN incl. wheel/sdist isolation pre-merge (met);
  scope held to exactly the three gate debts of 2026-08-31 (met)."
ledger:
  - claim: v0110-live-on-production-pypi-with-notes
    state: SHIPPED
    commit: "zero-employee@881a28e2 (merge of PR #37); tag v0.11.0"
    check: "pypi.org/pypi/zero-employee/json reports latest 0.11.0;
      publish workflow 33430929995 success; clean-machine smoke via
      uv tool run --from zero-employee==0.11.0 --no-cache: zeo --version
      -> 0.11.0, module __version__ -> 0.11.0. Release notes follow the
      v0.10.0 house style (highlights + verification with exact heads)."
  - claim: scope-was-the-three-gate-debts-and-nothing-else
    state: SHIPPED
    commit: "zero-employee@881a28e2"
    check: "Delta: envelope module + CLI verb + fail-closed pre-commit
      envelope gate (10 tests incl. non-conscription boundary and paid
      defect-class replays); branch-identity WARN per roles/BRANCH-IDENTITY;
      brief/sparring-cosign genre skips; version/CHANGELOG/.release
      fragment. Nothing in the active 2D-II fourteen-path fence touched;
      the fleet's first live use came within the hour (envelope lint on
      the zem3 direction cycle; both Sparring seats and the new Principal
      now emit canonical wrappers)."
---

# v0.11.0 closeout — live on real PyPI, DoD passed

One-day bootstrap-governance release under explicit Operator direction and
Operator-assigned Sparring ownership of the zeo-release stream. Scope: exactly
the three gate debts minted by 2026-08-31's incidents — the envelope tooling
and commit gate (four wrapper-correction rounds paid), the branch-identity
warning (three Master bindings on one packet in one day), and the genre
registrations (standing WARN noise). Release chain: PR #37 (all gates green,
merged SHA-fenced at Operator direction) → main `881a28e2` → tag `v0.11.0` →
GitHub release with house-style notes → publish workflow → Operator PyPI
approval → production smoke PASSED from a clean install.

Next release intake (already routed, not begun): package `seat-poll` as a zeo
verb (communication-topology ruling, merged org PR #169); teach the envelope
gate the `SOURCE:` relay field when the seat-architecture follow-up lands.
