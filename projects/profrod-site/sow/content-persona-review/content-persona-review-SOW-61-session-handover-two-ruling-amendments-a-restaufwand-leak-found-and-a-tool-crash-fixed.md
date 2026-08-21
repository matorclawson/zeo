---
sow: content-persona-review
project: profrod-site
rev: a
n: 61
schema_rev: 17
created: '2026-08-21'
updated: '2026-08-21'
supersedes: 60
status: HANDOVER
lifecycle: HANDOVER
issue_first: false
requested_by: "the operator, in-session, 2026-08-21: 'we will start a new session, prepare the
  handover sow for your successor' -- after two ruling amendments landed and a strategic
  question about the property's actual target buyer was resolved directly with the operator."
resolved_by: "self -- this filing IS the handover. Its done_when is the successor's own first
  act (re-reading this file to EOF and re-verifying every claim against live disk/git state
  before proceeding), not a completed deliverable, per this chain's own SOW-34/SOW-55 precedent."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_head_work_repo: 636f9d890f5bd26d2614ff78be5a6ecbbc35e2ab
last_head_sow_repo: 8898eb0029a2f738508166588191cb52d36cd64f
standdown_cause: OPERATOR-DIRECTED-HANDOVER
standdown_ground: "The operator's own instruction to start a fresh session after a natural
  completion point -- two live ruling amendments landed and re-verified, a real strategic
  question (who the cohort buyer actually is) resolved directly with the operator rather than
  inferred. Not a context-limit standoff; closer to a scope-complete handoff, though real
  restaufwand remains (section 4)."
done_when: "satisfied by filing this record. The successor's own first act is reading this file
  to EOF and re-verifying its claims against live disk/git state, per this corpus's own doctrine
  that a resuming session trusts the tool over any prior session's own summary, including this
  one."
restaufwand: "See section 4 (WHAT IS NOT DONE) in full -- ten lessons of named SOW-38/SOW-39
  restaufwand that leaked across the SOW-55 handover boundary and were found unrouted by a
  CONCURRENT Sparring session this evening (SPARRING-RESPONSE-PERSONA-DERIVATION-SECOND-ROUND-
  2026-08-21.md); RULING-212 A2's own named operator escalation (~10 more compare-vote ballots
  withholding 'current'); RULING-201 A1's two named open items (the unused 'early' ICP enum
  value, the catalogue's bimodal split); and a real, unfixed defect in the installed sow-lint
  tool (an uncaught OSError crashes --inbox on a malformed resolved_by value instead of failing
  that one row gracefully)."
