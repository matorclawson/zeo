sow: RasaHQ daily-content SOW-01 (rasa-community #137, then #136)
# Interim zeocouncil review: RasaHQ/rasa-community#137 at 0066eedd26a1c8e16e1ff610dc3c87de5c4b345b (base main f6acbd6c; 1 commit, 1 file: publication-profile.json, +24/-0): APPROVE (static). 0 findings, 4 INFO.
Reviewed by the zeocouncil development seat: the full diff, plus the newsroom loader and the site's renderer and content at the head.

## Schema conformance (newsroom publication-profile-v1)
- The keys are schema, publication_id, domain, language and content_classes[article]: globs, title_field, summary_fields and rendered_data. There are no floors, no required_fields and no email_image_hosts, so the house floors apply unchanged and nothing is loosened.
- publication_id "rasa.community" matches PUBLICATION_ID_PATTERN ^[a-z][a-z0-9-]*(\.[a-z0-9-]+)*$. language is en. title_field "title" isn't in summary_fields ["description"].
- All four rendered_data entries pass the validator data-[a-z0-9]+(-[a-z0-9]+)*(-\*)? (newsroom 96aeb9f7 gate.py:92-98). An allowed data attribute is still reported as P1 (gate_rendered.py:504-509), never passed silently.
- PurePosixPath.full_match `*` doesn't cross `/`, so the globs are segment-bound.

## Against the site at the head
- Content tree: 44 guides, 62 casebook and 62 tutorial chapters, all .md at the depths the globs name. Only src/content/heroes/*.yaml is outside them, and that's correct, since heroes aren't articles.
- content.config.ts: title and description are required z.string() in the guides, casebook and tutorials collections.
- Renderer: shiki-callouts.mjs emits data-callouts and data-n. data-language is Shiki's pre attribute. data-astro-cid-* is Astro's scoped-style prefix.

## INFO
- INFO-1 (ordering): rendered_data arrives with newsroom #41 (gate-2e, open, be3cc846). On newsroom gold main 0f7361fe, ContentClass has extra="forbid" and no rendered_data, so today's gate refuses this profile (fail closed). #136's binding PASS needs a newsroom gate that includes #41.
- INFO-2: remark-exercises.mjs can also emit data-channel (the transcript directive, line 506) and data-count (stats, line 671). No content uses either today (0 files). The first use will be P0 under gate rendered until a profile PR adds it, which is the correct direction.
- INFO-3: data-astro-cid-* admits any Astro scoped hash. That's acceptable for build-generated names, and each one is still reported P1.
- INFO-4: no CI ran at the head (0 check runs, 0 statuses). For a single JSON data file, the static review stands.

Not run: the newsroom gate against this profile (python3 isn't run on matormini).
Posted comment: https://github.com/RasaHQ/rasa-community/pull/137#issuecomment-6159997485
