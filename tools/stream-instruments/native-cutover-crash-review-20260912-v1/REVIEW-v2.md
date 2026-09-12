**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Independent native crash harness correction review

This new review follows REVIEW-v1.md without changing that record. The producer
correction is private org commit
`b54d65ab84cecf43cff4e56a261c9b0c58a0cb42`, all eight files under
`tools/stream-instruments/native-cutover-crash-20260912-v2`. The original v1
directory is byte-unchanged between reviewed commits. Review covered the full
new build and admission-test scripts, changed Go code and tests, procedure delta,
contract template and non-Darwin entrypoint. The unchanged engine/authority
descent from review1 remains applicable at runtime
`9b42de235c61622b3edf9e1ed0f29daa45ecbedc`. The newly imported production
`internal/service/api.go` was additionally read in full at that exact revision.

F1 and F2 are corrected in source. No further blocking source finding was
established within the admitted quiescent trusted UID boundary. This permits
the parent to consider the exact packet for isolated qualification; it is not
an actual build, native acceptance, signing or execution admission. The reviewer
ran no candidate command, build, test, VM action, service change or key operation.

## F1 correction and finite qualification

`build-instrument-v2.sh:16-17` assigns the initial Git status and explicitly
exits2 on command failure before checking emptiness. Lines53-54 do the same for
the final status. Empty output from a failed command can no longer satisfy
either clean-tree observation. The unchanged exact HEAD comparison and remaining
build/provenance checks retain their roles.

`test-build-admission-v1.sh` executes that actual script with temporary inert Git
and Go fixtures. Its three cases inject empty-output status failure at the first
and second boundaries, then run a clean control. Failure cases require exit2
and absence of success disposition; the initial failure also requires that the
output directory was never created. The clean control requires exit0 and the
disposition. Thus this is a bounded regression instrument for the reported
shell observation, not a duplicate implementation of the tested guard.

Its Git/Go substitutes deliberately do not qualify real archive or compiler
behavior. Their temporary tree is created by this instrument and its cleanup
removes only that tree. The procedure requires this test and then the separate
real isolated build, preserving full logs. Neither has run as part of this
review. The new packet must carry both source sets and exact artifact hashes;
the private harness retains honest two-source provenance, while the standalone
CLI retains the original clean runtime VCS identity.

## F2 correction and actual observation path

`darwin.go:281` adds `observeAfterStale`, called after the existing actual
standalone CLI stale-event refusal and unchanged-journal check. It first repeats
the full process census and sole candidate PID/birth observation, requiring the
identity from the three successful recoveries. It then calls actual absolute
`/bin/launchctl print` for the contract's UID and exact selected service label.

The socket is checked with Lstat for actual dedicated UID ownership, socket type
and mode0600. A fresh request ID is sent through the existing production
`service.Call` over that selected Unix socket. This client uses DialContext,
applies the earlier parent deadline to its socket I/O, bounds frames to 1MiB,
decodes the actual response and closes the connection. No fake response, Runner,
Readiness hook or authority source is inserted.

`main.go:112` requires a successful and non-uncertain registration result with
exactly one PID field equal to the previously observed candidate PID. It also
requires actual matching API/request identity, no protocol error, ready=true,
the expected source SHA, available build identity and modified=false. Call or
context failure refuses before this result can be accepted. The registration,
request, response and errors are written through the existing exclusive durable
evidence path. A second full census and PID/birth comparison brackets these
service observations, and the journal digest is checked once more afterward.

The new pure tests exercise registration PID mismatch, missing/duplicate
registration, request/API mismatch, protocol error, readiness/source mismatch
and unknown/modified build identity. They test result admission; they do not
exercise launchd, real socket exchange or the new Darwin orchestration. Those
remain obligations of the actual native run. The PID/birth observation is the
existing actual ps lstart convention; this review does not enlarge it into a
claim of protection against hostile same-UID races or continuous monitoring.

## Unchanged acceptance limits

The corrected procedure increases the single controller job's minimum harness
budget to 540 seconds plus setup and inspection, uses the new protected harness
path and exact newly qualified digest, and retains the same contract/checkpoint
schemas. The original own-child SIGKILL boundary after durable accepted-work
snapshot and before candidate intent, production ExecRunner, pinned standalone
CLI recovery and real fixed-anchor signed approval checks remain unchanged.

Actual isolated test/build logs and artifacts are still required. Actual native
acceptance additionally needs admitted VM custody/capacity, the dedicated GUI
identity, signed original/candidate artifacts, valid approval, real old writer,
protected fleet observations, the real A/B/C recipient-effect ledger and the
separately planned restore-old/later-fence scenario. A final harness success
marker alone does not establish those facts. Offline approval817794f remains a
separate review; this document neither approves it nor manufactures authority.
