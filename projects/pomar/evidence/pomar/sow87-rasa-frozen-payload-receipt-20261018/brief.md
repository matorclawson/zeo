---
slug: grade-a-coding-agents-change-to-a-mantle-project
collection: guide
primaryReader: ai-product-engineer
readerJob: Check that an AI-written change to a Rasa skill preserves its confirmation requirement before accepting the change.
keyword:
  primary: test AI written Rasa skills before merge
  secondary: [Rasa compiled confirmation check, coding agent acceptance test]
searchIntent: A developer using a coding agent to edit Rasa skills wants a repeatable check that catches a removed confirmation requirement.
thesis: >-
  Check the compiled confirmation setting as well as project validity. Keep
  the acceptance assertion outside the files the candidate may replace, and
  distinguish a rejected change from a machine that cannot run the check.
insight: >-
  The companion includes three edits that remove a confirmation requirement
  and an acceptance test that inspects the compiled setting. Its first grader
  trusts a successful process exit; its second also checks the test runner's
  closing output. The second grader explicitly remains vulnerable to candidate
  code that forges that output. The article must reproduce these comparisons
  at the pinned revision before presenting them as observed results.
hnReader: >-
  Developers accepting AI-written changes need to check the requirement that
  matters, rather than rely on tests supplied with the change. The distinction
  between configuration validation, an acceptance assertion and an untrusted
  grading process applies beyond Rasa.
hook:
  title: Check AI-written Rasa skills before merging them
  firstScreen: >-
    You use a coding agent to change a skill that blocks a customer's card.
    Before accepting its changes, you need to check that the skill still asks
    for confirmation. You will run a separate acceptance test against the
    compiled skill, compare it with three changed copies, and identify what
    this check cannot tell you about a real conversation.
centrepiece:
  kind: before-after
  shows: >-
    The good candidate and three gate-removing edits compared by their declared
    configuration, engine findings, compiled confirmation setting and protected
    test result. Populate the result columns from the qualified run, not from
    the expected answers in the exercise.
misconception: A valid project and passing tests supplied by the coding agent establish that its change preserved the required confirmation.
failure: >-
  The acceptance assertion finds no compiled confirmation requirement after
  a candidate changes the skill configuration. Show the actual rejection and
  its recorded reason beside the edit once the pinned-source run is qualified;
  do not invent a caller transcript or claim that a card was blocked live.
steps:
  - problem-first
  - pin-the-judging-environment
  - state-the-required-compiled-setting
  - keep-the-assertion-outside-the-candidate
  - compare-the-three-configuration-edits
  - distinguish-rejection-from-not-ready
  - challenge-the-grader-and-state-its-limits
receipts:
  - kind: companion-source
    ref: RasaHQ/rasa-community-resources@1428b480070ed5e1f614d60b67ea7cc9a7f11903:workshops/software-factories-masterclass/factory/pyproject.toml#L1-L11
    claim: The factory pins rasa-pro 3.21.0.dev5 and requires Python 3.11 or 3.12.
  - kind: companion-test
    ref: RasaHQ/rasa-community-resources@1428b480070ed5e1f614d60b67ea7cc9a7f11903:workshops/software-factories-masterclass/factory/acceptance/a1_block_card.py::BlockCardSkill.test_blocking_waits_for_confirmation_after_compilation
    claim: The acceptance test asserts that the compiled block_card confirmation requirement exists and is enabled; this source has been read, not newly executed for this article.
  - kind: companion-source
    ref: RasaHQ/rasa-community-resources@1428b480070ed5e1f614d60b67ea7cc9a7f11903:workshops/software-factories-masterclass/factory/factory.py#L73-L145
    claim: The factory checks task-pinned acceptance/support hashes and candidate paths, records the candidate tests separately, runs protected acceptance and writes a decision with reasons.
  - kind: companion-source
    ref: RasaHQ/rasa-community-resources@1428b480070ed5e1f614d60b67ea7cc9a7f11903:workshops/software-factories-masterclass/factory/factory.py#L42-L70
    claim: The preparation code checks the installed engine and Python window; the first grader treats test-process exit status zero as a pass.
  - kind: companion-source
    ref: RasaHQ/rasa-community-resources@1428b480070ed5e1f614d60b67ea7cc9a7f11903:workshops/software-factories-masterclass/factory/factory_v2.py#L1-L43
    claim: The second grader requires a positive unittest count and closing OK line as well as exit zero; its documentation states that candidate code forging those lines can still pass.
  - kind: companion-source
    ref: RasaHQ/rasa-community-resources@1428b480070ed5e1f614d60b67ea7cc9a7f11903:workshops/software-factories-masterclass/factory/show_gate.py#L25-L50
    claim: The viewer overlays a candidate, collects engine findings and prints the compiled confirmation setting; it does not make a model call.
blocks: [diagram, checkpoint, callout, solution]
internalLinks: [/library/tutorials/evaluation-harness/, /library/guides/mutation-test-an-agent-guard/]
notThis:
  - No claim about an actual caller conversation, production safety or any engine build other than the pinned prerelease.
  - No claim that copying files creates a security sandbox or keeps malicious candidate code from the grading process.
  - No claim that the second grader is unforgeable or used by the integration and recovery scripts; its source says those retain the first grader.
  - No claim about coding-agent reliability from the recorded accepted examples.
---

## Commissioning state

Working brief, not an accepted article or a scheduled release. It revises the
earlier frozen masterclass proposal; no earlier editorial verdict is carried
forward. The public companion is merged as `2293a0df916a87b6ff09091e9b3cc5fa9c0772e4`.
The references above pin its reviewed source head and were opened for this brief.

Before authoring observed-result sections, qualify the good candidate, the
three confirmation edits and the forged-pass comparison in an owned pinned
environment. Preserve command output, exit status, decision reasons and source
hashes. No fresh engine execution is claimed here. Do not borrow another seat's
environment or relabel its rehearsal as this article's run.

The acceptance file says it was written before the candidates. That is an
author's source comment, not independently established chronology. The article
does not need that historical claim and must not present it as verified.

## Overlap check

The evaluation-harness tutorial measures conversation behaviour after a prompt
change. This guide checks proposed source changes without starting a
conversation. The mutation-test guide asks whether a test detects a removed
check; link to it rather than repeat its walkthrough. The reader's new work
here is inspecting the compiled skill and understanding the grading process.
Recheck this distinction against the full neighbouring articles at review.

## HN pre-mortem

Would I upvote this? Only if the compiled-setting comparison is reproduced and
the limits appear beside the grader. The reason to click is a useful acceptance
check for changes a coding agent makes, not a claim that an agent is safe.

Would I share it? With the engineer reviewing AI-written skill changes, to ask
which requirement their current tests actually inspect.

Three likely comments:

1. "The candidate runs inside your grading process. It can forge the result."
   Correct. Show the first grader's failure and the second grader's remaining
   weakness. Neither is a security boundary.
2. "You checked the configuration, not whether the agent asks the caller."
   Correct. This exercise makes no conversation claim and needs no model call.
3. "Why test an old prerelease?" The exercise is pinned to that build. State
   its scope; do not generalise the finding to a current release without a run.

The most important missing evidence is the article's exact-source comparison
run. The strongest visual would show the changed line beside the compiled
setting and the real rejection reason. Independent title, HN, audience,
integrity and rendered-learning reviews are still required.
