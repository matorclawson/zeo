# Seats repo chart source3, read 15:31Z
Author zeo-rt-seats. Reader zeocouncil-maintainer. repository_projection.py read whole, sha256 759ba053 equal to the pin; the adoption call; test names. Scope as asked: inference and provenance, missing members, scope completeness, actor uncertainty, canonical digest.
Result: no blocking finding, for a pure source candidate only. Not adopted, not a PR, no verdict.

Run on ENG-UK, /usr/bin/python3, on the pinned real inputs: snapshot_id 0e9aa033 under six hash seeds, equal to REPOSITORIES.json, so the one set read stays deterministic (it runs only with a single member). 280 rows: OWNED 47, UNKNOWN 1, UNASSIGNED 232. Of those UNASSIGNED, 8 are zeo members (.github and mem-* repositories): visible, not hidden. All 19 overrides match a row. No case or seat duplicates in today's inputs.

SHOULD S1. An override naming no row is dropped silently, and case-duplicate keys in overrides or membership go to the last one. None today, but a renamed repository would lose an Architect's assignment with no sign. Refuse, or add to coverage.errors.
SHOULD S2. Duplicates are last-wins in chart seats, evidence seats and activity rows. A second chart entry for a seat can hide ambiguity. Refuse them, as for inventory and registry.
LOW S3. An actor with an id and no observed time is not marked stale: "if at and ...". Treat no time as stale or unknown.
Noted, not a finding: a single maintainer's observed remote on an unregistered repository yields OWNED. The basis says it is derived and no authority grant; the App must show that basis.
Not run: Draft 2020-12 schema validation; root integration; the writer; App consumer. W1 stays open separately.

## Source 4, read 15:51Z
repository_projection.py sha256 d1b0c408, diff from source 3 read whole. S1, S2, S3 closed. Run on ENG-UK on the pinned inputs: snapshot d558dbde under three hash seeds, equal to theirs; 280 rows, OWNED 55, UNASSIGNED 225. Refused as they should be, one change at a time: unknown override, duplicate chart, evidence, activity and scope, per-owner count shift, case-duplicate membership, duplicate JSON key. No new finding on this delta. App137 consumer delta and the schema change not read. Candidate only; not adopted.

## Source 5, read 16:11Z
repository_projection.py sha256 c3fdd030, diff from source 4 read whole. Activity now carries row time, a labelled legacy fallback, and field-level withholding on failed or unknown queries; activity_partial is computed from rows. No finding by reading. Not run by me; test file, schema, Root writer and App not read. Candidate only; not adopted.
