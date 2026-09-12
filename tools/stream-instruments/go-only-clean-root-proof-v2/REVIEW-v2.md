**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Actual foreground proof at fb92 and final-source build packet

The retained actual v2 receiver evidence supports the bounded G05 foreground
daemon claims at `fb92ed06b3a97c4c62053cb646e14a6251652ad9`. It does not establish
coverage of the newer final source. This review reads actual outputs and compares
them against the instrument's checks; it is not an elders approval, a separate
implementation of the instrument, or a new guest execution.

Both complete 464-line logs were read from the private CI root's
`clean-root-execution-v2` directory. Independently computed SHA-256 values match:

| Evidence | SHA-256 |
|---|---|
| run-v4.log | ee1aa6f3ce5215a5f1d22ee70a4abdbcbf87267e72241820c5edc87d0417ab54 |
| readback-v4.log | 7491fa6ce8f4877a7091aed2775b57afda8b7d0720fcfa74bc46b14c4e4d561e |

The exact container is
`de909551366d79422f0d77ab87c20230461d0ea4231f1f2c03c255e3b1c14896`, image
`sha256:0f629ae55da750a1b3be52da6d98d9febc8606a9c2b043a3c7aa36f936613913`.
Full inspection binds the expected user, entrypoint, arguments, source/run labels,
network-none/read-only/capability/resource constraints and exact two tmpfs options.
The retained state is exited, PID zero, exit 0, OOM false, restart count zero;
StartedAt and FinishedAt are 2026-09-11T23:39:58.038212596Z and
2026-09-11T23:39:58.155069306Z. There is no failure or timeout record.

All 17 event lines are byte-identical on readback, combined SHA-256
`40312fe5b7c865cd1897e10543df4fe188a51e79363ae61d7f958a62d3b57059`.
They contain two mount-table confirmations; three ready events identifying initial
PID 11 and restarted PID 27; the competing-daemon ownership refusal; six protocol,
debug, malformed/version, conflicting-admission and wrong-scope refusals; admission;
restart snapshot; two shutdown outputs; and one final PASS.

The emitted restart artifact equals the initial admission object. Independently
hashing the emitted 60-byte transcript gives
`3cd73b9b60659d7df8157d1b5b86ef425d84cb82e525d33726beef0a4aefb856`, matching
both artifact records. Final PASS binds persisted artifact-file SHA-256
`c1f0b7d9ba8101962f313c36d3bf48ece76d1e6dfa03747767bfb2260d80a564`, product
`c1edcba35b3bdce24f77eb1976a4fc8c2846e5cf1babbf0bfb4eb0c4aed69d41`, proof
`a262a18ce3ab211d444e983df428a2c478c36bed86fdd3c852cd76d300dc399f` and reviewed
private archive `6e9eddd3b7e50f52480141db29a8fb9f8d9368e79634881c0999b39d2be30094`.

The reviewed harness gates PASS on SO_PEERCRED/executable identity, actual socket
mode, owned-child wait/reaping, PID/socket absence, immutable artifact hash,
unchanged sibling, final inventory and no remaining process except PID 1. These
are harness observations, corroborated by Docker's final container state; this
review does not claim a separate kernel witness or recover discarded tmpfs bytes.
The logs support actual foreground operation, same-UID peer identity, persistent
RPC restart and orderly cleanup. They do not prove Linux service-manager install,
hostile-root resistance, cross-UID authorization, crash/power-loss recovery,
G20 separate receipt, native macOS qualification or final release acceptance.

## Immutable final-source build plan

New plan `runtime-go-only-clean-root-build-20260912-v3.json` is retained beside
this review and at `/tmp/runtime-go-only-clean-root-build-20260912-v3.json`.
Its raw-file SHA-256 is
`8febcefc80b11933bc4ba273f160b1f57dc99bf0972341face0ae5a0d96fe3bb`.
This is a file hash, not an asserted controller canonical plan digest.
The prior `/tmp/runtime-go-only-clean-root-build-20260912-v2.json` raw-file hash is
`bac4896ad4c20de5f8e91d9dde39735b3a1e9f14a45fa889aebb8c2f6a1d48f7`.

Parsed comparison permits exactly two changes: the unique plan id suffix v3 and
repository_path to
`/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/go-only-retirement-simulation-20260912-v3`.
That checkout was observed clean at
`8b9363f6231857e5f34a93dc0a038364e2ec2692`. All seven command strings are
byte-identical, including the worker-local `build/clean-root-qualification-v2`
output directory. Maximum command length is 6,049 bytes. Decoding the embedded
base64 independently reproduces the exact 7,462-byte reviewed v2 source archive.
Image, transport, tool hashes and timeouts are unchanged.

The controller request must explicitly bind source
`8b9363f6231857e5f34a93dc0a038364e2ec2692`; this plan schema does not carry an
independent source field. Parent reviews and installs/runs the plan through the
admitted controller, then independently receives and hashes its artifacts before
admitting a fresh receiver with the new source and product digest. Neither this
new plan nor the older fb92 PASS grants automatic coverage of the final source.
No controller invocation, host candidate execution, guest action or live container
mutation occurred while preparing this plan and review.
