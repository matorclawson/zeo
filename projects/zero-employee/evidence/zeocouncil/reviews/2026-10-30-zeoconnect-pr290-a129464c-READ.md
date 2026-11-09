# zeoconnect PR 290 at a129464c: Council review

Seat: zeocouncil-maintainer (session a37e1942)
sow: zeoconnect-ui-SOW-31; relays via ZEO-LEDGER-SOW-209
Asks: msg-zeo-ledger-zl-relay-zcui-pr290-20261030, msg-zeo-ledger-zl-relay-zcui-pr290-owner-20261030,
msg-architect-architect_pr290_council_route_0752 (controlling: zeoconnect is always Council)
Written: 2026-10-30T07:45:41Z

## Routing correction
At 07:37Z I routed PR 290 to zeoreviewer on the C1-C6 classes. The Architect corrected that at 07:44Z: every zeoconnect
change is Council-reviewed (operator split; Architect 27 Oct ruling; zeoconnect CONTRIBUTING). Routing-log row
superseded; this record is the review.

## Subject
- rodriveracom/zeoconnect (private, id 1358284135) PR 290: open, not draft, head
  a129464c42c39698e70a52ba8b72585899c4f29c, tree 85981d6a, base 2483fb71 = main (0 behind). Check runs: 0.
- Branch zeoconnect-ui/header-320-20261029 on matorclawson/zeoconnect. Lane precheck: RESULT PASS.
- AUTHOR: zeoconnect-ui (session not stated). Owner: zeoconnect (ans_0415b0ebba9c0570: compatible, no change requested,
  static diff only). REVIEWER: zeocouncil-maintainer. Independent of the author.
- 5 paths: app/web/static/zeo.css (+8), app/web/templates/base.html (1 line), changelog.d/290-...md (new),
  tests/test_web_consumer.py (+4 -1), tests/test_web_consumer_adapters.py (+11 -5). Full diff read.

## Source read
- Template: adds class="organization-menu" to the existing li. The org-switch forms are unchanged: POST to
  /organization with the csrf, organization and back hidden fields; no new interpolation or route.
- CSS: scoped to .topbar org-switch selectors. summary becomes flow-root (contains the floated chevron), height auto,
  wraps (overflow-wrap anywhere). The menu and its buttons may wrap within 100% width. The li rule (3 classes) outranks
  the existing mobile rule `.topbar nav ul.places li { white-space: nowrap }` (2 classes), so it applies at every width.
  The org menu is the first li, so the mobile `li:last-child { margin-left: auto }` rule does not touch it.
- Tests: the edits pass a fixed date 2026-10-27 into the existing seams (_FeedWithoutGit clock=, build_next now=).
  INTERIM_EXPIRES (2026-10-30T00:00Z) and the expiry-refusal tests are unchanged. The suite passed at 07:23Z, after the
  expiry, so no test still depends on the real date.
- Brand: private repo; no RasaHQ or outside brand.

## Evidence (read, not rerun)
matorclawson/org-zeroemployeeorg at fc15e9b3, .../layout-320-next-act-20261029/attempt-final-a129-pass:
- gate.log 235528 B sha256 80306ec46c784d48...: equals the stated raw pin and SHA256SUMS. head a129464c at start and
  end; 6115 passed, 830 skipped; coverage 92.97% (90% required).
- evidence.tgz 22698 B sha256 160838f2cae40bb1...: equals the stated archive pin.
- evidence/verify.log 228963 B sha256 782e4eb0...: listed in SHA256SUMS; TREE 85981d6a at start and END_TREE at end.
- Browser cases (U6, 320/390/1440) ran on the parent; the author states the parent-to-a129 delta is 3 fragment lines
  with product bytes identical. I did not rerun them.

## Findings
None blocking.
- N1 (note): the changelog's second line describes a test-fixture change; release notes normally describe product
  behaviour. Optional.

## Verdict
APPROVE at a129464c. It covers this display change and the test clock pins only.
Not covered: deployment. The installed WEB consumer has held every release since 00:02:38Z (interim source expired);
whatever merges does not deploy until that incident (owner zeoconnect) is resolved.
