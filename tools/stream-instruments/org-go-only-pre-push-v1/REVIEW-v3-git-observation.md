**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Preserve original Git objects during org hook qualification

Independent authoring review identified that the previous companion disabled
hooks/global configuration but still allowed Git replacement objects, lazy
fetching and optional index refreshes. This revision selects new inactive
`tools/hooks/pre-push-batch-v6.sh` and `qualify-v2.sh`. Consumed v5/v1 and their
prepared, unexecuted qualification packet remain intact. The installed fixed
hook still selects v3; this revision activates nothing.

Every wrapper Git observation and every helper child now receives explicit
`GIT_NO_REPLACE_OBJECTS=1`, `GIT_NO_LAZY_FETCH=1` and `GIT_OPTIONAL_LOCKS=0`,
alongside the existing sanitized environment, disabled hooks/filesystem monitor,
disabled global/system Git configuration and disabled terminal prompts. Helper
Git descendants inherit these controls through the wrapper invocation.
Fixture-construction Git commands use the same controls. Required fixture
commit/ref writes remain explicit isolated test operations.

The instrument preserves the prior fifteen independent cases and adds a
sixteenth `git-replace-base` case. The original integration base has no debt
exemption; the candidate adds an invalid unlanded ruling and attempts to exempt
itself. A real `git replace` ref points the original base at an independently
created root commit carrying the candidate's complete tree. Reading replacement
objects would substitute both the apparent base debt and diff. The actual v6
wrapper/helper must still fail on `ruling-unlanded`, using original object
identity. The separate original candidate-debt case remains unchanged, so the
new fixture does not replace coverage of the plain base-debt rule.

The sixteen cases must execute against the real Go helper in the approved
isolated image before any behavior claim. Local checks are only Bash syntax,
explicit source diff and whitespace inspection. The new replacement-ref fixture
does not independently prove every Git version's partial-clone network behavior
or index-write behavior. Those controls are explicit source-visible contracts;
the accepted Git toolchain and actual receiving qualification remain relevant.

Principal's selected real-org proof route is a narrowly admitted invocation of
the reviewed, isolated-built, received Go helper on the owned quiescent host
checkout through this exact wrapper and explicit full base/head identities.
This avoids transferring the private org tree to an egress-enabled worker. It
requires completed isolated qualification, artifact/source/digest review and
explicit admission of that bounded host command. No whole-org archive was
created, and no candidate was executed on the host during authoring.

REVIEW-v2-isolated-plan.md describes the superseded unexecuted fifteen-case
packet. A new immutable packet must select v6/v2 and sixteen cases before run;
the old plan's hashes must not be reused to describe new source bytes.
