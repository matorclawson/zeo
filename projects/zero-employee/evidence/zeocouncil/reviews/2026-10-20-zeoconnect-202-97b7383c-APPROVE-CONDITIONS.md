# rodriveracom/zeoconnect #202 at 97b7383c (code at da5cdc8b): APPROVE with 2 post_deploy conditions

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: zeoconnect-ui-SOW-31 (routing C4: CSP and headers, session)
Issued: 2026-10-20T16:40Z

## Subject
- PR #202, live head 97b7383cae5dcdec816221fe70af527c9e79c351. Its only parent is da5cdc8b79453ef3ea6ec2a3e136990efe438b0b, and git diff --name-status gives exactly "A changelog.d/202-approval-home-readable-preview.md" (+1 line). That line is accurate.
- Under Architect ruling ans_287fc9fcb75c855a, the da5cdc8b gate stands for 97b7383. Council checked the one-file delta itself.
- da5cdc8b (tree 4c8709e6) is a merge of beca1bf and ea0521c. The UI commits sit on 937e195.
- ea0521c..da5cdc8b changes 9 files: approval_preview.py (new), browser.py, pending_approvals.py (new), approval-preview.css (new), zeo.css, approval.html, home.html, test_approval_preview.py (new), test_home_pending_approvals.py (new).
- No owner code changes (app/broker, app/identity, factory.py), and there is no new dependency.
- At issue: OPEN, MERGEABLE, base 5fa1a3ac (ea0521c plus #201, which shares no file with this PR), lane-precheck PASS.
- verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeoconnect-202-97b7383c-verdict-v1.json, sha256 8b26187fa14e2f739ca40dafd52b0197f3675aac5292840022ad6d3d879d3ee4
- conditions-v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeoconnect-202-97b7383c-conditions-v1.json, sha256 8092d239c50a247c45f5458404fb5ba4490180403f2c4fbce7cdee5e9510c1f3

## Gate attestation (verify-full.log, sha256 0bfd559dc2dc10d0db6ffdd48b62b44890c1dc6c47379592e378ab2cfb4983ef)
- The file is 171694 B, and 13 of 13 SHA256SUMS entries are OK (org-zeroemployeeorg@45dc9a70).
- head da5cdc8b first and last; dirty 0 at start and end; exit 0.
- 2955 passed, 578 skipped (577 local PostgreSQL, 1 SO_PEERCRED; none in the new UI files: test_approval_preview 51 ran and test_home_pending_approvals 9 ran, with 0 skips).
- ZEOCONNECT_REQUIRE_GO=1. Coverage 91.45% against the 90% gate.
- The Go self-test (go vet, go test -race healthkeysync) and the deploy self-test both pass. ruff and mypy pass.
- The run took 16:15:00Z to 16:17:34Z, after the head commit at 15:39:25Z.
- Not inspected: the out-of-tree sitecustomize guard (sha a5503d33).
- The Postgres and RLS paths for the child view are skipped in the gate, so they ran on SQLite only.

## Council render-boundary amendments
- A1: MET. approval_preview.py:16-26 holds the exact policy (default-src none; script-src none; style-src self; img-src none; connect-src none; font-src none; base-uri none; form-action none; frame-ancestors self) plus XFO SAMEORIGIN, nosniff, no-store and no-referrer, on both the success and unavailable responses (browser.py:878, :897). No middleware overrides it.
- A2: MET, on evidence. a2-three-engine-20261020-v1: Chromium 151.0.7922.34, Firefox 153.0 and WebKit 26.5, each at 1440, 390 and 320; 18 of 18 have stylesheetApplies and httpsImageBlocked. The CSS hash equals da5's file. Limit: a synthetic loopback fixture.
- A3: MET (:32-34, :208-216). len <= 200 is checked before fullmatch. Finite hosts app and app-eu1, ASCII digits. HubSpot only. rel=noopener noreferrer with autoescape (approval.html:37). Council's node emulation refused \n, \r\n, userinfo, a port, a query, a fragment, Arabic-Indic and fullwidth digits, 201 characters, lookalike hosts, uppercase, http, a backslash, %31, ../ and a trailing /. It accepted exactly 200 characters and the two valid hosts.
- A4: MET (:181-202). Refusal is layered:
  - a leftover < after removing every <...> refuses, which catches <article>ok</article><p;
  - every token must fullmatch a lowercase allowed tag with only class or data-widget;
  - an element stack refuses unclosed and mismatched tags;
  - the handlers refuse duplicate attributes, non-vocabulary classes, unknown entities, bad character references and stray text.
  The markup is returned unchanged; nothing is ever sanitised.
- A5: MET (browser.py:872-903). The child uses the same secret cookie, signed_in and approvals.view (_holds(owner_only=False)). No query parameter is read. Member parity is tested: identical bytes, application_name None, a decision gives 409. Refusals are tested for no session, an expired or revoked session, an inactive membership, a foreign account, and an expired approval. The parent adds frame-src self only when a preview exists (:831-839).
- A6: MET (:150-190). The whole is at most 24 KiB, the structure at most 16 KiB, and render.html at most 6 KiB JSON-escaped, all before parsing. Lone surrogates are caught. Over a bound gives "Preview unavailable" with no iframe.
- "All-owner pending continuation": no widening. It uses the owner's pending view (owner_only=True, organisations derived from the session), 50 per page, with a regex-checked keyset cursor. Tests cover member, foreign, expired and finished exclusions and the 51st row.
- Kit email_template_id: string or null only; an int is refused (test :114).

## Conditions (post_deploy)
1. child-frame-not-rewritten-by-edge. The child body has no <!--email_off--> markers, so with Cloudflare Email Address Obfuscation on, the edge would rewrite the sender address into a /cdn-cgi/ link plus an injected decode script (blocked by the CSP and sandbox, but outside A4's subset). Today's zone rule 299ddb8f (email_obfuscation off for connect.zeo.ac, applied 15:32Z and read back) prevents that. The condition is satisfied when a real signed-in load shows the sender address in plain text with no /cdn-cgi/ element in the child. Keep the rule while there are no markers, or add the markers with a test.
2. preview-test-follow-up:
   - the exact parent CSP suffix assertion (test :244's removesuffix is a no-op);
   - a child refusal test for another organisation;
   - the home card subject going through the same digest and byte checks;
   - a malformed cursor treated as a user error, not a server fault.

## INFO
- The entity check accepts &amp and &hellip without a semicolon (:104). This is display-only.
- The child's 401 and 404 render its own unavailable page.
- Process: the agent ran gh with the real HOME, because gh would not authenticate under an isolated HOME. git ran isolated. No credential helper, mailbox, ~/.ssh or ~/.codex was read.

## NOT RUN
python3 and pytest (barred here), HTMLParser execution, a browser or Cloudflare run, Postgres or RLS, and a gate of the merge result with #201.
