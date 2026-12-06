**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Distinguish symlink refusal from authorized original restoration

The entire log for isolated request
`377c3756aa9aaab45fb1212e34f8deb3383adc15f7bc5c2950e1ad9eff78982a`
at source `7921a2fa606857751093dbffe8259a931bd5c7b5` was read and its SHA256
confirmed as `eb4cd6f5624a2b1208a78639f7bec7513c4835c0e390e086c8d9d993774d6f47`.
It reports one failing subtest:
`TestDirectFileAnchorRejectsInitialFinalSymlink/immutable`, at the bootstrap-count
assertion. The command package passed; the preceding policy-fixture failures did
not recur. The enclosing runner exited 1 and the later cross-build was not
reached. The failed log and receipt remain intact.

The assertion called any recorded bootstrap a candidate bootstrap, without
inspecting the returned error, bootstrap bytes or journal path. The shared daemon
fixture uses a one-millisecond fence-observation budget. `gone` shares its context
across multiple probes, each wrapped in descriptor-custody checks. If that budget
expires, `Apply` follows the `old-fence-unproven` path and invokes separately
authorized `restoreOld` before snapshotting. `fakeHost.bootstrapBytes` records
original and candidate starts alike. This provides a concrete alternate path to
the assertion failure; the original log does not capture enough detail to prove
that this was the actual scheduler interleaving.

Production final-component classification uses `Fstatat` with
`AT_SYMLINK_NOFOLLOW` and refuses a symlink as an accepted-work anchor. No evidence
in the failed output establishes that the candidate bootstrapped, that a symlink
was followed, or that a custody snapshot was accepted. Independent reviewer
source descent agreed with this bounded diagnosis, without claiming an observed
cause.

Principal authorized a test-only correction in `file_anchor_test.go`:

- File-custody tests receive a one-second bounded observation budget so they
  exercise custody rather than a one-millisecond scheduling threshold.
- Initial-symlink tests require the specific final-anchor refusal, an
  `old-writer-fenced` journal state, no writer/bootstrap and no accepted snapshot.
  An unrelated early error can no longer satisfy the symlink test.
- A separate deterministic control injects unavailable census results while the
  candidate plist is installed and the old process is absent. After restoration
  reinstalls the original plist, observations succeed. It requires the fence
  uncertainty error, exactly one bootstrap of original pinned bytes, original
  writer identity, the restoration-result journal, no candidate intent and no
  custody snapshot. It does not use scheduler delay to create the uncertainty.

No production code or refusal was changed. The isolated rerun must prove both
paths. If the specific symlink test still bootstraps, or the injected uncertainty
starts candidate bytes, this diagnosis is falsified and production investigation
must resume. Local checks were formatting and diff inspection only; no host
candidate execution or passing rerun is claimed.
