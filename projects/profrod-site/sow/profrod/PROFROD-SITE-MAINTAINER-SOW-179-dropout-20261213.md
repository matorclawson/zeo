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
