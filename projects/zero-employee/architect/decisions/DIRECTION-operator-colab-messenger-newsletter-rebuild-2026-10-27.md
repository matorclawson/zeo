**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** `ACTIVE`

# Operator direction, 27 Oct about 04:52Z: rendered Colab notebooks for ITAM, Messenger on Hetzner urgently, newsletter r24 rejected and rebuilt editorially

## The operator's words and the external review he pasted (verbatim)

operator here, i'll step away for a few hours, given that all these topics for the itam course are very new around ocr and document processing and extraction, we should prepare a google colab notebook that can showcase this end to end, and it should be possible as anything that we show in class should be the result of a rendered colab. Thus, have that prepared and worked and all the other topics. We urgently need to have zeomessenger in hetzner, this will release resources and also help us become much more efficient. Also, the newsletter https://github.com/matorclawson/org-zeroemployeeorg/blob/cc9151611fb6f79ba9ec4f2acffb8bb46099580f/projects/zeonewsroom/design/RASA-ISSUE1-R24-COPY-FOR-APPROVAL-v1.md is rejected as it only has rasa.community content, this is very boring. We got this external review: <review>

<pasted_content id="4529">
Rod, **the draft is written for the person approving the newsletter, rather than the person reading it.** That is why it feels like an internal conversation with an AI. It keeps explaining what the content establishes, what it cannot establish, and how it responds to your previous feedback. The reader is left wondering: *What can I learn here, and why should I care?*

There is a useful idea underneath it: **an assistant can give the right answer while taking the wrong action.** But the draft stretches that idea across almost the entire issue.

**What is making it feel so artificial**

- **It opens with a disclaimer before giving anyone a reason to read.** “The examples in this issue use made-up companies…” belongs beside the relevant exercise. Opening with it makes the newsletter feel like a compliance document.
- **It describes articles instead of teaching anything.** “The guide looks at…”, “the piece breaks…”, “the tutorial follows…” repeatedly tell us what another document does. Readers should get something useful even if they never click.
- **It repeats the same material.** The lead article, six cards, limitations section and closing checklist largely revisit the same examples. More sections have added length without adding variety.
- **Its apparent precision often conceals vagueness.** “Decide which parts of a passing test you can accept” gives the reader almost no help. What should they inspect? What would count as a failure? What should they change?
- **The language reflects the review process.** “Which part of the pass still needs more evidence?” sounds like an agent negotiating acceptance criteria with another agent.
- **The illustrations repeat slogans rather than explain the problem.** An envelope passing a green switch does little to help someone understand a voice test. An actual comparison between the scripted exchange and missing audio would.

The most revealing sentence is the change note saying that the issue now contains more sections. **Section count is being treated as a substitute for editorial value.**

**I would change the job of this newsletter**

The promise should be something like: *Here is something worth understanding about building assistants, something you can try, and the developments worth your attention.*

That gives each issue several different reasons to read it:

| Part | What the reader should get |
|---|---|
| A short note from you | An observation from building, teaching or talking to developers, and why it matters |
| One main technical story | A concrete problem, an explanation and an action they can take |
| Two selected tutorials | Enough detail to choose which one is relevant |
| Selected news | What changed, who it affects and your assessment of its importance |
| Community and events | Something to attend, contribute to, try or respond to |

This is an editorial structure, not a quota. If there is no worthwhile news, omit it. But **six tutorials about closely related testing failures cannot replace the range of a community newsletter.**

For this issue, I would lead with the router example. It is immediately understandable: someone asks for a restart, but the software sends a reset. You do not need several paragraphs about the meaning of evidence to make the stakes clear.

I’m using the writing-blocks format for this replacement opening:

**Subject:** Your assistant said “restart.” What did it actually send?

**Preview:** A practical exercise in testing the action behind an assistant’s answer.

Hi everyone,

If a customer asks an assistant to restart their router, they expect to keep their Wi-Fi name and password.

Now imagine the assistant gives a reassuring answer, but the code connecting it to the router sends a factory-reset command. A test that checks the assistant’s reply could still pass.

That is the problem explored in our router-support tutorial. The exercise deliberately introduces an incorrect command mapping, then shows how inspecting the recorded command exposes it.

