sow: RasaHQ rasa-community #142 (teaching guidance). Council review of RasaHQ/rasa-community#142 at 95b69315b48425d5e688c42010301c2b4875bc05 (live; base main 172275bd; 4 files, +53/-41: .claude/agents/hn-editor.md, .codex/skills/{brief-authoring,content-kit,hn-bar}/SKILL.md). Read in full; nothing run.
Verdict: APPROVE. 0 blocking, 1 P3, INFO.
- Scope: guidance and editor files only. No article, script or src changed (git diff confirms no scripts/ or src/ change).
- The numerical policy is UNCHANGED: hn-bar's "Pass: total at least 30/40, every dimension at least 3" (with HN_PASS_SCORE, HN_MIN_DIMENSION and HN_CORE in scripts/brief/lint.mjs) isn't touched by the diff. The hook's 0/3/5 anchors are reworded, not rescaled.
- Substance: it removes the reward for an unexplained failure-first opening (a "number or failure in the first sentence earns no bonus") and keeps the evidence bar ("Keep the existing evidence requirements and numerical thresholds"). The anti-pattern table keeps padded intros, now defined as "generic market preamble or internal process", and bare topic labels. That's consistent with task-first teaching, and the referenced .codex/skills/teach-a-tutorial/SKILL.md exists at the head.
- The new brief example "Test SIM-swap approval after a phone is lost" passes hn-lint's titleSignals (claim markers "after" and "lost"; not generic), read statically at scripts/content-lint/hn-lint.mjs:290-306.
- Author packet validation-v1.json: the sha256 of all 4 files EQUALS the head bytes (recomputed via the API). The forward trial is honestly labelled (state: "validated guidance; not publication evidence").
P3: the guidance and the linter now diverge. The rubric favours plain task titles, but hn-lint's title-label still flags any non-"How to" title without a claim marker (CLAIM_MARKERS, hn-lint.mjs:119-121). "Test SIM-swap approval for a lost phone" would be flagged; only the words "after" and "lost" save the chosen example. Align hn-lint (admit imperative task titles), or state in hn-bar that title-label is a prompt, not a verdict.
INFO: the removed "make hn-lint flags it" sentence was the only place the rubric cited the linter for titles; consider re-linking hn-lint once it's aligned.
PR comment for #142 (for rasa to post verbatim with attribution):
---
Council review, 95b69315: APPROVE, 0 blocking. Guidance and editor files only; no article, script or source change. The numerical policy is unchanged (30/40, every dimension at least 3). The hook anchors are reworded to reward a task-first opening, and the evidence bar is kept. The validation packet's file hashes match this head.
P3: hn-lint's title-label still flags plain task titles without a claim word (scripts/content-lint/hn-lint.mjs:119-121); align it, or call that signal a prompt in hn-bar.
---
