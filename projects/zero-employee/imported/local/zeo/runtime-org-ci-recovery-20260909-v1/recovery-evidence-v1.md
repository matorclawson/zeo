FROM: Principal
TO: Operator
AUTHORITY: Principal under the Operator's Runtime restoration and recoverable CI cutover commission.
MESSAGE TYPE: EVIDENCE
MESSAGE ID: msg_e6aa94b5-ac29-4b04-bf70-d00812f02faa
CREATED AT: 2026-09-09T19:58:53Z
CORRELATION ID: corr_runtime-operating-restoration
BOUND TO: rodriveracom/zero-employee commit 35b7d99f29d065c33f9df055dfa4d5051e94f57b; rodriveracom/org-zeroemployeeorg PR669 head c6af2422a7433b57e567e3ca260e81e0012527ce
SUBJECT: Org hosted CI restored and Runtime daemon resumed

OUTCOME: Protective org recovery is complete. Principal independently verified org ruleset 21196718 again requires zeo by GitHub Actions 15368 and the ZEO_CI_PROVIDER variable is absent, restoring default hosted execution. Runtime ruleset 21196807 still requires ci/zeo/runtime by App 4796237 plus macos-unit1 by Actions 15368, with ZEO_CI_PROVIDER=local.

Only the two org localci policies were revoked and replaced with org-master-zeoruntime-hosted-02 and org-principal-recovery-hosted-03. Their original scopes, dates and authority are preserved; only immutable IDs changed from the original hosted policies. Runtime's two localci policies are unchanged. All four active policies passed App probes and now report MONITORING. The owned operating daemon is installed, loaded and running. Both original generation-4 consoles are VERIFIED_RUNNING; all four workspace paths, branches and heads match the earlier bindings and remain clean.

EVIDENCE: Operator-reported org rollback receipt SHA256 beac0c65170fe1c5cfe5999ae665a70f3964ab3a7fc4d0fab56ab2ad7b6a5160 at /Users/rodrivera/zeo-ci-cutover.DEQrqO/org/rollback-complete.json. Remote receipt bytes were not copied here; live settings were independently read. PR669 has its required hosted zeo SUCCESS. Its current mergeStateStatus is BEHIND, so this report removes the cutover-created missing-check problem without claiming the PR is merge-ready or updating another stream's branch.

CURRENT STATE: Runtime uses Woodpecker/App for Linux verification and keeps native macOS Actions verification. Org uses hosted required checks across its streams; its installed local Woodpecker plans remain available. Both fresh local execution/publication proofs from the previous comment are retained. No actual billing savings are claimed. The org-wide CI discovery/publication gap and the earlier Master merge/rotation intervention remain open; this message does not declare the full restoration commission complete.

OPERATOR ACTION: None for this recovery. Keep the prepared cutover directory and rollback receipts on your host. No administrative credential transfer is needed.

ECHO: msg_e6aa94b5-ac29-4b04-bf70-d00812f02faa
