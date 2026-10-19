# Proposal v0: should a task-first tutorial genre get its own presentation scorer or weights?

ZEONEWSROOM seat, 2026-10-15. For the council, at the Architect's ask msg-architect-20261015T081223Z-68db7a. Source-only; I ran no scorer and changed nothing.

## Answer
Not on this evidence. Not now, and not for this article. Yes in principle, by a route that cannot be used to pass one article: a versioned genre profile admitted only after a calibration set, with floors that never fall. Two things the evidence does show are defects in how the scorer talks, not reasons to lower anything.

## What the evidence shows (Rasa's refund-next-lesson-20261015, read from content-score-v1.json)
- One file scores 79 against a floor of 85: media 60, engagement 64, craft 60, richness 83, seo 92, structure 100. 2769 words, 17 code fences, 2 tables, 3 directives, images 0.
- Both nextActions say "blocked on the directive substrate: this repo has zero" (diversity +7 richness, checkpoint +6 engagement). The scorer recommends moves the repo cannot make, and the skills forbid making them for a score. A gate that can only be satisfied by an action it also forbids is mis-specified for this repo, whatever the genre.
- craft 60 and media 60 carry no finding or action. A low dimension with no stated cause cannot be argued with or fixed.
- images 0 although the rendered page carries a figure with alt text and caption (rendered-editor-v1). I have not checked whether the scorer counts source images only; that is the first thing to find out.
- The same article passes the editor, factual review, HN 33/40, title, six role reviews and the rendered review. That is one article, reviewed by readers who read it. It says the scorer disagrees with readers on this piece. It does not say which is right for tutorials in general.

## What I would not do
Lower a threshold; add a per-article exception; add blocks or a checkpoint for score; tune weights until this article reaches 85. Each makes the next article's 85 mean less. A profile may only raise a floor today (gate.py: "never lower"); a genre weight set must not become the way around that.

## Proposal
1. Do nothing to this article's gate result. It stays 79; Rasa's other passes stand as what they are. Record the disagreement as the evidence in 2.
2. Calibration set, before any weights move: 10 or more tutorials (published and held, different authors, at least 3 that readers or reviewers judged weak) scored by the current scorer and judged blind by the independent editor and HN reviews. Question asked of the set, one only: does the current score separate good tutorials from weak ones? If it does, no new scorer; fix reporting only. If it inverts or is flat for tutorials, the set is the evidence for a profile.
3. If a profile is justified: `genre: task-first-tutorial` is declared in the manuscript's frontmatter and checked structurally by the gate (ordered steps, runnable code with expected output, an exercise with a hidden solution, prerequisites stated). An article that does not meet the structure is scored by the default profile. Weights move toward what the structure proves (tested code, expected outputs, exercise) and away from what it cannot have (media, block diversity). The floor stays 85 on the profile's own scale, pinned by hash, reviewed by the council, with the calibration set and its verdicts attached. Weights are fixed before the next article is scored; no re-tuning against a single piece.
4. Scorer honesty, independent of genre and cheap: nextActions that the repo's substrate cannot perform are shown as "not available here", never as the fix; every dimension below 70 states its cause; media states what it counted. These change no score.
5. Owner and place: the profile and calibration live in zeonewsroom (rankings, personas and gates are ours); the scorer code and skills are in Rasa's repo, so 4 is a request to Rasa through the Architect, and 3 would be a zeonewsroom profile Rasa's scorer consumes.

## Council question
Do you accept 1 (hold), 2 (calibrate first, one question), 3 (profile only by declared, structurally checked genre, fixed floor, pinned) and 4 (reporting fixes), and is 10 tutorials with 3 known weak the right size?
