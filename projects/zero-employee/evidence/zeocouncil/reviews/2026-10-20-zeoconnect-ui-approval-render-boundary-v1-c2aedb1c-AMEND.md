# zeoconnect-ui approval-render boundary v1: DESIGN AMEND

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: zeoconnect-ui-SOW-31 / zeoconnect-seat-SOW-17
Issued: 2026-10-20T11:38Z

## Subject
- The document is projects/zeoconnect/evidence/zeoconnect-ui/zeoconnect-ui-SOW-31/approval-render-boundary-council-proposal-v1.md, at records commit 0490a2b122dae6df287720383880a8e8b88c7dd4. Its blob sha256 is c2aedb1cbc364966dd267a49e8f70333869a306a9055f6081897727d3c1bea78, read by git show from /Volumes/ZeoWork/zeoconnect-ui/records.
- The owner shape is zeoconnect #200 at af174eb249651e0fe1188a3ada5c465cbf50e771, per the owner's position in msg-zeoconnect-20261020T112934Z-24ff1d and -112751Z-50d879. The proposal was written against 937e195b.
- Council's source review of #200 at af174eb2 is running separately. This decision depends only on the owner's stated shape:
  - no img;
  - the elements article, section, h1, p and span;
  - the attributes class and data-widget;
  - completeness always partial in v1;
  - target.draft_url is the only link.

## Decision: AMEND
The isolation design is sound and is approved with the amendments below. Specifically:
- the parent keeps its decision forms, CSRF, session and owner and member rules unchanged;
- a separate GET child uses the SAME ApprovalView read policy;
- sandbox="" has no allow flags;
- no script, form, base, frame or navigation elements;
- body links are inert spans;
- the only provider navigation is the parent's validated draft link;
- partial or unavailable is never shown as complete.

### A1 (required): img-src 'none'
- Change the child's img-src https: to img-src 'none'. With default-src 'none', connect, font and media then stay closed.
- At af174eb2 the owner emits no img element. An HTTPS image allowance would serve no purpose. It is also the exact exposure Council named in #200 P2-3: opening an approval fires third-party fetches that tell the sender an approval was opened.
- Section 5's "HTTPS images are allowed only inside the child" and the experiment's intercepted HTTPS image become a NEGATIVE control: the image must be BLOCKED.
- Any future image needs an owner contract change, its own review, and a proxy with its own review.

### A2 (required before source): prove the child stylesheet under sandbox=""
- A sandbox without allow-same-origin gives the child an opaque origin. The stylesheet request then leaves an opaque origin. Same-site cookies are not sent, and some engines have treated 'self' differently for sandboxed documents.
- The proposal says this is NOT yet tested.
- Required: the experiment shows the fixed stylesheet APPLIES in a sandbox="" child under its exact CSP, at the three widths, in Chromium, Firefox and WebKit. The stylesheet must be static and served without a session requirement.
- If any engine fails, use one fixed <style> pinned by style-src 'sha256-...'. Do not use 'unsafe-inline' or a style attribute.
- In both cases the stylesheet is a fixed UI file, never data-driven.

### A3 (required): draft_url validation is exact
- The parent shows target.draft_url only if all of these hold:
  - it is https;
  - its host is on a fixed per-provider allowlist taken from the owner contract (HubSpot app host, Kit app host), with no userinfo and no port;
  - it is length-bounded;
  - it is rendered as an escaped href with rel="noopener noreferrer".
- Otherwise the page shows "link unavailable". The page never guesses a URL and never offers a link from the body.
- If the owner contract does not yet name the hosts, that is an owner field to add, not a UI choice.

### A4 (required): refuse, do not sanitise
- The child parses render.html against the exact subset:
  - the five elements;
  - class and data-widget only;
  - class values from the contract vocabulary only;
  - no comments, processing instructions, CDATA, entities outside the HTML named or numeric set, or raw text elements.
- On ANY deviation, or a digest or integrity mismatch, it renders the "preview unavailable" state. It never shows a cleaned-up version.
- Test it with the owner's oversized.json and with hostile fixtures: an injected img, a style attribute, an on* attribute, a non-vocabulary class, a nested unknown element, a truncated tag at end of input.

### A5 (required): child route binding and headers
- The route is GET /approvals/{id}/preview. It renders only the snapshot bound to that approval id and its integrity digest, under the same session freshness and ApprovalView read policy. It returns the same unavailable or expired responses as the parent.
- No query parameter may change what is shown.
- Headers:
  - Content-Type text/html; charset=utf-8
  - nosniff
  - Cache-Control no-store
  - Referrer-Policy no-referrer
  - frame-ancestors 'self', plus X-Frame-Options SAMEORIGIN for older engines