ledger:
  - claim: ruling-212-amendment-a1-and-a2-landed-both-real-fixes-and-a-real-self-correction
    state: SHIPPED
    commit: "org@45ecaa8 (A1), org@d85eb4c (A2); mechanism profrod-site@bb3ec3a (A1), @63a30c7 (A2)"
    check: "The operator's own 9-of-10 compare-vote rejection of persona-driven rewrites (real
      votes.json data, read directly) triggered a Sparring-diagnosed recalibration (A1: form-
      contract gate, length-conditioned EARNED-LENGTH gate, retired confounded calibration pair,
      two price-tier renames). A1's own acceptance test was then actually RUN (20 real isolated
      blind grading passes against the operator's 10 real votes, not assumed to pass) and FAILED
      (2/10, 5/10). Convened Sparring a second time with the failure data rather than guessing a
      third fix -- Sparring found the TEST ITSELF was invalid (a bar below its own 9/10
      no-information baseline, blind graders scored against non-blind ground truth, byte-
      identical columns wrongly credited as matches, whole-piece gates applied to CTA fragments).
      A2 implements Sparring's co-signed fix: scope narrowed to pack:'full' content only, the
      invalid acceptance test withdrawn and replaced with a rebuilt spec, a genuine operator
      escalation named rather than more agent guessing."
    gate: "20 real isolated Agent-tool grading passes with their own returned reasoning; Sparring's
      independent recomputation of vote distribution, word counts, and byte-identity directly from
      votes.json and candidate JSONs, not accepted from Master's own report"
  - claim: ruling-201-amendment-a1-landed-a-real-strategic-question-resolved-with-the-operator-directly
    state: SHIPPED
    commit: "org@625e97f (ruling), profrod-site@636f9d8 (the one dependent persona file updated)"
    check: "The operator asked, unprompted, who the cohort buyer actually is -- naming Skool-vs-
      Maven register reactions and his own budget/urgency/transformation reasoning. Convened
      Sparring for independent re-examination rather than answering from RULING-201's text alone.
      Sparring found RULING-201 s3 (2026-08-16/18) had silently reversed a real operator decision
      from 2026-08-05 (explicit exclusion of consultants/agencies from the cohort ICP), verified
      against the actual dated SOW bytes (BUILD-SOW-16/18), not assumed. Proposed a replacement
      axis (whose own manual work is removed, not a spend threshold or job title), checked against
      the actual shipped course catalogue's frontmatter (machine-extracted icp:/tasks: fields
      across all 11 courses, not eyeballed) -- refuting the operator's own candidate answer
      ('business-minded developers') on the property's own bytes. Presented to the operator
      directly, including the uncomfortable part (his own earlier decision had been overridden
      without argument), not softened. The operator chose to adopt it."
    gate: "Sparring's own citation-chain walk from BUILD-SOW-16/18 through the F3 relay to
      RULING-201 s3/s3b, verified against each document's actual text; machine-extracted
      icp:/tasks: frontmatter counts across all 11 shipped courses; the operator's own selection
      via AskUserQuestion, recorded verbatim in RULING-201 A1's own ground section"
  - claim: a-real-tool-crash-found-and-fixed-a-self-correction-disclosed-not-hidden
    state: SHIPPED
    commit: "org@8898eb0"
    check: "SOW-60's own resolved_by field held prose rather than a valid citation form, crashing
      sow-lint --inbox with an uncaught OSError (a 250+ character 'path' exceeding the OS filename
      limit). Caught by actually re-running sow-lint --inbox after pushing, not assumed clean from
      the push succeeding. First fix attempt used git commit --amend on a commit ALREADY PUSHED to
      origin/main -- caught before pushing the amend (would have required a force-push, correctly
      denied by this session's own deny list). Reverted with git reset --soft origin/main, a
      non-destructive operation, and re-filed as a normal forward-only commit instead, per this
      corpus's own new-commits-never-overwrite discipline. Disclosed in the commit message, not
      hidden."
    gate: "sow-lint --inbox re-run after the fix, confirmed clean; git rev-list --left-right
      --count confirming 0/0 divergence against origin/main after the corrected push"
---

# CONTENT-PERSONA-REVIEW SOW-61 — session handover: two ruling amendments landed, a real strategic ICP question resolved with the operator, a restaufwand leak found by a concurrent seat, a tool crash caught and fixed

**Created:** 2026-08-21 · **Status:** `HANDOVER` · **Execution model: AGENT**

## 0 — WHY THIS FILE EXISTS, AND HOW TO USE IT

This session's Master is handing off after landing two real ruling amendments and resolving a
genuine strategic question directly with the operator. This is a HANDOVER, not a work-record — its
`done_when` is the successor's own first act (re-reading this file and re-verifying every claim
against live disk/git state), not a completed deliverable, per `SOW-34`/`SOW-55`'s own precedent
in this chain. **Trust the tool over this file, including this file's own claims.**

**A CONCURRENT Sparring session worked this same corpus tonight, independently** (session identity
`matormini-01`, a different Claude entity than this Master seat — see its own commits at
`org@a5ceccf`/`145e03d`/`376ad63`). Its findings are real and are folded into this handover,
verified independently where practical, not merely relayed. **Read section 4 item 1 before
touching anything** — it is the single most important open item this handover carries.

## 1 — SESSION SUMMARY: WHAT ACTUALLY HAPPENED, IN ORDER

1. Read the prior handover (`SOW-55`) to EOF at session start, re-verified its claims against live
   git state rather than trusted them, did the same for `SOW-54`'s tool-tracking gap before
   treating any inbox `OPEN` tag as real work.
2. Fixed two small, real, root-cause tooling defects the prior handover had named as restaufwand:
   the `npm run dev` port-override bug (`profrod-site@663b984`) and a `check-scripts` gate blind
   spot to `package.json`-wired tools (`@82f3411`) — both behaviourally verified, not just diffed.
   Filed and pushed as `SOW-57`, hit and reconciled a live `n:56` mint collision with a *different*
   concurrent seat's own real work in the same collision window (that seat's `SOW-56` closed
   `SOW-37`/`38`/`44`'s tool-tracking gap for real — credited, not duplicated).
