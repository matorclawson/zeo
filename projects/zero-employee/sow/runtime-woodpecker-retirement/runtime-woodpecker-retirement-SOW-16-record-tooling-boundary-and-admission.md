---
sow: runtime-woodpecker-retirement
n: 16
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: "2026-09-14"
updated: "2026-09-14"
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator clarification and Elders issue703 comment5666229249
---

Operator clarification on 2026-09-14: Go is the implementation language for lasting ZEO Runtime capabilities. Actors may use any suitable language or tool to investigate, implement, test, operate and verify the system. Choose tools for speed, reliability and suitability. A temporary helper must not silently become a required operational dependency. This corrects Principal's earlier interpretation of the repository language constraint as a restriction on actor tooling. Existing private Ruby orchestration remains temporary evidence tooling; the lasting worker admission, ownership, recovery and transport checks are implemented in Go. The canary service invokes the qualified Go executable directly.

Admission verification continues. Full isolated gates v4 and v5 passed their respective source revisions. The later heartbeat change requires a fresh server-recorded authenticated ReportHealth while scheduling remains paused, followed by rechecking admission prerequisites. Woodpecker v3.18.1 server/rpc/rpc.go updates last_contact on authenticated ReportHealth; cmd/agent/core/agent.go reports every ten seconds. The bounded wait is forty-five seconds. Tests reject stale, future and unpaused heartbeat observations.

Gate v6 passed localci but failed the existing cipolicymirror source/platform identity check. Its original complete log is preserved. Gate v7 is running with identical eight candidate source files and an archive without macOS extended metadata. The exact cause of v6 remains unproven; no provenance check was weakened. A quoting error in a separate v7 preflight caused a dubious-ownership diagnostic before switching users; it does not count as a cleanliness check. Independent inspection under the test user subsequently found a clean checkout and inspected the built mirror payload with vcs.modified=false and the correct isolated commit. Final gate outcome remains pending.

The former temporary canary tunnel PID94549 was retired and its process and guest listener absence verified. Worker scheduling remains paused. A private launchd configuration is prepared but not installed; it invokes Go directly and stops visibly on an unavailable prerequisite instead of looping. The existing zeoci qualification VM was started after verifying the SSD twenty-percent floor plus an eight-GiB reserve; only this dedicated qualification profile was started. No candidate admission binary has been executed on the host. Production services, protected rules and inference remain unchanged. Continue exact-source qualification and the elders' connected acceptance sequence; this filing is an intermediate durable record, not completion.
