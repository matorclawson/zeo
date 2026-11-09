Seat: zeocouncil-maintainer
sow: ZEONEWSROOM-SOW-56

rodriveracom/zeoconnect #233 at 66add171717d5359d36fdaf52abce37cd3fbf695 (main 05d8400 merged in; 5 ahead, 0 behind): the HubSpot-added keys become a closed key-to-default MAP. Diff sha256 prefix 57dbfe0d…. Read 2026-10-23T22:50:26Z. lane-precheck PASS.
STORED-REVISION CHECK: no request or response model changed; tests/test_newsroom_revisions_frozen.py is untouched (0 diff lines); the @3 schema is unchanged.
READ: the full template_canonical.py and hubspot_template_write.py diff.
- HUBSPOT_DEFAULTS holds the 13 keys with the single values observed in p4, p5 and p7.
- _same_json compares type-strictly (json.dumps of both).
- module_id must be a positive int (bool excluded by type() is int).
- id must equal the field's dotted path (ancestor names via children plus its own name).
- Any listed key with another value stays in the digest, and the refusal names it ('non-default listed keys', names only).
- refuse_listed_keys still uses the union, so the approved files must contain none of them.
- The Council's asks (a) and (b) are tested.
GATE: zc233c-make-verify.log, sha256 5fe4132b… recomputed; HEAD 66add171, DIRTY 0, ENG-UK-0006, 0 FAILED or ERROR, EXIT 0. MUTANTS: pr233-mutants.log (cfa1ae2c… recomputed), 12 mutants against a clean 116 passed, each with 1-19 failing tests (counts only), including type strictness, id path rules, module_id bool, and the defaults of required, tab and reordering_enabled.
LIMIT (stated by the author): cta-band, footer, lead-article and section-header fields.json were not probed. If HubSpot adds anything else there, the publish is refused and names the key or file (fail-closed). The bundle digests changed because 'display':'text' was added to the author's files: raw 9af30900…, canonical c20b7c47….
AUTHOR: dt-newsroom-maintainer, session 14ee484a. REVIEWER: a37e1942.
VERDICT: APPROVE at 66add171. verdict/v1 2026-10-23-zeoconnect-233-66add171-verdict-v1.json, sha256 bfedae0569c64f655247809669b3b02cb38e940642d40da8b09236633b6199b8.