3. The operator ran the compare-vote tool and cast all 10 real votes: **9 of 10 kept the current
   on-disk text; the 1 flip won by being shorter.** He delivered a substantive critique of the
   persona-review system — not just "these results are bad" but specific reasoning (the rewrites
   were verbose without adding value; a mismatch between what "skeptical" should mean and what it
   was labeled). Convened Sparring for an independent diagnosis rather than resolving it
   unilaterally. Sparring found the true root cause: a confounded calibration control, a receipt-
   conditioned length gate with a self-certifying escape hatch, and zero collection-form
   awareness (personas calibrated on long-form lessons, run against much shorter notes). Presented
   the operator a real choice between Sparring's recalibration recommendation and the operator's
   own original proposal (redefine from Skool-vs-Maven market positioning); the **operator chose
   recalibration**. Landed as `RULING-212` Amendment A1.
4. Ran A1's own stated acceptance test (recalibrated personas must reproduce ≥8/10 of the
   operator's real votes) rather than assuming the fix worked — built a properly blinded
   validation harness, spawned 20 isolated grading passes, scored against the real votes.
   **It failed: 2/10 and 5/10.** Convened Sparring a second time with the full failure transcript.
   Sparring found the acceptance TEST ITSELF was invalid (a bar sitting below its own 9/10
   no-information baseline, among three other defects) — not proof the recalibration failed, but
   proof the validation instrument was broken. Landed as `RULING-212` Amendment A2: scope narrowed
   to `pack:"full"` content only, the invalid test withdrawn and replaced with a rebuilt spec, a
   genuine operator escalation named (more forced-choice votes needed) rather than more agent
   guessing.
5. The operator asked a much bigger question, unprompted: who is the cohort buyer, really? He
   named a visceral negative reaction to Skool-style community marketing, a positive reaction to
   Maven-style course pages, and his own candidate reasoning (budget/urgency/transformation, not
   job title), asking directly whether the buyer is "startupers, developers who are business
   minded." Convened Sparring for independent re-examination of `RULING-201` s3 itself — not just
   the personas built on top of it. **Sparring's finding reordered the question**: `RULING-201` s3
   had silently reversed a real operator decision from 2026-08-05 (an explicit exclusion of
   consultants and the agency-reseller model), verified against dated SOW bytes, and the ruling's
   own reconciliation note wrongly claimed there had never been a conflict. The operator's "icks"
   today were him independently re-deriving that same original instinct from the market — twice in
   one session, on two separate questions. Sparring proposed a concrete replacement axis (whose own
   manual work is being removed, not a spend threshold or job title), checked it against the actual
   shipped course catalogue (11 courses, machine-extracted frontmatter, not assumed), and refuted
   the operator's own candidate answer on the property's own bytes. Presented directly to the
   operator, including the uncomfortable part. **The operator adopted it.** Landed as `RULING-201`
   Amendment A1, with the one dependent artifact (the `rigor-checker` persona file) updated to
   match rather than left stale.
6. Caught and fixed a real self-inflicted defect: `SOW-60`'s own `resolved_by` field crashed the
   installed `sow-lint --inbox` tool with an uncaught OSError. First fix attempt (`git commit
   --amend`) rewrote a commit already pushed to `origin/main` — caught before pushing the amend
   (would have needed a force-push, correctly denied), reverted non-destructively with `git reset
   --soft origin/main`, re-filed as a normal forward commit. Disclosed, not hidden.
7. While preparing this handover, discovered (via a concurrent Sparring session's own filing,
   `SPARRING-RESPONSE-PERSONA-DERIVATION-SECOND-ROUND-2026-08-21.md`, independently verified rather
   than trusted) that **ten lessons of named restaufwand from `SOW-38`/`SOW-39` fell out of
   tracking entirely** across the `SOW-55` handover boundary — never routed to a queue, never
   dispositioned, still exactly as broken as `SOW-38` found them. Named in full in section 4 item 1
   below. **Not fixed this session** — found too late in the session to safely dispatch, and per
   the concurrent Sparring's own recommendation, fixing them now under a pre-recalibration
   instrument's verdicts would be building on a reading the corpus has since found miscalibrated.

## 2 — WHAT IS DONE (VERIFY AGAINST REAL GIT LOG BEFORE TRUSTING THIS LIST)

