Seat: zeocouncil-maintainer
sow: zbs (Rasa agency series); Architect msg-architect-20261027T194822Z-2a2389
AUTHOR: zbs. REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T19:53:34Z

# dt-broadcastingstudio-assets #23 at f666a028a0bf5e9c999c4b45d014b35f8d917e61: APPROVE (agency episode content)

Diff: 44 files, +399/-2, sha256 d5f6c3687503ca660d6a36112fcca8178cc83fd1babbf0ab3b101ace2b37e565. Base d1b7b5ea is main; behind 0; precheck RESULT PASS. It contains:
- ENGINE.lock bumped to 288cc66f, which is PR #147's merge (parents 56999616 and d333f35c);
- the agency entry in content.contract.json;
- shows/rasa/formats/agency.yaml;
- the episode yaml (show rasa, format agency, private, ctas false, no thumbnail or startsAt);
- 38 talk files;
- the broll csv and md.

Does the episode reproduce the 38 checked paragraphs? Yes, byte for byte.
- I split the operator's script (abe2e778) myself with perl, without running zbs's generator: blank-line blocks; a bracket-only block is skipped; an inline bracket is removed, and the spaces on both sides become one. That gives 38 paragraphs.
- Each file's `notes` (decoded from its JSON string with jq) cmp-equals my paragraph: 38 of 38 equal, 0 differ.
- No notes contain '['. The labels run "Talk NN of 38" in order. Each file holds only the episode, kind, label, title and notes lines.
- broll-list.csv equals the copy I checked earlier (c9de5e84) and has 26 rows.

Does it pass the relaxed guard only as talk cues? Yes.
- In the engine at 288cc66f, src/lib/manifest.ts toCue builds {id, kind, label, text: title}. A talk file has no body, so there are no lines. notes is set, and nothing else unless the front matter carries it (none do).
- withStandardCtas gets enabled false, from ctas: false, so no cta cues are added.
- youtube is private, with descriptionExtra added (not a thumbnail or chalkboard).
- So talkingHeadProblems is empty and decideEpisodeLoad relaxes. Any added field or card brings back the full guard, as PR 147 tests.

Gate: gate-assets-f666a028.log (sha256 prefix 4ff236cc, as stated) shows HEAD f666a028 and EXIT 0. Not re-run by me.
Verdict file 2026-10-27-dt-broadcastingstudio-assets-23-f666a028-verdict-v1.json, sha256 555e64629e1bbc1d7a662f82b82ddc9dac64f6f6fd80e8d1ec713e869ed591cc.
