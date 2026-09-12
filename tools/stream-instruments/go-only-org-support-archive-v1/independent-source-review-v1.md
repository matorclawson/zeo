**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

Independent source review of private org commit b4f6b3cb95991a34b0609434bf37c003fc87c54d, tools/stream-instruments/go-only-org-support-archive-v1. Read all 1,413 added lines across all twelve files, including README, reused-source manifest, all production source and all tests. No candidate compilation, execution, archive input operation or provider call.

Blocking source finding: git.go read() calls strings.Fields(header), but its import block omits strings. The identifier cannot resolve. This must be corrected and the new exact composition qualified before PLAN. Parent was notified immediately.

Retained closure:
- loadAccepted pins the exact previously accepted manifest bytes to the fixed SHA256 838d7fc6ee2d409a71ef0e9e0bbe25d6d2815ef72ef845efcd191240e7698152, then requires eleven refs and 7,404 objects.
- validateSourceRefs requires bare SHA1 repositories and exact complete refs. collectClosure checks raw object IDs, graph child types and bounded traversal. checkStoredClosure refuses extra unreachable stored objects as well as missing closure entries.
- computeSupport compares sorted old object type/size/body-SHA256 inventory to the admitted manifest, copies all old bodies, and rechecks that no old object was overwritten by snapshot construction.
- exportSupport creates a new directory and bare repository, writes only the result payload, creates preserved refs plus one fixed added ref in a single local update-ref transaction, selects archive-info as default, runs strict fsck, and re-reads exact refs, closure and every raw body. Existing output is not reused. The fixed accepted archive's actual default should still be checked in the independent receiving evidence; default is selected by the archive-info convention, not read from the input HEAD.

New input admission:
- The separately supplied canonical specification has an independently reviewed CLI SHA256, fixed source repository/input ref/output ref, exact source commit, 81 sorted path/mode/blob/body hashes, exactly 29 Python retirement candidates, and separately pinned source-map, provenance and disclosure bytes.
- Input must be an orphan with exactly the admitted leaf inventory and no extra refs or unreachable objects. Modes allow regular/executable source files only; submodules or symlink source modes are refused. Raw new bodies must match both Git identity and specification SHA256/size and be bounded UTF8 without NUL.
- The output reconstructs a new inert snapshot with source modes, a generated README and the full canonical specification as ORG-SUPPORT-PROVENANCE.json. It explicitly does not claim original commit ancestry.
- Source-map/provenance/disclosure are hashed, not semantically interpreted or independently proven against original org ancestry. This is consistent with the documented human-reviewed specification boundary: their correct relationship and disclosure decision must be independently established before admitting the spec. A digest alone is not approval.
- UTF8/no-NUL checks do not independently detect a text-encoded binary or secret. Full raw disclosure review remains necessary, including encoded content where present.

Effect boundaries:
- Git is fixed to /usr/bin/git with a sanitized environment, network protocols disabled, no inherited agent/token variables, replacement-object behavior disabled, and command hooks suppressed for this explicitly admitted private instrument.
- Source paths reject symlink resolution differences and shallow/graft/alternate custody. Object bytes are checked before admission. No source mutation, network, remote push, unarchive or cleanup operation appears in the public command path.
- Plan writes a new canonical file. Export requires the exact freshly recomputed plan digest, writes INCOMPLETE first, leaves failed outputs for inspection and writes COMPLETE only after payload/ref/closure verification. A subsequent cleanup failure can leave both markers and must still be treated as a failed run. Receiving must require successful signed execution as well as markers.
- Custody checks assume the separately admitted isolated worker controls source/output ancestry during execution. This is not a hostile concurrent same-UID mutation defense and makes no such guarantee.

Reuse verification: all eight source slices named in reused-source-v1.json were compared directly with their original 6a3af437 source bodies and are textually present in the new destination source. This verifies body reuse, not imports or behavior of the new composition; the missing import demonstrates why its own build is still necessary. Adjacent reuse-check JSON records the eight comparisons.

Tests read, not run: independent known Git blob vector; real local Git construction with eleven prior refs and independent source bodies; old raw-body/mode/ref/default retention and orphan/create-only checks; source hash/mode/ref/unreachable-object/parent/collision refusals; canonical/spec/pin/disclosure and public-boundary rejection cases. Test fixture contains only three old objects; actual 7,404-object retention requires the real pinned PLAN/EXPORT qualification and independent receiving.

Verdict at b4f6b3cb: fix the compile blocker, then qualify the exact corrected source and exact reviewed inputs in the isolated venue. No additional concrete closure/ref-retention defect found in this static review. Neither archive execution nor disclosure approval is established here.