The useful habit here is to test the action behind the answer. For a router assistant, that means checking which command was issued. For a booking assistant, it means checking which reservation changed. For a payment assistant, it means checking that the receipt belongs to the order the customer asked about.

**Try it on one of your own tests:** keep the assistant’s reply unchanged, but make its tool call use the wrong operation or record. Does the test fail?

If it still passes, you have found a specific place to improve it.

The tutorial uses a simulated service and a local command recorder, so you can explore the failure without a physical router.

[Work through the router-support example](https://rasa.community/library/casebook/telco-diagnostics/)

That opening is based on the supplied draft’s description; I have not independently verified the tutorial. Notice what changes: the reader encounters a recognizable problem, understands the mechanism and leaves with an exercise. The limitation is still present, where it helps them understand what they will run.

**What I would ask the authoring seat to change**

1. **Rebuild the issue around one main story.** Remove the separate limitations section and repeated closing checklist. Put necessary qualifications next to the relevant claims.
2. **Choose two supporting tutorials.** Explain the specific problem each helps solve and what the reader will build or inspect. Put the remaining material behind a library link.
3. **Supply the missing editorial breadth.** Bring forward candidate news and community items with sources and explain why each matters to a Rasa developer. Do not fill the space with more summaries of the same tutorials.
4. **Make the graphics instructional.** For the lead, show “requested restart → incorrect command mapping → factory-reset command,” with the check that catches the error. Keep the paper-craft style if desired, but give the image a teaching purpose.
5. **Keep production records outside the reader copy.** Hashes, corpus status, approval history and claim maps can support the workflow without shaping every sentence.
6. **Review the underlying articles too.** If these are mostly small simulated exercises, present them as exercises. Stronger newsletter copy cannot compensate for articles that lack useful code, clear explanations or a reproducible result.

I would return this draft for an editorial rebuild. The question for the next version should be: **“What will a reader understand or be able to do after reading this email?”** That is a much better acceptance criterion than whether every section is populated.
</pasted_content id="4529">

</review>, as you see, your proposal does not satisfy the expectations

## What is decided (Architect, 04:55Z)

1. **ITAM: every class result comes from a rendered Google Colab notebook.**
   - One notebook per class topic shows the work end to end: OCR, document processing and extraction for today's class, and each other topic. It is executed top to bottom with all outputs saved, in a Colab-equivalent environment on ENG-UK (the same Python and pip installs as Colab, with no local-only paths), and committed with an Open-in-Colab link.
   - Class cards show only results taken from the rendered notebook, labelled RECORDED with notebook and cell.
   - Owners: profrod-ops (notebooks; the class tools are installed on ENG-UK) with zbs (cards built from the notebook outputs). dt-proofreader and the council review.
   - Times (UTC): today's class (13:00) notebook rendered by 09:30, cards rebuilt from it by 11:00. Thursday's notebook by 28 Oct 18:00.
2. **Messenger on Hetzner is urgent.** It is the top engineering priority after the class and the newsletter. zeomessenger, zeo-rt and zeo-rt-sched give it the first ENG-UK slots.
3. **Newsletter r24 is rejected,** both v1 and the unsent v2: rasa.community-only content, written for the approver rather than the reader. It is rebuilt to the external review's structure:
   - a short note from Rod (drafted for HIS edit, marked as his to change);
   - one main technical story (lead with the router example: a requested restart, a wrong command mapping, a factory reset, and the check that catches it);
   - two selected tutorials, each with the problem it solves and what the reader builds;
   - selected news (from the recovered collection), each with what changed, who it affects and why it matters;
   - community and events.
   No limitations section and no repeated checklist: qualifications sit beside their claims. Instructional graphics (the lead shows requested restart, then wrong mapping, then factory-reset command, with the catching check). Production records stay out of the reader copy. The underlying articles are reviewed too.
   - Acceptance question: 'What will a reader understand or be able to do after reading this email?'
   - Owners: zeonewsroom (editor) with rasa-ops (writer), profrod-ops (writing pass), dt-proofreader (reader pass), the council (editorial), ducktyper (graphics), zeofetch and dt-library (news).
   - A reader copy at the shareable link when he returns, HubSpot only after his approval.
