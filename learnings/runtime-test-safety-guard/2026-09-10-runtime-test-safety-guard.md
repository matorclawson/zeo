- date: 2026-09-10
  stream: runtime-test-safety-guard
  sow-ref: SOW-6
  kind: gotcha
  genre: learnings
  lesson: >
    A precondition can evaporate inside a helper the test itself never
    inspects, and go vet/go build cannot catch it: the test is
    well-typed and exercises the right code path, it just proves nothing
    because the object under test was never actually there.
  ground: >
    TestPublishVerified_DoesNotFollowTagsEvenWhenConfigured created its
    annotated tag only in the candidate checkout; fetchTarget's own
    --no-tags fetch meant the publisher checkout it pushed from never
    possessed that tag, so the assertion "the tag never reached the
    remote" was true for a reason unrelated to --no-follow-tags. Principal
    named it the third instance of this shape across two streams this
    session (msg_ff2048e1), and the second time in this same stream after
    SOW-4's five malformed digest fixtures. Fixed by fetching the tag into
    the publisher checkout directly and asserting it there before
    configuring push.followTags — establish the precondition, then verify
    the behavior.
