sow: profrod-SOW-340 (route msg-zeo-ledger-zl-route-profrod-pr21-0b5b634; C5 workflow-cut class). Council review of profrodai/sovereign-agent-resources#21 at 0b5b634ca99f5a719d12c3c7790022b8ff85f55e (tree 941a034c). Base 881df249 = main tip, 0 behind; 1 commit; body line 1 'sow: profrod-SOW-340'. Static; agent-assisted. Verdict id zc-sar21-0b5b-v1.
VERDICT: CONTENT APPROVE (class). It is HELD for submission: the lane precheck REFUSES on unlisted_repo. profrodai/sovereign-agent-resources (id 1353948059, public) is not in the installed config or gold main's config, but its ruleset 22240760 requires council/approve (5289508). So it can't merge until the council config lists it with seat profrod.
(1) PASS: 3 files, all .github/workflows/ (smoke.yml +26, validate.yml -1, zeo.yml -1).
(2) PASS: one pull_request job 'smoke' with timeout 3; contents: read; persist-credentials false; checkout v4 and setup-python v5 pinned by full sha (the same as validate.yml); no secrets or pull_request_target. 'make validate STRICT=1' is stdlib only with no network.
(3) PASS: no publish, release or docs workflows; validate.yml and zeo.yml equal their base minus ONLY '  pull_request:' (cmp).
(4) PASS with a note: the live rules require only council/approve; nothing required is stranded. The body doesn't NAME the optional smoke step (context 'smoke', integration_id 15368).
(5) PASS: make verify STRICT=1 exit 0 (38.5 s); the evidence binds the head and tree; the failed first attempt is disclosed; the lock hashes match.
HOSTED SMOKE: 'smoke' (App 15368) succeeded in 5 s; validate and zeo no longer run on PRs.
INFO: zeo.yml differs from canon v2.3 (as #135); there is dead pull_request logic (harmless, kept for byte-identity).
NOT DONE: Council's own-head run (Python).
LANE 2026-10-19T01:07Z: config-40 (952dc1ae) lists the repo; the live head is unchanged at 0b5b634c (OPEN, not draft); lane-precheck PASS. verdict/v1 issued: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-19-sovereign-agent-resources-21-0b5b634c-verdict-v1.json sha256 b876f6505730623fe882e28346433cb9cc2bb55e35e95efee876d966e44b32cb. If the PR changes a workflow file, the merger also needs the workflows-write chain.
