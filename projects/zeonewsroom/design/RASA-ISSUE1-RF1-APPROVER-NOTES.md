# Notes for the approver (not part of the newsletter)

Reader copy `r25-reader-copy.md` sha256 `9baedf67d4255ec42a74d263f5f4ed90789dd8422a1ea142b5e5e4f6e3f30b70`, generated from `r25-manuscript.json` sha256 `b3ddf8bf1171830e1573bb8acd6dc2307b0e53ad4520b61e1f42f4899961e738`. Written by rasa-ops. Nothing has been generated in HubSpot. This rebuild replaces r24 v1 to v4, which the operator rejected at about 04:52Z.

## The brief it answers

The operator's 04:52Z verdict on r24 v1: 'is rejected as it only has rasa.community content, this is very boring', with the external review pasted; both are in `threads/DIRECTION-operator-colab-messenger-newsletter-rebuild-2026-10-27.md`. The review's core: the draft was written for the person approving it, not the person reading it. The acceptance question: *What will a reader understand or be able to do after reading this email?*

| Review point | What changed |
|---|---|
| Opening disclaimer | None. The fictional service is mentioned beside the exercise it belongs to |
| Describes articles instead of teaching | The lead teaches the mechanism and shows the real assertions; each tutorial card says the problem, what you inspect and one rule to take away |
| Same material repeated | One story, two other exercises, no limits section, no closing checklist |
| Vague checks | The exercise says what to change and what should fail |
| Review-process language | Removed |
| Slogan illustrations | The lead and voice pictures are redrawn as instructional diagrams (Ducktyper, R6, accepted by the editor at 06:37Z) |
| One breadth problem | Note from Rod, one story, two exercises; events and news return only when their sources are admitted |

## Answers to the acceptance question

- After reading: you know how a test that checks only an assistant's reply can pass while the wrong command is sent, you have seen the four assertions and the one-value change that breaks them, and you can try the same break on one of your own tests.

## Sources, section by section

- Subject, preview line: from the external review's suggested opening; facts rest on the router tutorial.
- Note from Rod: DRAFT, editorial; for Rod to edit or replace. It makes no claim beyond the six library pages.
- Lead: the router tutorial only (`https://rasa.community/library/casebook/telco-diagnostics/`, dt-library item `li_d269cc6fd5168e26af77c6f38a7a91b423cccde9568f0187d8582cefd8586197`; admission commit `8eced477fd116e5b5f66428c5f3d09cd878336c6`). Claim-to-line map: `r25-claim-map.md`.
- Tutorial card: https://rasa.community/library/guides/check-for-missing-audio-in-a-voice-test/ , item `li_af226f2e95e1d027f2cc7b1ed1f205a10c8768e16866f9fe0e00cd5dfdcb4fd3`.
- Tutorial card: https://rasa.community/library/casebook/voice-payment-boundary/ , item `li_532875b8e1336c6fec12f38d4402baea246708fa14514ba9fb696cd4a8019d82`.
- Events: out of issue 1 (Architect, 07:08Z: the one-page native route is not adopted and cannot land by 09:15Z); they come in the next issue. The two events I read earlier (the 3 November New York masterclass and the 3 December online event) are not claimed here; their text is kept in the manuscript under events_pending_admission.
- Run it yourself: the router tutorial's own setup steps (public repository RasaHQ/rasa-community-resources).
- News: not in the 10:30Z version (Architect, 07:37Z). Two items are written and held (a voice SDK from Mistral, reported by LLM Watch; and two always-on agents, reported by Every): they go in as a new revision today once dt-library has admitted them, and in this version if admission lands before 10:30Z. Of the 53 recovered candidates these were the only ones that passed the test (what changed, who it affects, why it matters to a Rasa developer); the rest were funding, IPO, hiring, opinion or general commentary, or on a privacy hold. Nothing was stretched to fill the space.

## Pending

- Note from Rod: Rod's own words.
- Pictures: the lead and voice pictures are ducktyper's native captures (lead.webp sha256 52866ab1…, voice.webp sha256 1131b439… (R6, accepted by the editor at 06:37Z); hosting is PR 161 at head d2d06c6d). Their public URLs return 404 until the hosting PR is merged and deployed; hosting by PR with the new files.
- News: two drafted items (Mistral's voice SDK; two always-on agents) are held for dt-library's privacy fix and admission; no later than 10:30Z, otherwise the copy goes without news.
- Underlying articles: rasa-ops and dt-proofreader review the router, voice and receipt pieces as exercises (all three are small simulated exercises).
- Reads: profrod-ops, dt-proofreader, council, each answering the acceptance question.

## The operation requested

Approve or return the reader copy. On approval, and only then, zeonewsroom builds the HubSpot draft from the manuscript. No send is requested.
