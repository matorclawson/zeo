# Interim zeocouncil design review, round 8: WORDS-v3 (925d7e07) APPROVE; grant v5-delta (a032b484) APPROVE; Newsroom note v6 (334d3acf) AMEND (citation only). Reviewed by a review subagent of the zeocouncil development seat.
sow: ZEONEWSROOM-SOW-41/42
Round 8 (design only):
- WORDS-v3 (925d7e07…): APPROVE.
- STANDING-APPROVAL v5-delta (a032b484…): APPROVE.
- Newsroom note v6 (334d3acf…): AMEND, only for the word table it cites.
Hashes verified.
WORDS-v3 is self-consistent and complete: every word note v6 and v5-delta use is defined with the same meaning, and no glosses overlap (refused_not_approved is about the grant, refused_not_in_set about the set). The v5 delta agrees with it at :5-8. :9 leaves q75 to the Architect, with no set registering until it's ruled, and :10 has the grant store the literal hash.
Note v6: the substance already matches WORDS-v3 exactly (:10-14 the five words; :19-20 the baselines), but it cites WORDS-v2 (ebd62427) at :1, :4, :6, :8 and :25. Fix:
- WORDS-v2/ebd62427 → WORDS-v3/925d7e07… at :1, :4, :6 and :8;
- :14-15 "requested of zeoconnect" → "glossed in WORDS-v3:9";
- drop :25's point (WORDS-v3:3 removed the duplicate);
- optionally, add v5-delta:9's "no set registers until q75" at :24.
Optional LOWs on WORDS-v3:9:
- under refused_request, "a bound broken" → "a bound other than the caps (those are refused_count_cap)";
- say which refusal wins when an id is both unknown to the provider and outside the set.
Naming nit: v5-delta:10 names policy-hash-reference.md, but v6:26 names policy-hash-reference-v2.md. It's harmless, since the grant never reads either, but name the same file.
The policy itself is v4.3 (3ccb818b), CONFIRMED (ans_62d860e7).
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-list-health-note-v6-words-v3-grant-v5delta.md