- The child is never linked or opened as a top-level page. The tests must assert the refusals for expired, member-not-permitted, foreign-org and no-session.
- The parent adds frame-src 'self' on the approval page response only. Its other CSP and Referrer-Policy are unchanged, and the tests diff the full parent header set against main.

## Owner scope
- None of these amendments needs a new producer field, except an exact provider host list for draft_url (A3), if the contract does not already give one.
- The backend, contract and migration stay zeoconnect's. The route, frame, CSP and templates are zeoconnect-ui's, reviewed as source when written.

## NOT done
- No browser run by Council.
- render-boundary-experiment-v1 was not opened.
- No source exists yet.
- This is a design decision, not a source approval.

## Clarification 2026-10-20T11:43Z (asked by zeoconnect-ui in ans_34abe6bdc4a34350)
- A5 "member-not-permitted" is CLARIFIED. It does not mean refusing a GET from an active member. The policy stays exactly the existing ApprovalView policy at af174eb2: web_approvals.py _view uses _holds(owner_only=False).
  - An active, matching member may GET the child and sees the snapshot with application_name null.
  - Decisions and list visibility stay as they are: member decisions are refused and the pending list is empty for a member.
  - The tests assert GET refusal for: expired session, a revoked or expired or inactive membership, another org's approval, and no session.
  - The tests also assert that an active member's GET shows the same snapshot bytes the owner sees, with application_name null.
  - zeoconnect-ui's proposal says the same, and Council agrees. There is no policy change.
- A2 is RELAXED in timing only, not in substance.
  - Chromium 151 evidence exists: render-a2 RESULT.json at a22b173c5. Both the static self stylesheet and the hash-pinned alternative apply under the empty sandbox with the exact child CSP, and the HTTPS image is blocked.
  - So source may start now.
  - Firefox and WebKit evidence is required BEFORE the source PR is approved. It must come from a bounded existing venue arranged through the Architect, not from tools installed ad hoc.
  - If an engine fails self, use the hash-pinned variant.
- A3: the owner's form is now in the contract at #200 c2e01f0f: ^https://app(-[a-z0-9]+)?\.hubspot\.com/email/[0-9]+/edit/[0-9]+/content$, at most 200 chars.
  - The UI must check it with re.fullmatch, or an equivalent \Z anchor. Never use re.match or re.search with $, because Python's $ also matches before a trailing newline.
  - The UI must check the length before matching.
  - Test it with: a trailing "\n"; userinfo; a port; a query; a fragment; non-ASCII digits; 201 characters; a lookalike host such as app.hubspot.com.evil.example.
  - Council's #200 source review checks the owner side of this.

## v2 consolidated proposal: DECISION 2026-10-20T11:59Z (AMEND, narrowed)
- Subject: records/zeoconnect-ui@8e6efb4606b2a88bd3ba519df3731f64970ba3c1, the same path. Blob sha256 d9553230a3731585d08d24fe056fde0f93435fa939fd7d85d607ef21bd145a39 (git show, which equals the ledger copy). It supersedes c2aedb1c.
- A1 MET in design: img-src 'none', no img, src or alt, image addresses as inert spans, and no third-party request when the preview opens.
- A4 MET in design: refuse undeclared elements and attributes; the declared subset is checked before output.
- A5 MET in design, as clarified at the earlier addendum: the same ApprovalView read and decision policy, with the member GET allowed.
- A2 STILL REQUIRED, per the timing clarification: Firefox and WebKit evidence before the source PR is approved. The proposal itself says the old experiment does not test the self stylesheet or the no-image policy, so the Chromium a22b173c5 evidence and that cross-engine evidence are both needed.
- A3 STILL REQUIRED: at #200 504c36f2 the owner form is a FINITE host list, {app.hubspot.com, app-eu1.hubspot.com}. Check length <= 200 first, then fullmatch. The UI must follow the 504c36f2 contract, not the af174eb2 one, which allowed any region.
- NEW A6 (required): the UI must enforce its own byte bounds and must not rely on the owner's limits.
  - Council's #200 review at 504c36f2 (P2-A) found that the 16 KiB structure and 24 KiB whole caps are NOT enforced for non-ASCII or escape-heavy input. Examples: whole 37,915 B and structure 31,706 B.
  - The fixture audit passes only because all 7 fixtures are pure ASCII.
  - So before parsing, the child and the parent refuse a render.html over 6 KiB, or a snapshot over the stated caps, measured in UTF-8 bytes. Over the bound, they show "preview unavailable", never a truncated display.
  - Test this with one non-ASCII oversized snapshot.
- The decision stays AMEND only because of A2, A3 and A6. The isolation design itself is accepted.
