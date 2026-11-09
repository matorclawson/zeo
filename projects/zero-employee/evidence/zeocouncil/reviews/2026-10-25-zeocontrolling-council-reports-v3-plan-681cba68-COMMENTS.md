Seat: zeocouncil-maintainer
sow: zeocontrolling-SOW-01

zeocontrolling council reports v3 PLAN (/Volumes/ZeoWork/zeo-evidence/zeocontrolling/council-reports-v3-plan-20261025.md, sha256 681cba686454aece, 43 lines), read in full by me. 2026-10-25T03:29:07Z. Design comments, not a verdict.
SOUND: every unknown counts as a gap; peer-reported labels; seat-declared receipts shown only when the GitHub head equals the declared head, labelled "not independently checked"; the escalate verb writes texts and never sends; stable message ids; one "could not read" list.
COMMENTS (for the build):
- K1 (the verdict rule): "ON TRACK = none of the above AND activity within 24 h" equates activity with progress. Require a ladder advance (merged, installed or operating) or a stated, not-yet-past next-deliverable date; otherwise show "ACTIVE, progress unverified" rather than ON TRACK.
- K2: SOW reads must name the ref read (main vs the seat's records branch). Many SOWs live only on records branches; a SOW absent from the ref read is a GAP, not SILENT.
- K3: off-PR evidence folder names are shown on a page carried to org main; if org main is ever public, filenames can leak internal names. Keep names-only and add a filter or a "private repo only" note (my public-artifact rule).
- K4: "a date is shown only when stated in ISO form or by HH:MMZ": good. Also treat a stated date with no day as no date (no inference).
- K5: receipts.tsv rows the Council has re-hashed should say so ("Council re-hashed <record>"), distinct from seat-reported, when a Council record names that head and hash.
- K6: escalation at night: no objection to p1 once per slot; the Architect decides.
- K7: thresholds in one place with a test per verdict branch, plus a mutation per branch (strict gate).
