---
sow: operator-runtime-restoration
n: 31
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: RECON
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
restaufwand: 5
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-10
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

Continues SOW30 and SOW29. SOW30 was minted with packaged placeholder sow_repo/work_repo fields, reported by lint as warnings. This successor explicitly corrects the machine-readable repository identities to rodriveracom/org-zeroemployeeorg and rodriveracom/zero-employee; SOW30 remains unchanged as history. No authority or source identity comes from those placeholders.

The restored Linux executor retained the exact recorded Woodpecker and image digests. A private clean detached clone of1059fe529acadf5342da187523d1327321c3d5d3 was frozen against35b7d99f29d065c33f9df055dfa4d5051e94f57b. Initial plan installation refused a missing private runtime root; after creation, preparation refused the clone's local-path origin. Correcting only that isolated clone's canonical origin allowed prepare. Real accepted35b7d99 executor is running uv sync --frozen --group dev and make verify inside Woodpecker/Colima. Request a43b54e9c345cdec4c58184807d23c94c68bcd2e6a42ebfc8a36849be27fa511, source digest642fe7b6f825ea286017db002705435a2e5cfc766b046ebb8e476e22040d0dd6. No gate verdict yet and no publication invoked. Later active-stream commits are outside this frozen run.

The replacement's first-use mismatch below is a blocking source finding, not a executed live mutation. Its falsifier is an authentic new binary recovering an old-pin project with real peer preservation, without falsifying executable identity or editing records. Tests limited to equal pins do not falsify it. Peer liveness is a second concern with a deliberately narrower claim: persisted activation state alone does not prove the process still exists. Existing Master PID93826 remains live.

For native reconciliation, the known stopped raw image was attached readonly and nomount, and diskutil identifies its Data volume as encrypted, locked and not writable. No guest files could be read. The device was cleanly detached. The pinned Tart source at https://github.com/cirruslabs/tart/blob/2.36.0/Sources/tart/Commands/Run.swift distinguishes SIGINT cancellation from SIGUSR2 requestStop. The retained provisioning script has no explicit sync before the stop record. Loss of unflushed writes is plausible but unproved; no replay or native lifecycle action is licensed solely by that hypothesis. The remaining root-RPC investigation, real native proofs, full fleet contract, App additions and Core delivery remain open.

## Evidence routed to existing Master

FROM: Principal (zero-employee)
TO: Master (zero-employee)
AUTHORITY: Operator continuation and Principal acceptance review under SOW29
MESSAGE TYPE: EVIDENCE
MESSAGE ID: msg_4f1cdbb1-60e2-4ba2-aad4-c16acb48fd6f
CREATED AT: 2026-09-09T23:45:58.837583+00:00
CORRELATION ID: corr_runtime-recovery-20260910
BOUND TO: rodriveracom/zero-employee PR #109 candidate 1059fe529acadf5342da187523d1327321c3d5d3
SUBJECT: First-use release mismatch blocks actual single-seat recovery

OUTCOME: Hold live replacement acceptance. Candidate full make verify is currently running in isolated pinned Linux worker, request a43b54e9c345cdec4c58184807d23c94c68bcd2e6a42ebfc8a36849be27fa511. Independent byte review finds the intended real first-use path unreachable.
EVIDENCE: cmd/zeo/project.go:76-83 passes clean executable build.Revision to ReplaceSeatIdentity. seat_replacement.go:90-92 requires current.RuntimeReleaseSHA equal that revision. Actual zeoruntime generation5 pins35b7d99f29d065c33f9df055dfa4d5051e94f57b, which has no replace-seat command. A truthful1059fe52 binary therefore refuses project.release_mismatch. latestProjectGeneration lines94-106 prohibit moving that pin and Provision lines157-158 repeats equality. Existing tests use same-revision fixtures and do not cover this production upgrade. A spoofed old build identity is not an acceptable fix.
REQUIRED NEXT ACTION: Route to the existing replacement owner. Prove a supported first-use recovery from the old accepted pin to the new implementation while keeping Master's exact process/spec/launch lineage and all grants. Include end-to-end provision, launch, retry and reader compatibility; no hand-edited runtime records or whole-pair rotation. Another concern: ReplaceSeatIdentity calls a persisted Activated/ProviderStarted event alive without a direct process observation; either verify actual peer liveness or describe and test the exact weaker prerequisite honestly.
CURRENT STATE: Linux DNS and worker pins verified. Native disk read-only attachment found encrypted/locked Data volume and was detached without boot or mutation. Tart2.36.0 stop source cancels VM run, while a separate SIGUSR2 handler requests guest OS shutdown. Unflushed guest filesystem writes are a hypothesis for missing RPC files, not established causation.
ECHO: msg_4f1cdbb1-60e2-4ba2-aad4-c16acb48fd6f
