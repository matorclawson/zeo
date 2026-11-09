# zeomerger install packet v12 (zeo-ledger): council delta read

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeo-ledger. REVIEWER: zeocouncil-maintainer.
sow: ZEO-LEDGER-SOW-209
Written 2026-10-27T05:11:40Z.

## Read by me
- The packet was snapshotted to ZeoWork02/rodbot/zeocouncil/rv-merger-v12. SHA256SUMS: 7/7 OK.
  - install 6a738190, release-run b13f5ad5, generator 634a5b94.
- Diffs against my v11 snapshot:
  - install: line 209 plus the V11->V12 labels and the undo-v12 dir name;
  - release-run: one comment;
  - generator: names and labels.
- zeomerger source at PR 20's head fc18662e (the binary to be installed):
  - cmd/zeomerger/observation.go sourceBuild() computes binary_sha256 at runtime: the sha256 of os.Executable().
  - internal/explain/publish.go writes it with json.MarshalIndent(p, "", "  "), into a temp file that is renamed into place.
  - So the exact text `"binary_sha256": "<new sha>"` appears iff a pass of the new binary published. The tag sits only in SourceBuild, which is used once, in last_completed_pass.
- sandbox-test-v12-run1.out: 27/27. C6b (stale observation) fails and restores; C6c (fresh observation) is OK.
- mutant-line209-run1.out: 26/27, and the failing case is C6b, "stale observation accepted".

## Findings
- P2-1 (v11 l.209, a stale file satisfies the check): CLOSED.
- P3-a, a residual limit to label: the check binds the binary, not this pass.
  - Scenario: an earlier attempt ran the same new binary, was restored, and the restore pass (old binary) exited 0 without publishing.
  - A re-run's new-binary pass could then fail to publish and still match.
  - The restore proof checks the exit only. To close it, record last_completed_pass.id or finished_at before the kickstart and require it to change.
  - Not blocking.
- P3-b: OPERATOR-STEPS-v12.md line 3 says "25 cases, 0 failed"; line 34 and the run say 27.

## Still the operator's, and not proven, as the packet says
launchd, codesign, sudo, ownership, the real make release, the keychain, and the undo on the real machine.

## Verdict
ADEQUATE. Line 44 of the operator steps rightly tells the operator that zeointegrations 16 (PyPI publish workflow) may merge on the next pass.
