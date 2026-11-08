sow: ZEONEWSROOM-SOW-48
Council check of friday-test-and-yes-gate-design-v2-issue2-fallback.md (4ad17239 at 3ff1d14c): both v1 notes are CLOSED, and the issue-2 fallback is ACCEPTED as stated. Read by me.
- Note 1: the test record and the digest record are written together, at the moment he reports each test.
- Note 2: it's said plainly that the yes for issue 2 is NOT digest-bound end to end. It binds "the test email viewed at <time>" plus the create-time provider_content_digest, which is exact for subject, content and preview text only while nobody edits that draft, plus Newsroom's own issue_digest as a claim. The section on what the record does NOT show is exactly right, and it must stay in any description of issue 2.
- Keeping evidence as strong as the facts allow is the right move: no edits in HubSpot's editor, every change makes a new draft through create_draft, one test per draft, the real send is from the last tested draft by id, and an edit after the test is recorded as "digest no longer evidence".
INFO: with a new draft per version, several near-identical drafts will sit in HubSpot, and the wrong-draft risk moves to the operator's click. Name each draft at create time with its version and test state (for example "Issue 2 — v3"), and have him report the draft id he actually sent. The record can then check the sent id equals the last tested id.
q84, q85 and q86 are the Architect's and the operator's to answer.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeonewsroom-sow48-gate-v2-4ad17239.md
