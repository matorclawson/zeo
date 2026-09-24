# Worker port correction — prepared, not applied

WORKER-06 bootstrapped once. First attempt blocked on missing configured socket directory; created exact directory with 0700/UID501 and resumed via reviewed kickstart. Second attempt blocked on control tunnel. Read-only lsof confirms DuckTyper owns 49103 (SSH PID18079) and 49102 (worker PID18058). Both proposed ports 49203/49202 were unoccupied.

Agent4 remains no_schedule=true,last_contact=0; owner absent. Worker parked, controller absent. Original observations/logs retained. No donor service/claim changed.

Proposed policy changes only proxy_port49102→49202 and control_port49103→49203, retaining guest worker port49101, control remote49000, all identities/digests/paths. Qualified binary offline install PASSED. Before live installation recheck old policy hash4e56ab5f54aa6a8b9ec376afcfc829cab8b3de58adec32384942949391e0c5a8, parked worker, absent owner, stopped guest unit and empty Docker inventory, paused agent4, and new ports free. Preserve installed original, install correction through ci worker install, independently compare canonical bytes and digest, then kickstart the existing loaded label once. No plist re-bootstrap. Read live runtime/provider readiness before any controller activation.

The prior reviewed procedure explicitly says no automatic policy replacement after failure. Operator approval of this concrete two-port correction is pending.
