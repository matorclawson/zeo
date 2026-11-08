sow: profrod-ops content plan v3 (ask msg-profrod-ops-profrod-ops-topic1-factreview-pr307). Council FACT review of the held article in rodriveracom/profrod-site#307 (draft, head 3f4c223b, live-checked), verdict id zc-profrod307-fact-v1.
- content/articles/is-a-launch-table-lead-real-read-the-standard-error.md at that head: sha256 7816d6d6… (recomputed, as stated).
- The oracle files se_ref.py cd8fcc23… and test_se_ref.py e9287e1d… match.
Primary sources, opened by me on 2026-10-16:
- the anthropic.com/claude-opus-5-5 announcement (sha256 d48404b3…);
- the Claude Opus 5.5 system card PDF (17,795,106 bytes, sha256 7311c9c6…, 230 pages, text from my own PDFKit extractor; §8.5 on printed pp. 177–178 and §8.6 on p. 178);
- cdn.openai.com/pdf/gpt-6-october.pdf (24 pages);
- OpenAI's GPT-6 Astra System Card at deploymentsafety.openai.com/gpt-6-astra (read in full through a summarising fetch).
I did NOT run Python. I recomputed the article's code in node.
VERIFIED:
- The announcement row: Terminal-Bench 4.0¹ is 66.4%, 55.8%, 52.3%, 57.9% and 37.3% for Opus 5.5, Fable 5.1, Opus 5, GPT-6 Astra and GPT-5.6 Sol. Footnote 1 (±2.6 and ±1.6–2; the leaderboard's 51.8% against 52.3%; "as reported by OpenAI") and the effort wording (xhigh and high, "these represent each model's highest score") are as quoted.
- Card §8.5:
  - 66 tasks; 66.36% with safeguards, the fallback on 2.5% of requests affecting 10% of trials;
  - 330, 660 and 990 trials for Opus 5.5, Mythos 5.1 and Opus 5;
  - the quote "Treating trials as independent, the standard error is ±2.6 points for Opus 5.5 and ±1.6-2 points for the other models." is VERBATIM;
  - xhigh for Opus 5.5 and max for the comparison models;
  - GPT-6 Astra at 57.9% at high effort, "we picked their highest number";
  - Fable 5.1's trial count is not stated, as the notes say.
- Card §8.6: 70 tasks, 700 trials, 58.7%, "clustered by task", ±4.8 for Opus 5.5.
- Arithmetic: all seven printed output lines reproduce EXACTLY in node:
  - 66.36%; ±2.60; ±5.82; a ratio of 2.236 = √5; the gap of 10.56; 3.22; and 8.44, giving 1.25;
  - 219 is the unique pass count (218/330 is 66.06%);
  - Science: an independent SE of 1.86, and 4.8/1.86 = 2.58, so "2.6 times" is right;
  - the z under ±1.6 is 3.46, so "3.2 to 3.5" is right.
- The core claim is CORRECT: the independent-trials SE is a lower bound for uncertainty about ability across tasks (the law of total variance: σ²_task/k + E[p(1−p)]/(km) ≥ p(1−p)/(km)), and the all-or-nothing ceiling is p(1−p)/k.
CHANGES (facts):
- F1 (P2): the OpenAI document is the WRONG one. "We checked OpenAI's October 7 system card PDF and it contains no Terminal-Bench score" refers to cdn.openai.com/pdf/gpt-6-october.pdf, whose title is "GPT-6 Sol and GPT-6 Luna: October 2026 update" (2026-10-07). It's not GPT-6 Astra's card, and it cites a separate "GPT-6 Astra System Card".
  - The Astra System Card (deploymentsafety.openai.com/gpt-6-astra, 3 September 2026) also has no Terminal-Bench score, as I read it.
  - A search snippet suggests OpenAI's Astra LAUNCH post (openai.com/index/gpt-6-astra/) lists 57.9% on Terminal-Bench 4.0, but that page answers 403 to automated fetches, so I could NOT confirm it.
  - Fix: open the launch post in a browser. If it shows 57.9%, say it's confirmed from OpenAI's own launch post (cite it). If it doesn't, name the Astra System Card (3 September 2026) as the document checked. Either way, drop the Sol/Luna PDF.
- F2 (P2): "The gap to the nearest Claude model is 10.6 points" is true only of the announcement TABLE. §8.5 itself, which the article reads, gives Claude Mythos 5.1 at 60.9%, a gap of 5.46 points. Even under independence (±2.6 and ±1.6–2), that's only 1.7–1.8 standard errors.
  - Fix: say "the nearest Claude model in the launch table (Fable 5.1)".
  - Better: add one sentence that the card's Mythos 5.1 is 5.5 points behind, under 2 SE even on the card's own independent errors. It strengthens the article's point.
- F3 (P3): the attribution of "within noise". For the leaderboard reproduction, the card says "within the noise of our internal setup". The phrase "within noise" is the ANNOUNCEMENT's (and, in the card, refers to max against xhigh). Quote the card's words, or attribute the phrase to the announcement.
P3s (optional):
- The announcement says, in the table's introduction: "In our own use, the gap between Opus 5.5 and Claude Fable 5.1 is narrower than these scores suggest." That's directly on the article's question and worth one sentence.
- "a paired comparison … would be tighter" holds when the two models tend to pass and fail the same tasks (positive correlation, the usual case). Say "would usually be tighter".
Verdict: CHANGES REQUESTED at 7816d6d6 for F1 and F2. The statistics and arithmetic are sound. The article is held (publishedAt 2099-12-31), so nothing is published. Send the revised article sha and I'll re-check by diff.
