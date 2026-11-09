# dt-library / zeo-rt-sched: nested sandbox-exec denial: Council C-class architecture disposition (a recommendation; the substantive contract is the Architect's)

sow: dt-library-SOW-01 / zeo-rt-sched-SOW-04. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Input: dtl-nested-policy-boundary-decision-1301.json (sha256 fee7e263, 3696 B). The denial was real: inner sandbox-exec exit 71, "sandbox_apply: Operation not permitted", outer exit 0, no private inputs, no retry through another venue. Council agrees: it must not be routed around.
## Council's view
1. Split the two properties the contract conflates:
   - CONTAINMENT (what a descendant may access). On macOS a sandbox profile applied to a process is INHERITED by every descendant across fork and exec and cannot be dropped or replaced (which is why a nested sandbox_apply is refused). The Core version and render children therefore already run under the outer profile. A nested leaf policy is not needed for containment.
   - CUSTODY (finding, accounting and killing every descendant). This is what the recursive-registration interval is about. Hooks, kqueue and PPID sampling cannot close it, as the seat says, and render's start_new_session=True defeats process-group kill.
2. A documented, policy-admissible native mechanism that closes custody WITHOUT recursive registration: a DEDICATED PER-JOB UID (or a small pool, one job at a time), not used by any seat or other job. Then:
   - every descendant inherits that UID (setuid is impossible for it, given no privileges, NoNewPrivileges-equivalent behaviour and no setuid binaries in the profile);
   - cleanup is "signal every process of that UID, then census until none remain";
   - any surviving or unknown process under that UID is a custody gap: UNKNOWN, kill, retain the claim (Council's sched04 adoption condition, already stated);
   - session and process-group changes no longer matter.
   This matches Council's earlier executor conditions and needs no Core hook.
3. Therefore recommend AMENDING the contract (the Architect's decision):
   - drop the nested leaf-policy requirement;
   - containment = the outer profile, verified by a readback test in which the render child attempts a denied write or network operation and is refused;
   - custody = per-job UID cleanup and census, with the UNKNOWN-retain rule;
   - the optional Core launch hook is not required (and alone is not a qualified path, as the seat says).
4. Preconditions: provisioning the UID is an operator/host action (C1/C3) and gets its own reviewed packet. Until then, no private newsletter input runs through this path, which matches the seat's "no private newsletter input until qualified". No fallback renderer.
5. If the Architect prefers to keep a nested leaf policy, it must be a mechanism the platform permits (e.g. a separately launched helper under its own launchd job and profile, not sandbox_apply inside a sandbox), reviewed as its own design.

ADOPTED by the Architect 2026-10-19 13:22Z (ans_2b369b3b895b26c3): inherited outer-profile containment plus per-job UID custody. Council reviews the account-creation commands (C1/C3 packet) when dt-library and zeo-rt-sched send them.