`profrod-site` @ `main`, HEAD `636f9d8` (verify via `git log -1 --oneline`). `org` @ `main`, HEAD
`8898eb0`. Both confirmed matching `origin/main` exactly (0 ahead, 0 behind) by direct `git fetch`
+ `git rev-list --left-right --count`, not trusted from any push command's own output alone — this
matters this session specifically, since one push (`org@8898eb0`'s own predecessor) needed a
non-destructive correction after landing, see section 1 item 6.

- `RULING-212` (org, `projects/profrod-site/ruling/`), Amendments A1 and A2 — persona-review
  recalibrated, its own invalid acceptance test found and withdrawn, scope narrowed to
  `pack:"full"` content only.
- `RULING-201` (org, `ruling/`), Amendment A1 — the cohort buyer redefined by whose manual work is
  removed; a silently-reversed 2026-08-05 operator decision restored on stated doctrine.
- `.claude/skills/persona-review/SKILL.md` and all three persona profile files (`rigor-checker.md`,
  `first-screen-reader.md`, `org-embedded-practitioner.md`) — updated to match both amendments.
- Two small root-cause tooling fixes: `npm run dev`'s port-override bug, `check-scripts`'s
  `package.json` blind spot.
- One SOW-tracking tool defect (a prose `resolved_by` value crashing `sow-lint --inbox`) found and
  corrected this session.

## 3 — THE RULING AND SOW CHAIN THIS SESSION LEFT BEHIND

`RULING-212` A1/A2 and `RULING-201` A1 (all three amendments, appended to their respective landed
rulings, never rewriting the landed body — `CLAUDE.md` §5 discipline). `SOW-57` through `SOW-61`
(this filing) are this session's own chain entries. Two Sparring rounds this session are Master's
own: `SPARRING-RESPONSE-PERSONA-DERIVATION-ROUND-2026-08-21.md`,
`SPARRING-RESPONSE-PERSONA-VALIDATION-FAILURE-2026-08-21.md`,
`SPARRING-RESPONSE-COHORT-ICP-REEXAMINATION-2026-08-21.md`. **A separate, concurrent Sparring
session's own three filings exist in the same window and are NOT this Master's work, but ARE
relevant and partially verified in this handover**:
`SPARRING-RESPONSE-PERSONA-DERIVATION-SECOND-ROUND-2026-08-21.md` (the restaufwand-leak finding,
section 4 item 1 below), `SPARRING-RESPONSE-NEBIUS-SECOND-ROUND-2026-08-21.md`,
`SPARRING-SESSION-RECORD-MISBOOT-CORRECTED-OPERATOR-RULINGS-BANKED-2026-08-21-SESSION-3.md` (also
banked a real operator ruling — "accept the 21-note compare-vote split" — read it if the 21-note
question ever resurfaces, it is already closed).

## 4 — WHAT IS NOT DONE, NAMED EXPLICITLY SO IT ISN'T LOST

1. **TEN LESSONS OF NAMED RESTAUFWAND LEAKED ACROSS THE SOW-55 HANDOVER BOUNDARY. THIS IS THE
   MOST IMPORTANT ITEM IN THIS SECTION.** `SOW-38` (this session's own predecessor's re-
   verification pass) found 13 of 29 Tier-1 lessons not confirming clean. One was fixed and merged
   (`two-architectures/07`, via `SOW-41`/`42`). Two carry a standing live-course sign-off
   disposition (`zeo-itam/02`, `/04`). **The remaining TEN have no disposition anywhere in the
   `SOW-40`–`60` range** — independently verified this session via `git log` (the two nebius
   lessons still show exactly 2 commits each, confirming neither was ever hook-fixed) and via grep
   across the SOW chain (only `SOW-38` itself mentions any of the ten by name). They are:
   - **Never Tier-1-fixed at all:** `nebius-token-factory-in-production/01`, `/02`.
   - **Genuine cross-persona regressions:** `tools-memory-and-multi-agent-systems/04`,
     `transformation-tracker-with-claude-code/09`.
   - **Fix-shipped-but-still-failing-persona-review:** `langgraph-agent-orchestration/01`, `/02`,
     `/06`; `tools-memory-and-multi-agent-systems/12`, `/14`; `why-agents-fail/08`.

   A concurrent Sparring session found this leak (`SPARRING-RESPONSE-PERSONA-DERIVATION-SECOND-
   ROUND-2026-08-21.md` §3) and routed it to Master. **Their recommendation, worth taking
   seriously rather than reflexively dispatching fixes**: these ten lessons' failing verdicts were
   produced by the PRE-recalibration persona instrument — the same one `RULING-212` A1/A2 found
   miscalibrated this session (confounded control, receipt-conditioned length gate, zero form-
   awareness). Building fix work against those stale verdicts risks fixing content against a
   reading the corpus has since disowned. **Recommended route (a lean, not a ruling): run
   `RULING-212` A2's own still-pending acceptance test first (needs the operator's ~10 more
   forced-choice votes, see item 2 below); if/when the recalibrated personas can be trusted, re-run
   them against exactly these ten lessons; only findings that SURVIVE recalibration become
   dispatchable fix work.** Whatever you do: **do not let this leak a second time.** Re-enter these
   ten into a tracked queue (an intake, a SOW, or an explicit accepted-as-is ruling) as your first
   or second real act, not as an afterthought.
