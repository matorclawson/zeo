---
stream: profrod-site-maintainer
rev: 179
schema_rev: 17
status: PROGRESS
sow_repo: rodriveracom/org-profrodai
work_repo: rodriveracom/profrod-site
---

# December 14 dropout note structure

Architect mail `48bc01c5-f4c6-435f-8f04-5f97c48957a5` asks to reproduce the lineages report on upstream main, fix the note before publication if confirmed, and obtain CC/CX reads and an exact-head author-gate receipt.

At upstream `80a9deff55506162e6c33d13c3e00b764f223ef6`, ENG-UK `dt host-lock` author stages 0–6 stop at stage 0, `check-note-structure`, on the December 14 dropout note. Receipt: `/Users/Shared/zeo/jobs/profrod-site-maintainer-math-clean-20261213/main-author-receipt/`. The note needs five sections, a formula, worked table, figure, checkpoint, and Prof Rod's rule.

Draft site commit `72efd2c3` on fork branch `profrod-site-maintainer/dropout-structure-20261213` adds those teaching elements and preserves the paper's test-time scaling convention and reported result. Diagram generation, exact-head gate, independent review, and publication acceptance remain open. GitHub issues are disabled on the upstream site repository; the Architect's mail is the initiating record.

Draft PR [#495](https://github.com/rodriveracom/profrod-site/pull/495) is at `230da2d4bda18a71c8aa4426f3e218a9009cbeae`. CX identified and verified repairs to the checkpoint's target and repeated example. CC identified stale figure ownership, missing responsive WebPs/provenance and ambiguity in the MNIST comparison. The revised head labels the different model configurations, corrects the X summary, and adds the diagram variants, image manifest, provenance and regenerated ownership. Figure pipeline and brand checks passed in preparation; an exact-head author gate has been submitted on ENG-UK as `profrod-site-maintainer-dropout-230da2d4-r1`. CC and CX have been asked to review this head. Superseded gate jobs ended with signal 143 and released their locks; they are not receipts for this head.

CC SOURCE APPROVE H0 M0 L0 at `230da2d4`: mail `8914b8ba-369c-46a9-bae9-ea0495c37656`; CX SOURCE APPROVE H0 M0 L0 at the same head: mail `9490d6ee-7654-4818-9d00-0113b203b376`. Both require the matching author receipt before FINAL. At 03:01Z, gate stages 0–3 passed and stage 4 tests were running.

ENG-UK cleanup: copied and checksum-verified the outputs and receipts of 17 completed seat jobs to `/Volumes/ZeoWorkCS/zeo/jobs/profrod-site-maintainer-enguk-cleanup-20261213/`, then released them, 34,134,572 KiB. Architect mail `dde56ff9` lists retained active or pending-review job folders with December 14 end dates.

ENG-UK `dt host-lock` author stages 0–6 passed at `230da2d4bda18a71c8aa4426f3e218a9009cbeae`, with 271 files and 2,138 tests passing. Job `profrod-site-maintainer-dropout-230da2d4-r1`; receipt copied and checksum-verified under `/Volumes/ZeoWorkCS/zeo/jobs/profrod-site-maintainer-dropout-230da2d4-r1/receipt-copy/`. Events SHA-256 `e6bb7caf62bd8c0af0deeb158ccf1265f33c4f2c5fa151eed3dbd45f61bb23f1`; plan SHA-256 `6ace025decb253204f06bd64eb41bdee69f8f0d0cdf08ebf203605e066ba16ac`. Both readers were asked for typed FINAL at this head. The producer retains release qualification and activation.

CC and CX gave FINAL APPROVE H0 M0 L0 at that head (mail `53194fe3-c218-4c27-a172-ca94337e35e0` and `dec6f86b-11c7-4162-967a-7d44fd98a9d7`). Architect wave 574 merged #495 at 03:23:14 UTC on December 13 as `bbc9edf20ebd2ff757b2b8e51e1e6ee0567d9555`; GitHub PR state and upstream main ref independently verified. Architect directed this seat to file the SOW and stand down (mail `77359a3a-4f88-4109-b609-7abe33e15a38`). Release qualification and activation remain with the producer; merge is not evidence of publication.

Paired FINAL APPROVE H0 M0 L0 at `230da2d4`: CC mail `53194fe3-c218-4c27-a172-ca94337e35e0`, JSON SHA-256 `a10802735ba7677973f8ef460e19bfb168273dfe3578d1ad7eaf5f017134b025`; CX mail `dec6f86b-11c7-4162-967a-7d44fd98a9d7`, JSON SHA-256 `6d5696736ddea94858ca5c7d74e0aed818fac936eb6244ce73f0968d1b8b78a9`. GitHub readback: open, mergeable, head `230da2d4`, base main `80a9deff`. The Architect requests the merge before the December 14 publication; no direct push to main.
