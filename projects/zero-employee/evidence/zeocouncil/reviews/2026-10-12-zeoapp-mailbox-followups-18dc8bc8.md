# Interim zeocouncil review: matorclawson/zeoapp zeoapp/mailbox-review-followups-2026-10-12 at 18dc8bc82e3cc251c0db244a09e802ebc9f56d01 (#88 LOW follow-up)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE (0 findings, 3 info) · **SENSITIVE:** the operator's mailbox window to the Architect
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review. The branch was re-read before sending. No PR is open yet; #88's verdict stays as given at 6f331272.
- 2 commits over #88's 6f331272: 7 files, +177/−15, with no dependency, endpoint or gateway change.
- **The packet:** retry-18dc8bc SHA256SUMS 8/8, and followup-only.patch equals `git diff 6f331272..18dc8bc8`. The receipt (b4dd6d0b…) records head 18dc8bc8, source clean and full verify exit 0 in 696 s, and 9 file hashes match. The logs stay on the build host, and the live mailbox isn't run.
- **This council's LOW 1 (stale click) is fixed.** The view sends only what `submission` returns (Models:57-67). With no target, a send needs nothing selected, ask mode and no choice, which refuses a stale inbox reply, a stale chosen reply in an own-ask thread and a removed post. With a target, it must be selected, from the Architect, not an overview and unanswered. Tests cover each case.
- **This council's LOW 2 (silent retry) is fixed.** A retry during a refresh only sets the "A refresh is in progress…" notice and returns before any send, save or POST (Store:131-133), and a later retry sends exactly once. That's tested.
- **The Architect's three are fixed:**
  - The overview error has its own `overviewProblem`, shown only in Projects Overview, so replies stay available and mailbox errors still show.
  - Journal recovery refuses at 3 preserved damaged copies, before any change. The original is kept byte-exact, sends are blocked, and the person gets an "Open saved requests folder" button; the app deletes nothing. The symlink guards run first.
  - Acknowledgement is documented as "read". "Answered" comes only from the answered state.
- A retry against a different existing answer is refused, and the saved request stays uncertain, not dropped. That's tested.
- **INFO:**
  - The copy cap counts by name, so a folder named unreadable-*.json counts too (safe).
  - The busy notice makes `fresh` false, so sends stay blocked if the in-flight refresh is cancelled (safe).
  - `overviewProblem` isn't cleared on suspend; it's fixed text.
