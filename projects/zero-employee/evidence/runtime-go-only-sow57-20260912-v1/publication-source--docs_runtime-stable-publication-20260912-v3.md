**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DRAFT

# Publication descriptor ownership and draft visibility correction

This addendum corrects the source described by `runtime-stable-publication-20260912-v2.md`; that consumed document remains unchanged. Independent review of commit `137cd256db3b79562eaece8c0bec6230014808ab` found RP1: passing a retained `*os.File` directly as an HTTP body transfers its `Close` operation to `net/http`. The ordinary successful upload would therefore close an input before its post-upload digest check, leaving a partial draft.

The upload now uses a bounded `io.SectionReader` over the retained descriptor. It has no `Close` method and uses offset-independent `ReadAt`, so HTTP neither acquires descriptor ownership nor shares the seek offset used by independent digest checks. `inputs.close` retains sole responsibility for closing the files. A new actual-HTTP publication control checks every retained descriptor and digest after successful publication, then confirms the input owner closes each descriptor. The existing complete publication and uncertain-outcome tests remain unchanged. No host candidate build or test was run; Principal isolated qualification is still required.

Recovery clarification: GitHub's release-list API includes draft releases only for callers with push access. `reconcile` sends GET requests only, but its credential must nevertheless have the visibility needed to observe drafts. A weaker public/read credential can report `NOT_OBSERVED` while a draft exists. That outcome never grants retry authority. For an uncertain attempt, retain the original plan and use an already authorized credential with draft visibility; do not create a new token, mutate a draft, or rerun publication as an inference from absence.

The fixed repository, protected settings and helper admission, canonical plan, eighteen-asset publication inventory, expiry, no-retry behavior, immutable readback and independent production activation boundary are unchanged. Review custody: `/tmp/runtime-stable-publication-independent-review-20260912-v1.md`, SHA256 `1049038d2a6db12e4d5132fb2e3cb673d12f2b7b9353d379aae49f5a5a7f26f6`.
