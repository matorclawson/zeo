sow: ZBS-SOW-136, PR-A (Architect ask msg-architect-20261015T153203Z-221ef5). Council exact-head review of rodriveracom/zeobroadcastingstudio#132 at 7a1d0d8a80cb1ba737067f0f58c8f19080a251e4 (fork matorclawson, branch zbs/quality-writing-gate; one commit on main 221035d7; live head verified). 4 files, +224/−1: package.json (test list) and src/lib/quality/{text-extract.ts, writing-gate.ts, writing-gate.test.ts}. I read it in full against my design points W1, W2, W3a and I1, and against the Cue and Episode types in live-model.ts and visuals/schema.ts.
Run by me (node 26.7 type stripping, the 3 files copied into a private dir with './x' imports rewritten to './x.ts'; not the repo's tsx setup):
- the PR's tests: 19 of 19 pass;
- a mutation per guard: all 12 guards in WRITING_GUARDS are KILLED by their test, so I1 holds for what is there;
- three probes, below.
Verdict: REQUEST CHANGES. 2 P1 on exactly your two questions, 3 P2, 3 P3. It is a library with no callers yet, so nothing is unsafe today, but W1 and W2 are not met as claimed.
P1-1 (W1): the extractor does NOT catch every human-facing string, and the unknown-prose test can't see the gap.
- Probe: one cue each of simulation, replay, paper and terminal with a new field. Five strings were MISSED by extractText:
  - the simulation title;
  - the simulation `say` (prompter text, up to 800 characters in schema.ts);
  - replay.title;
  - paper.authors;
  - a new 2-word field.
  The same walk the test uses reported missed = [].
- Why the test is blind:
  (a) its skip list drops whole subtrees: simulation, replay, paper, where, teaching, cut and window;
  (b) it only counts strings of 3 or more words (4 for real content), so short titles and labels, which are most card text, are never checked;
  (c) the real-content check exempts every code and terminal cue;
  (d) it runs only when data/episode.json exists, but `data` is gitignored, so it never runs in CI. The synthetic fixture is built only from fields the extractor already knows, so it can't fail.
- Not extracted today, though human-facing as far as I can see:
  - every Simulation string (title, caption, say, and the station, block, document, lane, span, marker, row, column, point and readout labels, excerpts, verdicts, receipts);
  - Replay.title; Paper authors, venue, figure; CodeWhere.tree[].label;
  - DiagramStep.states values and packets[].label; ZoomStep marks[].label; Compare.arrow;
  - episode-level host.name and role, and brand tagline, endCard, foot, tickerLabel, cta, sub and badge, which are shown on air.
- Fix: invert the rule. Keep an explicit list of NON-text keys (ids, enums, numbers, coordinates, urls, html, code lines starting with "> ", snapshots) and fail on ANY other string, whatever its length, that the extract lacks. Add a TRACKED fixture with every cue kind, all 10 simulation types, replay and paper. Drop the code and terminal exemption. Decide each episode-level field explicitly: extract it, or note that it's a show-file string reviewed elsewhere.
P1-2 (W2): reviewer ≠ author CAN be faked today.
- `reviewer` and `channel` are both fields of the record, and the record is a file the author can write. checkWritingRecord only checks that channel.id and channel.at are non-empty.
- Probe: the author writes reviewer "profrod-ops" and channel { zmsg, "made-up", "whenever" }, giving 0 problems. Reviewer "ｚｂｓ" (fullwidth) with author "zbs" also gives 0 problems.
- The `author` argument is right (it comes from the caller, never from the record), but the reviewer side is self-declared.
- Fix (still pure and generic): make `resolveChannel(channel) → { from: seat, body } | null` a REQUIRED injected parameter. For zmsg it gives the sender seat and body. For a commit it gives the platform-verified author login, not the git author field. Add guards, each with a refusing, mutation-killed test:
  - channel-unresolved;
  - channel-not-from-reviewer: compare the RESOLVED sender, normalised with NFKC and lowercase, against the reviewer;
  - channel-does-not-bind: the body must contain this textSha256, the subject id and PASS;
  - reviewer-is-author, run against the resolved sender.
- Take `author` as a list, so every co-author counts.
- Profrod-ops' real round-3 sign-off (ans_7e13810c, from profrod-ops, with sha 3f576207 and "VERDICT: PASS") would pass this, so the change costs nothing for genuine records.
P2:
1. Prefilter false positives refuse with no way out. The text-prefilter guard refuses even with a signed PASS, and these ordinary teaching sentences are all refused:
   - "The stock is not zero, but the log is empty." (not-x-but-y)
   - "Lucy orders milk, sugar, and cream." (triad)
   - "A robust check counts both directions." (inflated)
   - "The GPU is more powerful than the CPU here." (inflated)
   - "Overall accuracy rose, but twelve items broke." (summary-opener)
   Keep the refusal for unsigned text. For signed text, accept a hit only when the record lists it with the reviewer's explicit keep decision (prefilter.accepted[{line, rule, reason}], bound by the same channel), or route it through I2's operator override. Otherwise authors will rewrite to dodge the lint, which the design warned against.
2. Generic record (for zeocore and zeoproofreader): replace `episode` with `subject: {kind: 'episode' | 'notebook' | …, id}`, and add `extractor: 'zbs-episode-text@1'`. The sha only means something with its extractor version. The P1-1 fix will change every sha, and the gate should say "extractor changed" rather than "text changed".
3. Notebooks (W1 covers notebook markdown and printed text) aren't in this PR. Today's notebook extract is the Python extract_text.py in zbs/class-1015/build. Bring a TS or zeocore equivalent under the same record before notebooks go through this gate.
P3:
1. The text-extract.ts comment points at "the test at the bottom of text-extract.test.ts", but that file doesn't exist; the test is in writing-gate.test.ts.
2. The extract joins newlines with spaces, so an edit that only changes line breaks keeps the sha. The `[n id kind]` headers mean renaming a cue id voids the review. Both fail in an acceptable direction, but document them.
3. channel.at isn't validated as a timestamp, and record.prefilter.hits is self-reported and redundant, since the gate re-runs the prefilter. Either check them or drop them.
What is right: one fixed-order canonical extract with its sha, and a code-cue "> " rule that keeps code out. The 12 guards are isolated, each refusing test names its code, and every guard is mutation-killed. The W3a list covers the named shapes (not-X-but-Y, not-just, throat-clearing, inflated words, stacked hedges, summary openers, em-dash density, triads). The design's "summary line restating itself" is covered only by its opener form.
Not covered: PR-B (the load and freeze wiring), the layout gate, and the first application. No merge permission.
