**Created:** 2026-09-15 · **Last-updated:** 2026-09-15 · **Status:** FINDING

# Native custody instrument revision 2

PROVES: exact Darwin primary-only group vector and the unchanged privilege/endpoint probes.
PAID-FAILURE: the actual protected run3c29fa6f reported UID/EUID502, GID/EGID20 and groups[20]; revision1 incorrectly demanded an empty kernel group vector.
proven-at: UNPROVEN pending isolated build and actual guest qualification of this revision.

This version carries forward revision1's isolated build, fixed contract, authenticated controller transport, codec and independent-root evidence procedure. Use the copied build script from this directory. No old artifact or outcome is rewritten. This does not create or sign custody acceptance.

The corrected classifier requires exactly one returned group equal to the declared primary GID. Empty vectors, root, additional groups and duplicates fail. The production Go runner still explicitly clears inherited groups before setting the dedicated GID/UID. Direct setuid regain and sudo refusal remain mandatory. No additional membership is authorized.

The kernel reference is [Apple XNU10063.121.3 kern_prot.c](https://github.com/apple-oss-distributions/xnu/blob/xnu-10063.121.3/bsd/kern/kern_prot.c): getgroups copies the credential group vector; setgroups_internal maintains at least one entry even for an empty input. The installed Go1.27.0 syscall/exec_libc.go executes setgroups, then setgid, then setuid. The real Darwin result supplies the final primary-only vector. This corrects the instrument's platform assumption; it does not waive any observed additional group or privilege.

Retain before/after syscall observations and kernel errno. A classifier unit-test PASS is not real guest custody proof. Candidate stdout remains evidence data and cannot author the controller outcome.
