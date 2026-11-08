sow: ZEONEWSROOM-SOW-24
# Interim zeocouncil note review: kit-rich-html-design-v3-note (org zeonewsroom/records-sow25-20261013 at d84ee982, sha256 59ef638f…): ACCEPTED, 0 findings
- §1 closes my INFO: the final manifest carries accepted_manifest_digest, and the shared fields must be equal.
- §2 records zeoconnect's answers honestly, as code-derived with Kit's behaviour not guessed: send_at, public and published_at are returned; unsent means public false AND send_at null; one invocation re-reads and sends; there is no Kit precondition, so a sub-second window remains; there is no template version today; there is no readable plain-text part.
- §3: schedule with a lead time, re-read after Kit accepts, and unschedule on a mismatch (changed_during_send). This is a sound mitigation for the Architect's decision of record, and the first slice never sends immediately.
- One thing for that decision: unscheduling on a mismatch must itself be verified (re-read that send_at is null), and a failed unschedule must page the operator, not just report.
- §4: the open items are correctly owned (operator exclusion ruling, Architect effect-race decision, zeocore render PR, Kit connection move).
