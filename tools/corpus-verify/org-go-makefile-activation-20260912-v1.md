**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE — Principal-admitted root Makefile now uses the qualified Go runtime gate

The root [Makefile](../../Makefile) is now active with exactly the qualified
[candidate bytes](org-go-makefile-v1.mk), SHA256
`3214a4714c7b9dfa2a998b1442226808fd71b519691a5718e0c9a090f156c1aa`.
The old preimage was verified immediately before copying as49lines, SHA256
`5375fda6bc6a406ef27ee5887accdc17237e50efe8e193dff53ac73ddbed4422`.
The adopted file has88lines and its complete bytes compare equal to the
qualified candidate. The retained first comment saying inactive describes the
candidate's authoring stage; it is historical, not the activation state. This
dated record establishes that the root Makefile now actively selects Go.

Principal reviewed and authorized the exact mutation after archive custody was
closed and both qualification receipts were read. The unchanged Go package and
behavioral evidence is request
`7ab7adf0ed4300a34d7383f7e29e976b98c71b0a5e578c3ce4d92bcaa8304fe5`:
twelve race-tested packages, four actual selftests, environment controls and
eight independent working-tree controls passed. Its original corpus result
remains FAILED. After byte-preserving snapshot correctionb0877508, the full
corrected org corpus passed all four actual Makefile corpus targets in request
`4a347ef143295e8ed7b34de0a0b27a0e34b3eebbb93541b952f2dac473b235b0`.
The [adoption proposal](org-go-makefile-adoption-20260912-v2.md) records exact
log hashes, input identities, scope and limitations. No historical failure was
rewritten and no package test was redundantly rerun for the data correction.

Future gate invocations must explicitly supply an independently admitted,
platform-compatible absolute ZEO binary, its ZEO_EXPECTED_SHA256 and matching
clean canonical ZEO_RUNTIME_SOURCE. There is no ambient binary or Python
fallback. Source/tests remain runtime-owned. Missing inputs refuse before
candidate execution. Qualification does not itself admit a binary to the host.

This activation copied only the reviewed Makefile and filed its two dated
adoption/activation records. It did not execute candidate code on the host,
change installed aliases/PATH, alter selected hooks or hosted workflows, invoke
providers, delete archived support files, or change another project's code.
Remaining Python support retirement requires an explicit caller inventory;
active hosted callers remain blockers until their qualified Go wiring lands.
