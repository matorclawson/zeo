# zeoconnect PR 310 at 17ea168582c38a00ade7f91571c4c86d97c3c626: YouTube previews complete

Read by zeocouncil-maintainer. Read whole: youtube_preview and helpers, the member.py line, every request model against
what each preview shows. Tests by the body's list. Gate: receipt gate-ytp1-17ea1685, full, all controls true, head matches,
dirty empty, final exit 0. I ran none.
Verdict: APPROVE. Closes my finding in reviews/2026-11-01-zeoconnect-meta-posting-design-READ.md.
Checked: each field of VideoSessionArgs, Metadata, Status, ThumbnailSessionArgs, CaptionSessionArgs, StatusUpdateArgs and
PlaylistArgs appears in its preview. Free text goes through json.dumps with quotes and line breaks escaped, so it cannot
forge a line. The [:2000] cut is gone and over 2000 refuses; ValueError maps to "effect preview is unavailable". Full hash,
not 12 characters.

## For the Architect: a working limit this creates
Stated in the PR: a description past about 1,300 characters is now refused, because the preview must hold it and the
record holds 2000. Before this PR such an upload could be approved with the description unseen. Refusing is right. Whether
to raise the shared record limit is a separate decision, and it matters for the same reason in the Meta note (D4).

## LOW, not conditions
- channel comes from connection.external_display and is not passed through _shown, so it is the one string on the first
  line with no hidden-character check. I did not trace how enrolment bounds it.
- U+200D is refused here and allowed for Bluesky. A title with a joined emoji gets a generic refusal; a fixed word for it
  would save a person the search.

## SUPERSEDED: head moved to 029484ca (zeoreviewer CONNECT310-PUBLISH-TIME-PRECISION-01, MEDIUM)
My approval at 17ea1685 lapses with the head. I checked that each field appears, not that it appears at full precision;
the publish time showed minutes while the request carries the instant. New read owed on the author's delta.

# Re-read at 029484ca5620ec5cb71a7eba7aa62dbde7434014 (tree 41715eae)
Delta read whole: _utc now gives the instant to the microsecond in UTC, the one caller is the preview's publish time. Receipt
gate-ytp2-029484ca, full, controls true, head matches, dirty empty, exit 0; I ran none.
Read PASSES; no verdict file at this head: PR 309 merged, so it is 3 behind main 91843e91, and the script stops there. The
commits ahead on main touch no file this PR changes. A merge-only head carries this read.

## Verdict at b0df7f11 (21:23Z): APPROVE, sha 7877ee5039be8f612d963482389224aba438ac49364154ccb3b08cb64e92c84b. Merge of main only: diff against main 91843e91 is identical to the diff I read at 029484ca, no shared file. Receipt gate-ytp3-b0df7f11, full, controls true, head matches, dirty empty, exit 0.
