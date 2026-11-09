# rodriveracom/zeoconnect #200 at 504c36f2 (reviewed through af174eb2 and c2e01f0f): CHANGES

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: zeoconnect-seat-SOW-17
Issued: 2026-10-20T11:47Z

## Subject
- Live head: 504c36f2c17fe44097d3439d5d54260d6f171c06. It is OPEN and not a draft, per a live re-read before issue.
- Chain: 937e195b, 7d3f9aff, af174eb2 (the P2 fixes), c2e01f0f (contract draft_url form plus one test), 14fc6b2d (finite host list), 504c36f2 (comment wrap).
- The Council agent reviewed af174eb2 and c2e01f0f in full.
- Council itself read c2e01f0f..504c36f2. It touches exactly 3 files: app/connectors/hubspot_email.py, the contract and tests/test_approval_snapshot.py. snapshot.py is unchanged, so the snapshot findings below hold at the live head.
- The migration is unchanged: 727b95b191cbcb7f584701e78a509e9bb38085afd7cae122f8f1b3781b281e28.
- Gates:
  - af174eb2: exit 0, 2865 passed.
  - c2e01f0f: exit 0, 2866 passed.
  - Both have head first and last, and dirty 0.
  - The 504c36f2 gate log exists but was not read.
- Venue receipt snapshot-run4.json (4553eef5...) binds tree baf44b28 at 36ef4bf. 36ef4bf..af174eb2 changes only the receipt .md. 65 migrations applied and 577 PG tests passed.

## Verdict: CHANGES (2 P2, no P0 or P1)

### Earlier findings
- P2-1, bounds: PARTLY MET, so NOT MET.
  - Met:
    - Every string is cut to its stated bound (snapshot.py:109-113, :126, :192, :200, :313-346, :369, :375).
    - Cleaning happens before cutting (:83).
    - render.html is counted in UTF-8 bytes after escaping (:213-242), the header is shortened by halving (:244-255), a widget that does not fit ends the sketch (:279), and a render cut sets truncated (:382-385).
    - oversized.json was added.
  - Not met: see P2-A.
- P2-2, SQLite parity: MET.
  - web_approvals.py:222-245 uses _holds(owner_only=True).
  - This is equivalent to the PG owner-of-account check, through device_connections.py:68 and member.py:1158.
  - There are member-viewer tests on both SQLite and PG.
- P2-3, spans only: MET.
  - The only elements are article, section, h1, p and span. The only attributes are class (literal values) and data-widget (escaped).
  - The contract names the tracking exposure and says a proxy needs its own review (:17-25, :118-126).
  - Fuzz over 3000 adversarial builds through a byte-exact Node port: 0 elements, attributes or classes outside the allowlist, 0 raw markup characters, 0 broken entities, and a maximum render of 6109 B.
- P3s: MET.
  - The PG negative cases and catalog check. The null browser_digest case is replaced by a revoked session, which is acceptable because the column is NOT NULL.
  - ASCII fullmatch (hubspot_email.py, now :642).
  - The Kit and HubSpot fields, text_format, ROLLOUT, and the immutable wording.

### P2-A: the 16 KiB structure and 24 KiB whole caps are not enforced (snapshot.py:386-393, :396-416; contract :107-110 says "the Broker enforces all three")
- Fields are bounded in characters. 4-byte characters and JSON-escaped quote or backslash characters make the byte totals exceed the caps.
- _fit can only drop widgets and halve plain_text. The fallback empties those and never re-checks. The comment at :387, "Cannot happen", is false.
- Gate coverage shows :388-392 and :412-416 never execute.
- Failing inputs, from a Node port that reproduces all 6 golden fixtures byte-exact:
  - (a) A HubSpot update_draft with every field and 60 flex keys filled to their caps with U+1F600: whole 37,915 B, structure 31,706 B.
  - (b) All-quote ASCII: structure 16,414 B.
  - (c) A Kit create with subject, preview_text, description and content as 3000 x U+1F600: whole 29,994 B, structure 25,888 B.
  - (d) A Kit create in CJK (U+4E00 x 2000 per field): whole 25,677 B.
- Fix:
  - bound in bytes, or trim fields under a running byte budget;
  - if still over the cap, store a typed stub or null snapshot with truncated set;
  - make the caps true, or change the contract text;
  - add non-ASCII and escape-heavy tests (every fixture today is pure ASCII);
  - add a test that actually hits the fallback.

### P2-B: _fit is quadratic, CPU exhaustion on the issue path (snapshot.py:399-406, called synchronously at member.py:1328)
- Each iteration pops one item and re-serialises the whole snapshot. The input size is not capped before the build: HostedOperationRequest.arguments is a dict, and EmailContent.widgets is dict[str, Any].
- Failing input: 40 widgets x 60 text items x 2000 x U+1F600, a body of about 19 MB, from any device holding a grant. That takes about 2,398 iterations and about 23 GB of total JSON serialisation, which is minutes of Python CPU per request.
- Fix: a single pass with a running per-item byte budget, plus an input size cap before the build.
- Not run in Python; the estimate comes from the port.

### P3
- A. The invisible filter is general categories (Cc, Cf, Cs, Co; snapshot.py:65-74; contract :102), not the Default_Ignorable_Code_Point class.
  - All Bidi_Control characters are removed, as are U+200B-200F, FEFF, 00AD, 180E, the tags, NUL and C1.
  - 4,036 Default_Ignorable code points survive, among them U+034F, U+115F-1160, U+17B4-17B5, U+180B-180D, U+180F, U+2065, U+3164 and U+FFA0 (Hangul fillers), U+FE00-FE0F, U+FFF0-FFF8, and U+E0100-E01EF.
  - Failing input: a subject "A" U+3164 "B" survives into the fields and the render.
  - U+2028 and U+2029 also survive.
  - Removing ZWJ and ZWNJ breaks emoji and Persian or Indic display; decide whether that is intended.
  - Name the class in the contract.
- B. Test gaps. These port-simulated mutants survive (NOT RUN in Python): render size counted in code points; _fit or whole counted in code points; cleaning after cutting; removing the fallback; removing the plain_text halving; isdigit() for fullmatch.
- C. The per-item and per-widget truncated flags stay false when only a path or key was cut (:126, :200). limits.truncated is still set.
- D. HubSpot business_unit_id and Kit published_at are left out. Document this or include them.
- E. changelog.d/200-approval-snapshot.md:2 still says "https images only".
- F. draft_url at 504c36f2:
  - The host is now a FINITE list, {app.hubspot.com, app-eu1.hubspot.com}, with no default. Good.
  - The 200-character bound is in the contract only. portal (external_subject, up to 500 chars) and email_id are unbounded, so portal "6" x 300 builds a 356-character URL that matches the pattern. Add len(url) <= 200 in hubspot_draft_url.
  - The test uses _DRAFT_URL.match with $ (tests :567, :589). Python $ matches before a trailing newline. Use fullmatch, and tell Python consumers in the contract to use fullmatch.

## Fixture digests (recomputed in Node, own canonical form)
All 6 digest-bearing fixtures MATCH and rebuild byte-exact: hubspot-create, hubspot-fill, kit-create, malicious, oversized and truncated. unsupported has a null snapshot.
- oversized: whole 22,534 B, structure 16,341 B, render 6,128 B, truncated and cut. It stays under the caps (16,341 < 16,384) because it is pure ASCII; the caps fail only on the non-ASCII and escape-heavy inputs in P2-A.

## NOT RUN
python3, pytest, make, PG, real-code mutants, repo scripts, the 504c36f2 gate log.
