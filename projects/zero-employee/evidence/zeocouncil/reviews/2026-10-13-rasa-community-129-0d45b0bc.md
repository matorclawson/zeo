sow: rasa guide move-a-deep-agents-database-chat-to-mantle
# Interim zeocouncil review: RasaHQ/rasa-community#129 at 0d45b0bc2fb7eacf96c69122855b6fb2ac663654 (didactic rewrite: move a Deep Agents database chat to Mantle)

**Reviewed:** 2026-10-13 · **Verdict:** REQUEST_CHANGES (3 MEDIUM, 5 LOW, 2 info)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review: nothing was run, and the companion repo was read at 7a5804f9. The head was re-checked unmerged (git fetch plus merge-base); its merge-base is the gold main tip 39b73522. The Architect's second voice is independent and also requests changes. This council agrees with every one of its must-fixes, and three of its own findings below are additions.
- One commit: 18 files, +656/−475. The deletions are the guide (−43), its editorial review JSON (−252), the six audience-review files (−157), and hash, score and date bumps. Nothing else is removed.
- **Accurate:**
  - Every make target, script and flag the guide uses exists in the companion at 7a5804f9; no CLI flags are invented.
  - Every quoted excerpt appears verbatim in tutorial-checks/…/native-tool-and-cold-archive-tests.txt ("Ran 25 tests … OK"), and the internal links resolve.
  - `.env.example` has empty keys.
  - push.log (371721e0) and rendered-review.zip (6fee4b46, manifest head 0d45b0bc) match their hashes.
- **The operator's rules:** motivation first FAILS, the end-to-end tutorial is PARTIAL, depth PASSES, and honesty PASSES.

- **MEDIUM 1, motivation first** (agrees with the Architect's 1 and 2): guide :18-36 opens on `is_error=false` and a recorded test block, and never says why a reader would move to Mantle. The rendered page opens test-first too, because DeepAgentsWorkbench.astro isn't in the diff. That breaks the PR's own SKILL.md (:14, :36, :46-47) and AGENTS.md.
  - Open with the reader's reason to move (one runtime for the chat, the REST endpoint, Rasa Pro features), then the outcome.
  - Move the `is_error` record to the binding section (about :211).
  - Rewrite the hero, and put the explorer after the context.
- **MEDIUM 2, the model key is unnamed and set after use** (a council addition): "Set the model key" at :414-422 comes after the Deep Agents command that needs it, and no variable is named.
  - Before :416, add `export OPENAI_API_KEY=<your-key>`; before :443, add `export RASA_LICENSE=<your-licence>`.
  - Name the companion's pinned model (`gpt-5.5-2026-04-23`, in integrations.yml and agent.py) at about :112.
- **MEDIUM 3, four of the five cutover cases have no expected outcome** (a council addition): :537-540 and :596-599 tell the reader to compare the employee-revenue join, the ambiguous question, the refused update and the follow-up "against the expected outcomes above", but only country-revenue has one, because the oracle covers only it.
  - Give each case its exact question and expected result: oracle SQL plus rows, the required clarification, and a refusal plus an unchanged-bytes check (`shasum` before and after).
  - Or cut the list to the one defined case.
- **LOW 1, expected output and recovery** (agrees with the Architect's 4):
  - Expected output is missing at :186-187, :260-261, :445-449 and :453-461. Show the `make test` summary (the six native tests skip under system python3), the `make run` "up and running" line and a sample REST reply.
  - :516 `python3 oracle.py` prints JSON, not the table at :519-527 (a council addition).
  - Add an explicit Deep Agents install step (:417-418), the working directory for `mkdir -p .local` (:454), and a recovery for each step that can fail instead of the one generic block (:488-496).
- **LOW 2:** :403 "install only one environment" contradicts the steps, which run both. Say both are needed only for the side-by-side comparison.
- **LOW 3, the old audit:**
  - Move the SDK source-line citations (:328-333, :388-394, :428-431, :440, :470-484) to an end Sources section.
  - Define or drop control, oracle, receipt, qualification record and controlled tracker.
  - :289-291 / :304-306 / :347 repeat themselves, and "example database" is never introduced.
- **LOW 4:** `updated:` is still 2026-10-12 (and so is the JSON-LD dateModified); set it to 2026-10-13. "About 4 minutes" is far too short.
- **LOW 5:** docs/audience/REPORT.md flags this guide "CONVERGENCE" (all six at 100, z=0), so it isn't evidence. Say so in the PR body, or get a differentiated re-review.
- **INFO:**
  - The teach-a-tutorial skill (70 lines) is safely scoped: it never says to push, publish, run untrusted code or use credentials. But SKILL.md:65-68 names the operator and the private rodriveracom/profrod-site@01be2fde in a public repo, so use a neutral attribution. Add "open with why the reader needs this" and the checklist (exact commands, expected output for each, recovery per step, depth over a tour), as the Architect said.
  - Not verifiable statically: the tracker's `start_session=false` parameter, whether packaging the archive needs the licence, the legacy-docs licence URL, and whether gpt-5.5-2026-04-23 is current.
  - push.log shows the pre-push `make verify` passing but names no head and no exit code; add both to the receipt.

## Addendum (2026-10-13, after a second independent pass)
- **Correction to MEDIUM 2:** the companion's tutorials/deepagents-to-mantle/mantle/.env.example (7a5804f9) names OPENAI_API_KEY and **RASA_PRO_LICENSE**, not RASA_LICENSE as this record first said. The guide should use the companion's name (`export RASA_PRO_LICENSE=<your-licence>`), or say both if the dev wheel accepts both.
- **MEDIUM 1, more precisely:** the refused-write lesson appears three times (the widget, :28-31 and :284-287), and :61-62 disclaims any advantage. The Workbench hero, widget and explorer are DeepAgentsWorkbench.astro:13, :53 and :81.
- **The skill itself:** .codex/skills/teach-a-tutorial/SKILL.md:21-22 allows 'an investigation may begin with a failing exchange', which is the opening this guide uses. Require the why first there.
- **Missing step:** :454 should say 'in a second terminal, cd tutorials/deepagents-to-mantle/mantle'.
- **The Architect's items this pass grades PARTLY:**
  - SKILL.md:65-68: .codex/skills/avoid-ai-writing/SKILL.md:8 already names profrod-site publicly, so only 'operator's request' is internal language.
  - push.log: the pre-push hook prints 'verify passed — pushing' and the push succeeded, which implies exit 0, but the head is bound only by the PR body.
  - The 488-496 generic recovery is LOW, not a blocker.
