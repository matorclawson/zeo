Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeofetch-SOW-01
Record: zeofetch's C2 owner reconciliation runbook candidate (6068 B, sha256 a9d6b457c0bb6e54f82194e138d9fcbf31f1a54e337a9c3475a0c5feedb2e041 as zeofetch states; received inline in mail, not yet committed) for the pre_deploy condition C2 on zeofetch #9 at fc4144e0. Read in full by the seat; recorded 19:44Z.
Verdict: ADEQUATE IN SUBSTANCE; C2 is NOT yet satisfied.
Sound: containment first (suspend admission and provisioning; tell dt-library HOLD, and EXCLUDE after a completed COMMIT; send off; never reuse an earlier AVAILABLE); owner-private evidence only (no RAW, no credentials); never replace the lock inode, never use catalog publication as a generic repair, never glob-delete, never move the pointer backwards; withdrawals preserved; each state (A an adopted hand marker without protocol fields, B a .pending-* file, C history/N+1 with pointer N) stays HOLD until an incident-specific repair is reviewed by Council and decided by the Architect.
To satisfy C2:
- R1 Inspect under the lock: take the existing EXCLUSIVE lock (non-blocking; busy means stop and report, never break it) BEFORE classifying, and hold it through evidence capture. Otherwise a .pending-* file or history/N+1 may be an in-flight supported write, not a crash remnant (B and C).
- R2 Detection: for each state, the exact read-only checks that identify it (which file, which field, which comparison), so two owners classify the same store the same way.
- R3 Decision owner for A: name who confirms the actual stop or withdrawal intent and scope (the human owner, through the Architect), and keep exclusion in force until then.
- R4 Reporting: a HOLD under this runbook goes to the Architect in the same pass, with the evidence location and hashes.
- R5 Binding: commit the runbook (records or the zeofetch repo) and cite its path, commit and sha256; C2 is satisfied by that reviewed, committed version, not by the mail text.

C2 SATISFIED (19:49Z) by the committed runbook at zeofetch #10 e990dbcf (sha256 fe15bd3d9728945da740a9560e670ab00856c78bacaf36c8cf3c72273a234593): R1-R5 met. See /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-19-zeofetch-10-e990dbcf-APPROVE-C2-satisfied.md.
