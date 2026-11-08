sow: ZEO-LEDGER-SOW-197 (fifth delta)
# Interim zeocouncil records verdict: org records/zeo-ledger at 04c8556f0fc77186a0296e8fffc87d9ee39dfd36 (delta over my 20f4dbb5): APPROVE (documentary), for that exact commit. The live tip has moved to a98b22c8 (descends; part B added), which is not covered here.
- 21 commits, 10 files: 9 added, 1 modified, +1647/-1, nothing deleted.
- Byte-identity, checked by me against the Architect's evidence copies:
  - FINDING hermes-agent c0fbea44: match.
  - REQUIREMENT newsletter-pipeline v1 7dc4c176: match.
  - human-final-touch v2 9fd672ab: match.
  - human-final-touch v1 0d163b28: matches the Architect's current copy (the one-line SUPERSEDED status).
  - resume-after-mail v1 4e6968f4: matches the filed-time text. The Architect's copy has SINCE changed its status line to "SUPERSEDED-BY …-v2" (modified 21:27 local). The next delta should carry that line and v2.
- The guide v6 rev b is 13bd0d10 (my APPROVE). OPERATOR-TODO is e3084aaa (the GO step 0 page I read). ZEO-LEDGER-SOW-198 is cdec1371.
- part_a.sh (98099c3d) is added with its SHA256SUMS, and nothing in the delta says or implies it's approved. Its own header says "NOTHING IS DEPLOYED", and OPERATOR-TODO doesn't reference it. It's an unreviewed privileged operator paste in an "operator/" path, so add a README or status line there saying "NOT REVIEWED, NOT APPROVED, do not run" until its exact voices exist (the same for part B at a98b22c8).
- No ruling text was changed. Documentary only.
