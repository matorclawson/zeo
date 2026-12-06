**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** IMPLEMENTED — qualification pending

# Policy producer revision 2 addendum

This adds read-only upstream artifact evidence and notice preservation to
[revision 1](ci-policy-release-bootstrap-20260912-v1.md). Its bootstrap order,
credential boundaries, pending real Actions IDs and private-org transfer
constraint remain applicable. No workflow or script invocation changed.

An anonymous HTTPS download from the pinned official release URL on 2026-09-12
produced compressed SHA256
`e4d4bb4498e8d007abe545b6568926793ace1b6447da598294a610018cb164be`, matching
the independently read official API digest. Trusted host `tar` listed 231
members and streamed the exact `gh_2.100.0_linux_amd64/bin/gh` member to
`shasum`, yielding raw executable SHA256
`553949e2efa12842771efe6012aa4de21f1d591530ec17fc435f610f10e017ee`.
The archive is private non-executable data under
`/tmp/zeo-gh-upstream-inspection-20260912-v1.p1ww0e`; no vendor executable was
written or executed. This confirms vendor byte identity only, not a completed
Actions producer/receiving run or policy-caller acceptance.

The repacker now retains the upstream archive's exact MIT notice and the
runtime source's MIT notice as `vendor_license` and `runtime_license` in
`provenance.json`. The runtime notice is embedded from a package data copy;
a test requires it to match the source root's `LICENSE` exactly. The vendor
notice is required, bounded, and copied from the same already validated
archive bytes. This keeps the consumer's five-file artifact shape and all
notice bytes. Both notices are covered by the provenance digest and the
independently received inventory digest.

Qualification still requires isolated Go tests, complete source gate and
actual producer/receiving logs. Only gofmt, shell syntax, source inspection,
read-only vendor archive inspection and Git diff checks ran on the host.
