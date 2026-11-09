Seat: zeocouncil-maintainer
sow: zeocore-SOW-43
Record: zeroemployeeorg/zeocore #174 at 5bbe44a53f6f3af6ff87aa0fb2e9558d979573ce (traveller renderer), CHANGES, three items. Issued 2026-10-22T06:11:51Z. Base main cda43a9c; 4 files (+556/-120). The content is my early read of 4455935b (record 2026-10-22-zeocore-traveller-renderer-4455935b-early-read.md), plus one merge of main (322b9d05, no conflict) and a palette commit (CSS and a grid wrapper only).
Holds (as in the early read): Place validated and the only time authority, UTC labelled without it; the Architect's exact freshness wording with his 05:53Z precedence (R3 confirmed 06:08Z: delayed before daily); half-even rounding with no false 0; ISO in details; absences said once; escaping. Palette: every hex value is in the brand tokens.json; no font or image fetch; tables still scroll inside the card. A NEW changelog fragment (renderer-traveller-cards.md).
REQUIRED:
- R1 (unchanged, widget_html.py:403): code = place.code whenever a Place is given, so the flight headline names the traveller's airport even when route.destination is another airport in the same city (EWR shown as "at JFK"). Use route.destination when the source provides it; the Place is for the zone. Test: place JFK, route to EWR.
- R2 (unchanged, line 586, the Architect's rule): "You will make it: <span> spare" carries no assumption. Put the transfer assumption in the same headline ("(assuming a 45 min transfer)"). Test.
- R4 (the Architect's 06:06Z bar; listed as NOT in #174): a DST-boundary test across 2026-11-01 America/New_York, and the weather heading's "times in <zone>" must not mislabel a table that crosses the change.
Evidence noted (not re-run): pre-push log sha256 958f1046... (7058 passed); mutants sha256 59c60797... (13 KILLED at 4455935b; the palette commit is CSS only).
Lane precheck run at this head.
