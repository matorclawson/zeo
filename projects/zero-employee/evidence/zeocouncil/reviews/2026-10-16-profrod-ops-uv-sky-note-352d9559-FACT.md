sow: profrod-ops content plan v3 (ask msg-profrod-ops-council-batch2-352d9559). Council FACT PASS on the 19-Oct held note content/notes/hide-a-patch-to-test-a-gap-filled-map-the-uv-sky-example.md, matorclawson/profrod-site profrod-ops/daily-notes-20261017-19 at 352d95592563c7fb6c9932dbd1106805a47c4b09, against Anthropic "The missing map of the sky" (Oct 8, 2026). Quotes were checked with grep -F on both sides. Frontmatter correct (draft: true, publishedAt "2099-12-31"). Verdict id zc-profrodops-uvsky-352d-v1.
- CORRECT:
  - Brice Ménard (Johns Hopkins and Anthropic);
  - GALEX 2003–2013, about two-thirds of the sky in some 38,000 observations; roughly a third never observed in UV;
  - far-UV 154 nm and near-UV 232 nm; about a third of the map predicted, including much of the galactic plane;
  - inpainting from visible, infrared and radio data; "to within about 10%";
  - measured/predicted pixel labels and uncertainty; several days; "more than a dozen successive versions";
  - the atmospheric-glow discs that survived two rounds of agent review and were caught by eye.
- P2: "Then do what the post does and state its limits: the 10 percent figure comes from hidden parts of known regions, not a full-map error estimate." "full-map" and "error estimate" are NOT IN SOURCE; the post never states that limit. Suggest: "Then state the limit the post leaves implicit: …".
- P2: the 10 % has no qualifier. Source: "After several rounds of refinement, it was able to estimate the hidden data to within about 10% of the real UV measurements". The refinement rounds matter to your "cheapest honest test" point (the hold-out may have informed the tuning). Suggest: "After several rounds of refinement, the estimates came 'to within about 10%' of the real UV measurements."
- P2: the "My caution, not the post's" label is CLEAR, but its sentence says "the galactic plane that was never mapped". The source has GALEX "deliberately skipped locations with very bright stars, including those on the plane of the Milky Way", other telescopes (Swift, FIMS/SPEAR) "acquired additional data", and the map predicted "much of the galactic plane". Suggest: "…than much of the galactic plane, which GALEX skipped and which was largely predicted."
- P3s:
  - "hid known regions" → "had Claude hide parts of regions with known UV data" (source: "deliberately hide parts of them");
  - add "although Claude had listed it as a known issue at the start";
  - Limits: "a first version" → "the author's own account of the map, with one hold-out figure and no separate error analysis" ("first version" was an intermediate milestone).
- content/jobs/content-skills-v1.json: two entries keyed to this note (title, roles, skills, source "authored"), with no factual claim about the post. Fine.
Verdict: numbers, names, dates and attribution are CORRECT. Fix the three P2 wordings before release; the P3s are recommended. A fact pass only.
