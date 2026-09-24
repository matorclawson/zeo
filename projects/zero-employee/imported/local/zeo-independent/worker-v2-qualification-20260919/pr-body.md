Worker profile transitions previously fenced scheduling before proving that the
worker belonged to this runtime. This change requires certain ownership before
reservation and rechecks it under reservation before fencing, with negative tests
for missing, uncertain, unreadable and changed ownership.

This is issue #717's first worker-v2 slice: bounded multi-repository admission,
the transition state machine and its existing host/CLI wiring, plus the ownership
correction. It carries the admitted lineage onto main at b696be62 and adds its
required release note. Regression coverage includes host record replacement and
interrupted-transition recovery.

**Live transition remains held.** The host backend does not migrate pinned guest
environment/service inputs or establish the new paused registration. The separate
slice is specified in `docs/acceptance/worker-v2-20260919/review.md`; this PR does
not establish a usable live migration or authorize worker/controller activation.

Qualification results are retained with the exact-source runtime receipt used by
the publisher and App check. Source: 8f0e4beb656bc38fdb62172b2d9bcb25137917d2;
base: b696be62a61561ee78a5d6e13ffbc6478fc7a31d. Independent review is still required.

Authority: https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5743571507

Validation: full isolated `make verify RELEASE_BASE=b696be62a61561ee78a5d6e13ffbc6478fc7a31d` **PASSED, exit 0**. Trusted request `c3b66f1395449abcd62aed087e9dd1694be4519bdd9d30e45d6f3f83550bed36`; log SHA256 `af7fb6264841b0d9786313026397b2637f8abdd2f0b9aa69882102168c0a2f00`. This supersedes the earlier focused-test-only checkpoint in the committed review document. It is source qualification, not live worker qualification.
