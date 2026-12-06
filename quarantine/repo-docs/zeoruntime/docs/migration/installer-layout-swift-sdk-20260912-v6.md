**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Installer alias volume comparison, revision 6

Revision 5's actual hosted run `34701579532` at
`9e40d5a3dad8c0a7c988e706079751bc176e11b6` falsified the search-order
hypothesis. All three factory records and the production stored record resolved
before rename with both `0x902` and `0x102`, and failed after rename with both
masks: status `-43`, zero matches. The retained pre-helper FSRef still found the
exact captured device/inode and renamed path. Every public metadata observation
returned status zero, bitmap `0x6b`, invalid ID fields, valid volume flags and
recorded persistent-file-ID support false. Invalid ID fields were not read.
These are AliasRecord observations, not direct volume-capability measurements.

The complete receiving report is
`/private/tmp/operator-native-evidence-34701579532-20260912-v1/review-v1.txt`,
SHA256 `4048c48d3ee94d129193023db372b91c2928d474372fc40966a3e557908ba59d`.
Actual artifact `10299639553`, raw ZIP SHA256
`19eb2e68869e381c2042cfe346a77898f96e820f849c2d0e2edf094e668a6280`, matched
the API and upload log. All 24 embedded hashes, nine exact source inputs,
executed workflow bytes and 313 aggregate Swift job lines were verified. Both
compiles and initial complete layout checks passed; final original-record rename
failed. Later negative and broad Swift checks were not reached. No passing
native or installer acceptance follows from that receipt.

The live packaging script `app/ZEOPlayground/package-release-v2.sh` explicitly
creates an APFS UDRW image and invokes the metadata helper on its mounted root.
It does not specify HFS+. The current fixture instead uses the ambient temporary
directory. Under the Principal's bounded venue-comparison ruling, this revision
adds a diagnostic comparison of those two venues without changing production or
weakening the final original-record `0x902` rename identity assertion.

`InstallerLayoutTests.swift` accepts an optional absolute canonical parent and
creates its exclusive private child there. Its default remains the ambient
temporary directory. The actual target volume's public Foundation
`volumeSupportsPersistentIDs` value is now observed independently of the alias
metadata; unavailable data is explicitly unknown, never converted to false.
Apple defines this property as the volume format's persistent-object-ID and
ID-lookup capability. It does not promise a particular Alias Manager outcome.
[Apple documentation](https://developer.apple.com/documentation/foundation/urlresourcevalues/volumesupportspersistentids)

New `app/Support/test-installer-layout-venues-v1.sh` runs both fixtures in the
admitted hosted macOS job. It captures the complete ambient result, creates one
owned 256 MiB APFS UDRW image under a fresh private runner scratch directory,
attaches it at its own mountpoint without browsing, verifies APFS/device/path
using `diskutil info -plist`, then runs the unchanged mandatory fixture against
that parent. A failing ambient comparison does not prevent the mounted
comparison from producing evidence. Both fixture exits must nevertheless be
zero for the wrapper to succeed; neither failure is relabelled as acceptance.

The image path is exclusive to this invocation. Before cleanup, a bounded
`hdiutil info -plist` scan binds the device to that exact canonical owned path.
Typed `plutil` array counts admit at most 128 images and 32 entities per owned
image; duplicate ownership/mount matches, malformed data or unbound devices
refuse. EXIT/INT/TERM cleanup detaches only the bound device, then independently
checks the owned image has no attachment. Cleanup errors remain failures.
Image creation has a fixed size and checked file-size ceiling; standard input
is closed for create/attach. No recursive deletion, force detach, app launch,
signing, HFS switch or resolver mounting permission is introduced. The private
scratch directory and raw image remain for ephemeral runner retirement.

The existing hosted job's 30-minute timeout remains the outer execution bound.
A trap is not a proof that cleanup survives uncatchable termination or runner
loss; a complete successful cleanup log and exit are required when receiving
this comparison. Environment guards prevent accidental ordinary invocation but
are not an authority boundary against an actor who forges their environment.
No candidate command or image operation was executed on the Operator host.

Workflow caller patch, owned by the Principal: add the new wrapper path to
`source-inputs.sha256`, keep both existing compile commands, and replace only
the current `run_logged installer-layout-tests` invocation with:

```bash
run_logged installer-layout-tests /bin/bash app/Support/test-installer-layout-venues-v1.sh \
  "$GITHUB_WORKSPACE/build/operator-client/installer-layout-tests" \
  "$GITHUB_WORKSPACE/build/operator-client/installer-layout"
```

Existing final hash/upload steps already include the additional flat evidence
files. Receiving must enumerate both complete logs/exits, every image registry
snapshot, create/attach/disk-info/cleanup, the summary and original source hashes;
it must not assume the earlier fixed 25-file inventory. No workflow retry or
publication was performed by this child.

Source-only checks: shell syntax and `git diff --check` passed. The Swift fixture
grew from 464 to 484 lines. Actual Swift compilation, APFS attachment identity,
metadata/search outcomes and cleanup remain unproven pending the hosted run.
If the mounted comparison also fails, the venue-only hypothesis is falsified;
if it succeeds, the differing public capability/record evidence must be assessed
before changing any production or acceptance contract.
