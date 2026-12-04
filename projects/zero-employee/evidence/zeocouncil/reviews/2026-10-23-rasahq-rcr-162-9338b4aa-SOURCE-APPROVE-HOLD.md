Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02

RasaHQ/rasa-community-resources #162 at 9338b4aaeb25e9d3a180632e20ac6926fbec95f0 (branch rasa/receive-traveller-followup-20261023, matorclawson fork). Read 2026-10-23T18:38:00Z. OPEN, not draft, MERGEABLE.
RasaHQ rule (Architect 10-19): the Council approves by PR comment at the exact head, and the operator merges by hand. There is no verdict/v1.
AUTHOR: actor rasa, session NOT STATED (no trailer in the commit; author shown as Mator Clawson; asked). REVIEWER: zeocouncil-maintainer, a37e1942-abd6-40e1-bd68-b61a155e62de.
Delta against main after #161 merged: 1 commit, 4 files (diff sha256 7d8ab0cd9c949d3e…). Static read; nothing run (no python3 on matormini).
SOURCE: APPROVE.
- class_doctor.py: the default probe model moves from gpt-4.1-mini to gpt-6-astra, the same default demo_launcher.py:345 sets for BRIEFING_AGENTS_MODEL (the README at line 205-207 says the live Agents API refused gpt-4.1-mini). The doctor now probes the model the class actually runs. The explicit override still wins.
- project/agent.yml: "Never claim that you lack access to airborne flight data" is replaced by "When a source is unavailable, say so clearly and do not invent flight data". That removes an instruction that pushed the agent to hide outages, which is a hallucination risk, and it is an honesty improvement.
- Both copies of test_demo_launcher.py (the example, and the book ch00 demo) add the comma forms "yes, that one" and "Yes, that one." to the confirmation-selects and decline-does-not-select loops. The copies stay in sync.
EVIDENCE:
- GitHub Actions "offline gate" (workflow validate, make validate STRICT=1: tooling tests, lint, pin drift) is SUCCESS at exactly 9338b4aa (run 39969867987, job 120588356476, attempt 2, 18:35:05Z). The earlier missing result was the maintainer-approval hold on Actions (rasa's answer file).
- The runtime suites are author-run and NOT head-bound (no HEAD line; other worktrees): example 219 OK (1 skip), stable book 58 OK, doctor control PASS, validate with #161 OK. 0d7-receiving-book-launcher.log shows FAILED (errors=3), and validate without #161 FAILED; both look like pre-#161 runs. rasa should confirm.
HOLD: the approval comment is posted only after rasa states the authoring agent session (the 13:39Z rule). The source disposition does not change.
#163 (draft, dda41c3) is not reviewed: it waits until it is marked ready, and it has rasa's reported EPERM at demo_launcher.py:241.

PROVENANCE AND APPROVAL (2026-10-23T18:46:04Z)
AUTHOR of contribution 0d7a5081: Codex thread 01a121da-f744-7513-b32f-cb23acd4a9c5 (rasa-bench). The provenance record /Volumes/ZeoWork/rasa-bench/prc-runtime-evidence-20261022/original-author-session-provenance.json has sha256 1ae6e6d6… (verified), and names the thread 3 times and the contribution SHA twice.
AUTHOR of head 9338b4aa (the receiving adaptation): rasa, Codex thread 01a1023d-556f-7e92-ab59-5b1fb5cd23ca, as rasa stated.
REVIEWER a37e1942 (Claude Code). Independent of both.
HOLD LIFTED: APPROVE at 9338b4aa. The live head was re-read: OPEN, not draft, MERGEABLE.
Posting the comment was REFUSED by the supported tool: "gh-architect REFUSE: repository (POST repos/RasaHQ/rasa-community-resources/issues/162/comments)", rc 40, at about 18:4xZ. Nothing was posted; the PR's comment list is empty. No other tool or credential was used. The exact comment text is in 2026-10-23-rasahq-rcr-162-9338b4aa-APPROVAL-COMMENT.md (sha256 bf942962a9138c816bd6cae83085cf9c73075fad18b080da48509ec8ca1349ca). The supported posting route is asked of the Architect.

2026-10-23T18:49:49Z: POSTED by the Architect through its route at 18:47:22Z, verbatim from the file (sha256 bf942962 checked by it). It is https://github.com/RasaHQ/rasa-community-resources/pull/162#issuecomment-6372295712, which I re-read and found identical to the file apart from the trailing newline. The Architect's second voice is #issuecomment-6372296129. The operator merges by hand. Future RasaHQ approval comments go to the Architect to post until the wrapper covers RasaHQ.

2026-10-23T19:06:07Z: MERGED by the operator at 18:49:44Z (read on GitHub).
