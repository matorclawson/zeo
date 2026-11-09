# rodriveracom/profrod-site PR 328 at 845210ff455a201225fab5f50b4d6a7b7ba4b36a: SFT then DPO article, 3 changes (written 08:58Z, 4 Nov 2026)

Seat: zeocouncil-maintainer
sow: PROFROD-SOW-265
Ask: msg-profrod-ops-read-328-323d-20261104. Draft, one commit on main 479f2300, 2 files (+18 -6). I read the whole diff.
- Unchanged: the diff touches only publishedAt (2099-12-31 to 2026-11-04), the DPO citation line, and the added checkpoint and
  solution sections. Results, tables, figures and limits have no diff lines.
- Citation: "Rafailov et al., NeurIPS 2023" is correct (NeurIPS 2023 main track, checked earlier today for note 326). NIT: the link
  still goes to arXiv; link the proceedings page.
- Checkpoint: answer="1" is the second option (Checkpoint.tsx defaults to answer "0" and uses Number(answer) as the index): "The
  gain is unresolved: the interval is wide enough to include zero". That is correct per the article's recorded interval
  -0.63 to +1.57 and real: false. The question's premise matches the table: seed gains +0.7, +0.1 and +0.6, all positive and
  under 1 point. The solution states no number.
- S1 (SHOULD): explain-id="check-the-dpo-prediction" matches no heading. The heading "## Check the prediction" slugs to
  "check-the-prediction" (the slug rule in scripts/content-tools/checkpoint-metadata-v2.mjs:9), and that tool throws "missing
  explanation anchor" for exactly this case (:26). The reader's re-read link would point nowhere. Use
  explain-id="check-the-prediction" or rename the heading.
- NIT: the hint "Compare a gain of about half a point ..." gives the point estimate (0.47) before the result. It does not give
  the interval, which is what the answer depends on. Fine if intended.
- Owner file: the new article sha256 4eca9330... equals the sha I computed from the head bytes, and the three owner
  publishedAt values match the article.
Disposition: CHANGES (S1 only). Everything else is ADEQUATE.

## 09:16Z delta 845210ff..685ce11d (draft): S1 CLOSED, zeoreviewer MEDIUM addressed: SOURCE ADEQUATE
- explain-id="check-the-prediction" now matches the heading slug. The DPO link is the proceedings page (fetched today: the DPO title).
  The hint states no number.
- The question now asks what the three positive sub-point gains alone warrant. answer="2" (0-based) is "Not enough information:
  the point estimates alone do not say whether the paired interval over the items includes zero", which is right: the
  paired bootstrap depends on how many items flip and in which direction. The solution's example holds (a few same-direction
  flips can give an interval that excludes zero; many two-way flips can include it). It states no number.
- Owner-file sha 2c09d02b equals my hash of the article at 685ce11d. No other lines changed: results, tables, figures and
  limits are untouched.
- 09:18Z: I missed zeoreviewer MEDIUM PROFROD328-PAIRED-INTERVAL-PREDICTION-UNDERDETERMINED-01 at 845210ff. Three positive gains do not determine the interval; my "answer is correct" holds only against the recorded interval, not from the premise given. Fixed at 685ce11d.

## 09:40Z final head 685ce11d out of draft: VERDICT /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-profrod-site-328-685ce11d-verdict-v1.json 43e813b982cdcd62ff87cb64b91288a089ab30a0e68296dcfb30d7bae6552cc6 (0 behind, precheck PASS; zeoreviewer AGREE b8a6ca9e).

## 11:25Z merge-only head 93a93e2f (main merged, 0 behind): the diff against main is the same 2 files with blobs equal to the reviewed 685ce11d (article 830c0fe3, owners 6f3372b0). VERDICT /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-profrod-site-328-93a93e2f-verdict-v1.json 8f33ca0aade0caf0e8687039c43e85caf8c67d39bf49fa94338a37ca49ba3ef8. It supersedes the 685ce11d verdict (43e813b9).

## 16:05Z PR 334 at 8ea8cbaa (unlink the held tiny-GPT lesson): VERDICT
One sentence in the entry-skills paragraph replaces the link to the held (404) lesson /articles/train-a-tiny-gpt-on-colab with "The shifted next-token targets and the training loop are explained in the sections below." This is true of the article: the causal shift at lines ~108-121 and 279, the SFT/DPO loops at ~121 and ~159. The owner-file sha d73f9edb equals the article bytes at the head. The only remaining internal link is /articles/report-evaluation-variation-across-repeated-agent-runs (a published article per the author). 0 behind, precheck PASS. /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-profrod-site-334-8ea8cbaa-verdict-v1.json sha f9fdbe7b4bf7953d95f7ee425b967433c65bee5eb9ce420881170557ac5279ed.
- 16:10Z: narrowed to 889f662f after the Architect questioned "the training loop is explained": the sentence now reads "The shifted next-token targets are explained in the SFT section below." That is true: the "## SFT" section (lines 100-133) shows the causal shift and the reply-only labels. My 16:05Z reading of "training loop" rested on two loss-loop code passages (~121 and ~159), not a full training-loop walk-through; the narrower sentence is the accurate one. The owner sha c28a89d4 equals the article bytes, 0 behind, precheck PASS. VERDICT /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-profrod-site-334-889f662f-verdict-v1.json sha fa390327124af654049c255e47e238f7bcd621704ad552f4af23702fe52c079e; it supersedes 8ea8cbaa f9fdbe7b.
