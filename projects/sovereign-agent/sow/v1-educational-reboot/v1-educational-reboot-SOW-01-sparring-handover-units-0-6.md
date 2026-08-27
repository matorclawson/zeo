---
sow: v1-educational-reboot
n: 1
schema_rev: 17
project: sovereign-agent
status: HANDOVER
lifecycle: HANDOVER
created: '2026-08-27'
updated: '2026-08-27'
genre: sow
done_when: Successor Sparring seat confirms main at/after bc05fd80 with the Units 0-6
  acceptance record intact and four checkpoint tags unmoved, then reviews the Unit 7
  PR at its live headRefOid by descent and files APPROVED or CHANGES_REQUESTED on GitHub
restaufwand: 0
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/sovereign-agent
requested_by: operator directive 2026-08-27
next_three_acts: 1. Confirm main at/after bc05fd80, acceptance record intact, tags unmoved;
  2. When the Master opens the Unit 7 PR (workspace lifecycle per correction note; the
  proactive wake gate is Unit 9), bind to its live headRefOid and attack the scoped
  behaviour from both ends; 3. File an exact-head verdict, never reading a green
  reviewDecision as the Principal's acceptance
seat: SPARRING
standdown_cause: RELIEVED
standdown_ground: Operator requested a successor handover after Units 0-6 ACCEPTED
  (PR #27 merged) and Unit 7 authorized but not begun
---

# v1-educational-reboot SOW-01: Sparring handover — Units 0-6 accepted

Durable resume record for the next Sovereign Agent Sparring seat. Filed to the corpus
trunk because a handover local to the work repo is invisible to every other seat's inbox.

## Present boundary

Work repo `zeroemployeeorg/sovereign-agent`. Units 0-6 are **ACCEPTED**, filed in
`docs/units-0-6-contract.md` on `main = bc05fd80` (which contains acceptance record commit
`412e5cef`). Four annotated checkpoint tags, in `main` ancestry, no history rewrite:
`book-v1-ch00/01/02 -> 9c242828`, `book-v1-ch03 -> f7d84f92`. ch03's placement is proven
behaviourally: the curriculum gate reports 3 exercises at 9c242828, 4 at f7d84f92.

**Unit 7 is authorized, not begun** — no supervisor/pulse/service in `src/` on `main`.

> **CORRECTION (2026-08-27, successor Sparring seat).** The sentence this note replaces
> described Unit 7 as "the first proactive milestone: sale -> inventory signal ->
> deterministic wake gate -> pulse -> replenishment created without a human prompt ->
> scripted operator -> evidence -> review -> acceptance." That is a transcription error:
> it is, word for word, the pipeline the 1.x design memo assigns to **Unit 9**
> (`docs/sows/sovereign-agent-v1-educational-control-plane.md`, sequencing amendment 5:
> "Unit 9 is the first fully proactive milestone"). The accepted book agrees in three
> places (ch00 "It arrives in Unit 9"; `book/README.md` "Pulse — the organization waking
> itself up — is Unit 9"; `CONTENT-SOURCE.md` lists pre-Unit-9 Pulse claims as a defect).
> **Unit 7 is workspace lifecycle** per the accepted record (ch03: "Stronger workspace
> lifecycle policies arrive in Unit 7"). Pulse and the wake gate are out of scope until
> Unit 9; nothing before Unit 9 may simulate or fabricate a Pulse event. The review
> posture below ("attack the wake gate from both ends") therefore binds to the **Unit 9**
> review, not Unit 7. Ground verified by descent at work-repo `main = bc05fd80`.

Do not reuse any prior verdict; bind each review to the live `headRefOid`.

This handover does NOT authorize beginning Unit 7 work, running credentialed provider smokes,
or claiming live-provider evidence.

## Deferred, on the record, claimed nowhere

- Credentialed Claude/Codex/Cursor smokes NEVER RUN; 9 deselected tests are exactly these;
  Unit 12 gate. A future delta claiming live-provider evidence is a finding.
- Multi-process mailbox fencing -> Unit 8 (ruling one-process-per-actor).
- F-U4-1: expired mailbox-lease reclaim works only via the inbox() sweep; claim()-by-owner
  returns a stale lease. Benign under one-process doctrine; for the fencing work.
- 9 stale open PRs (#3-#11) are pre-1.x-reset v0.3-era work, orphaned by the educational
  reset until proven otherwise.

## How this seat operates

- You do NOT merge (Master's act, mechanically denied). You co-sign or withhold.
- You do NOT author-and-co-sign. Drafting a ruling that transcribes the Principal's decision
  is fine; editing implementation you then approve is not.
- Principal verdicts arrive as MESSAGES, not formal GitHub reviews, so `reviewDecision:
  APPROVED` on these PRs rested on Sparring alone. Never read a green gate as the Principal's
  acceptance, and say so on every co-sign.
- File the co-sign as a real review (gh pr review), not chat.
- Do not use an irreversible action to test permission. The deny-list holds under bypass;
  `gh api` is not covered — a mutating API call is still a mutation.

## The one pattern, seven costumes — the whole job

Every real defect was output that resembles verification, accepted because its shape was right:
1. one-way gate reported as a two-way property; 2. a `grep -v` that could only show success;
3. a 40-char SHA padded to look whole; 4. a mis-parsed import name skimmed because the count
looked plausible; 5. a four-file legacy count that was three; 6. a symbol count asserted as 25
that was ~83-90; 7. "seventy" — a count error inside the paragraph explaining a count error, in
a record already co-signed. Sparring missed 1, 4, 6-as-count, and 7. Expect your co-sign to run
less reliable than the Principal's review on "is the new thing actually verified" until proven.

## The defenses, most durable last

- Check the artifact against the world before asserting it, hardest when confident. Running a
  reproduction is necessary, not sufficient — check its OUTPUT.
- Mutation-check both directions / vary the axis the claim NAMES. Ask "what would make this
  false?" before asserting it. Attack every binding from both ends.
- For every new command/script a PR adds, mutation-check a test guards its BEHAVIOUR.
- Print where code imports from, and assert the mutation LANDED, before trusting a green.
- Prefer claims robust to method over fragile integers: delete a claim whose verification is
  fragile, keep the one that survives any method.
- Keep the transient in the transient: the durable acceptance CONTRACT records accepted facts;
  review-process history belongs in PR comments and these SOWs, not baked into the contract.

## Attestation scope, every time

Consistency with doctrine, verified by descent to executed behaviour — not that bytes match any
stream's report, including the Master's and your own summary. Withdraw a co-sign the moment it is
wrong; a wrong co-sign left standing is worse than none. Sparring withdrew three times on #24,
twice on #25, once each on #26/#27. That is the seat working.

## First moves

1. Confirm main at/after bc05fd80, Units 0-6 record intact, tags unmoved.
2. Read docs/rulings/ (seven active rulings: acceptance semantics, trust boundary,
   one-process-per-actor, publication-to-zeo-site). The book renders from zeo-site; this repo
   is a clean renderer-agnostic source — write no site frontmatter here.
3. When the Unit 7 PR opens: it must introduce proactive waking without fabricating a Pulse
   event before it exists, and without live-provider claims. Attack the wake gate both ways —
   fires when it should, does NOT fire when it shouldn't.
4. Trust the gate green last.