2. **`RULING-212` A2's own named operator escalation.** The persona-review acceptance test cannot
   be honestly validated until the operator casts roughly 10 more compare-vote ballots where
   "current" is withheld from the choice entirely (forced choice between two non-incumbent
   candidates). This is real, cheap, and only the operator can do it — not agent work.
3. **`RULING-201` A1's two named open items.** The shipped `ICP_IDS` enum's `early` (career-
   changer) value is used by 0 of 11 shipped courses — either the catalogue owes that reader a
   course or the enum owes an honest retirement. The shipped catalogue is genuinely bimodal
   (business-outcome courses for non-programmers vs. agent-engineering courses for people who ship
   systems) — a real product-layer question the operator's own ICP question surfaced, not resolved
   by the ruling amendment since it lives one layer below ICP definition.
4. **A real, unfixed defect in the installed `sow-lint` tool**, found this session: a malformed
   `resolved_by` frontmatter value (prose instead of a recognized citation form) crashes the whole
   `--inbox` command with an uncaught `OSError` from an oversized filesystem path, rather than
   failing that one row gracefully. Worked around this session (fixed the offending SOW's own
   frontmatter), but the tool's own defect is not fixed — it will recur for the next filer who
   writes prose into `resolved_by` instead of a `ruling:`/`commit:`/`rev:`/`superseded-by:`/
   `operator: <sow-path>` form.
5. **Every ICP position landed this session, including its own recommended axis, is a prior with
   zero real enrollment or conversion data behind it** — `students: 0` on all 11 courses, no real
   registrations, `RULING-209` §9's measurement bands unbuilt. Both `RULING-201` A1 and `RULING-212`
   A1/A2 should be held as the operator's best current hypotheses, not settled facts, until real
   buyers or `RULING-209` Q8's free-text field provide a first genuine signal.

## 5 — FIRST ACTS FOR THE SUCCESSOR, IN ORDER

1. Run `sow-lint --triage .` and `sow-lint --inbox content-persona-review` from `org/`. Expect a
   clean board (0 truly open, `NEEDS MASTER` empty) — if it isn't, live state has moved since this
   filing and the tool is ground truth, not this file.
2. **Read section 4 item 1 in full before doing anything else with content.** Re-enter the ten
   leaked lessons into a tracked queue. Do not silently absorb them into a future editorial pass
   without first deciding, per the concurrent Sparring's own recommendation, whether their stale
   pre-recalibration verdicts should be trusted at all.
3. If dispatching any new concurrent stream work, verify isolation yourself with `git worktree
   list`/`git status` before spawning — this session had zero isolation incidents, keep it that
   way rather than assuming the streak continues on its own.
4. The two real open decisions from `RULING-212` A2 and `RULING-201` A1 (items 2-3 above) are both
   cheap and both need the operator's own hands more than agent work — check with the operator
   rather than inventing scope.

## CHANNEL AUDIT

Every claim above is checked against real disk state, real command output, or a real filed
SOW/ruling this session — not summarized from memory alone. The restaufwand-leak finding (section
4 item 1) originated with a concurrent seat, not this Master, and is independently re-verified here
(git log commit counts, a grep across the SOW chain) rather than relayed on trust alone. The tool-
crash self-correction (section 1 item 6) is disclosed in full, including the mistaken amend of an
already-pushed commit, rather than smoothed into "fixed a typo."

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model, MASTER seat,
filing this session's handover.
