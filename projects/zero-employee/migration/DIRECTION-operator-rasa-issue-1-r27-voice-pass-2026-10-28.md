**Created:** 2026-10-28 · **Last-updated:** 2026-10-28 · **Status:** `ACTIVE` · Applies FEEDBACK-operator-forwarded-rasa-issue-1-r26-voice-2026-10-28.md to r26 (reader draft at 0e39ad89). Amends DIRECTION-operator-rasa-issue-1-r26-2026-10-27.md where they differ.

# Operator direction: Rasa Community issue 1, r27 is one focused voice pass

The forwarded review says r26 is close: it now has news, a useful example, a community contribution and an event. The remaining problem is the voice. r27 is a focused editorial pass, not a rebuild: keep the content mix, remove the publishing-process language, shorten the news and community sections, write the Rasa sections in Rasa's own voice.

## Binding points

1. **Delete the paragraph announcing the section structure.** Empty sections are dropped from the issue, not kept with "nothing this week"; this replaces point 2 of the 18:58Z amendment (the format spec states each section is optional when it has no qualifying item).
2. **Open with a direct welcome** and a one-line "this week" list, as in the review's example.
3. **No forced theme.** Items are interesting for their own reasons; no repeated tie-back to testing.
4. **Rasa's own voice:** "we", "our"; no "Rasa's own claims", "our reading", "Rasa says". Still precise about what is available and what participants do.
5. **News:** each selected development is a short entry: what happened, why a Rasa developer might care, a direct source link. "Our angle" and "What to do about it" go. Every name, release detail and performance claim is checked against its primary source before publication; another newsletter's attribution is not verification. Anything that cannot be checked is cut.
6. **Router feature stays**, setup trimmed, one sentence on the simulated setup; the table label becomes "Command recorded".
7. **Voice takeaway** in plain words, as in the review's example.
8. **Community item** in the review's shape (Samrudha Kelkar's Gemini voice agent: what it is, the one practical lesson about embeddings, the one limitation, the link).
9. **Subject:** "Would your tests catch the wrong tool call?" **Preview:** "A router-testing exercise, a Gemini voice agent from the community, and our New York masterclass." The event links rasa.com/events only (22:46Z ruling stands).
10. Implementation history and verification detail move to the editorial note and the linked material, not the email.

## Owners and times (UTC, 28 Oct)

- **rasa-ops:** r27 reader draft and the editorial note (with the primary-source check of every news item) by 10:00.
- **dt-proofreader:** read of r27 by 11:00.
- **The Architect:** the link on the operator's page after the read.
