**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Independent review of direct-file custody restoration

Reviewed source: `515fd3faa0a41182c4f07fc4ce69aa73888f1fb4`, integrating
`e94d9c2`. This follows [revision 5](go-only-cutover-review-20260911-rev5.md).
The delegated authoring-migration reviewer did not implement the cutover.
No host build, candidate execution, or service command ran during this review.

The direct-file anchor regression identified in revision 5 is addressed in the
source. No remaining source blocker was found in this bounded delta or in the
revision 4 fixes retained unchanged beneath it, under the principal's documented
trusted-operator-UID boundary. This is source review, not deployment clearance,
elders acceptance, or a receipt for native behavior.

`internal/runtimecutover/filesystem.go:327` obtains the anchor's parent through
the shared filesystem capability. It classifies the final leaf with descriptor-
relative `Fstatat` and `AT_SYMLINK_NOFOLLOW`. A regular-file anchor is read through
that same held parent and passed to the snapshot visitor. A directory continues
through the existing held-directory recursive traversal. Symlinks and other file
types are refused; a changed type at the later open is also refused by the existing
`openRegular`/directory checks. No absolute-path fallback was added to the active
transition.

The production snapshot visitor remains unchanged. It records the full runtime-
relative file identity, declared append/immutable mode, size, and digest. Recovery
therefore uses the existing immutable-byte or append-prefix preservation rules
for file anchors as it already did for files encountered under directory anchors.

`file_anchor_test.go` adds relevant behavioral cases:

* Actual `Engine.Apply` with injected platform commands for direct append and
  immutable file anchors; each reaches one candidate bootstrap and captures the
  exact independently specified original fixture bytes.
* Recovery after snapshot interruption for both modes, with unchanged data,
  appended data, rewritten prefix, truncation, and final-component symlink.
  Only unchanged content and append-mode growth may bootstrap the candidate;
  refused cases require zero bootstrap effects.
* An initially symlinked anchor in both modes is refused without producing an
  accepted-work snapshot or candidate bootstrap.

The delta changes only this anchor dispatch and its tests within runtimecutover.
It does not remove the shared setup-held filesystem, private-directory policy,
post-hook source/commit staging checks, or restored-writer custody epochs reviewed
previously. The owner-trust boundary remains explicit and unchanged; it is not
being used to excuse the ordinary file-anchor regression.

The parent reported package-test success at the preceding `dbf1d4a` source. That
report does not qualify this later delta. Run the complete runtimecutover and
related relay tests in the approved isolated venue at this exact source or a
descendant containing these bytes. The previously recorded running/stopped-writer
and pre/post-snapshot-publication interruption matrix, native launchd/readiness,
and receiving-machine qualification remain acceptance obligations until their
own evidence is recorded. This review does not silently convert those outstanding
proof requirements into an approval.
