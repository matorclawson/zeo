---
sow: slides
project: profrod-site
rev: c
n: 3
schema_rev: 16
created: 2026-08-07
updated: 2026-08-07
supersedes: b
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-slides
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/profrodai/org-slides
branch: feat/slides
last_host: ENG-UK-0006
issue_first: true
ledger:
  - claim: five-repackaged-candidates-each-sourced-by-filename
    state: FINDING
    commit: self
    check: "s2 lists five candidates; every one names its source deck filenames under quackslides/weeks/ and asserts no new authoring per RULING-033 A1(b); a sixth was considered and REJECTED as requiring new material, recorded at s3"
  - claim: sow-2-invisibility-claim-was-overstated
    state: FINDING
    commit: self
    check: "sow-lint --inbox slides -> '2 documents' and --triage -> 'profrod-site/slides SOW-2 HELD'; both read the WORKTREE, so a branch-filed SOW is visible to a seat in that worktree and invisible to one elsewhere -- narrower than SOW-2 s2's claim"
  - claim: held-put-my-request-in-the-wrong-queue
    state: FINDING
    commit: self
    check: "sow-lint --triage -> SOW-2 appears under PAUSED (waiting to be picked up), NOT under NEEDS MASTER (which lists three other open questions); status HELD does not register a ruling-request"
  - claim: readme-invisibility-is-a-non-finding
    state: FINDING
    commit: self
    check: "sow-lint on projects/profrod-site/sow/slides/README.md -> '1 skipped (no frontmatter)'; it is a 7-line signpost, not a SOW, and needs no migration -- recorded so a successor does not chase it"
requested_by: "unknown - pre-schema prose"
done_when: "unknown - pre-schema prose"
restaufwand: "unknown - pre-schema prose"
resolved_by: "ruling: 036"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,done_when,restaufwand,resolved_by"
---

# SOW - `slides` Rev c - five repackaged candidates, two self-corrections, and one request to Master

## 0. The request, stated first because it is the point of this filing

**REQUESTED OF MASTER:** merge the `slides` chain down to trunk.
- `SLIDES-SOW-1` - `e075d6c` on `feat/slides-sow-1` (pushed) - the deck inventory.
- `SLIDES-SOW-2` - `d859e56` on `feat/slides` (committed, unpushed) - the findings.
- This SOW - `feat/slides`.

**Why it needs Master:** `.claude/settings.json` does not allow `git push` for a seat, and
`.claude/agents/zeo-master.md` names push/merge/rebase/reset as *"exactly Master's acts"*, with the
deny list existing so a stream is MECHANICALLY unable to touch a trunk. The return ritual it
specifies - rebase onto `origin/main`, gate on the branch, merge `--no-ff` from the main-holding
tree, gate again, push - is Master's, start to finish. **I am not asking permission to do it; I am
asking the seat that owns it to do it.**

**Filed RULING-REQUESTED and not HELD, correcting rev b** - see s4.

## 1. What changed since rev b

Rev b filed HELD and stated the filing-location fork. Rev c supersedes it with: the A1(b)-conformant
candidate set (s2), the correction to two claims rev b got wrong (s4), and the request above moved
into a status Master's triage actually surfaces.

## 2. FIVE CANDIDATE SESSIONS - repackaging only, each traceable to its source decks

Per `RULING-033` A1(b): nothing newly authored; the repackaging is SELECTION and FRAMING only;
multiple candidates; each names its source decks by filename. Per `RULING-034 s5`: the frame is
UPSKILLING and RELEVANCE - what changes for someone whose profession is being repriced.

All source paths are relative to `/Users/riverar/repos/profrodai/ducktyper-ai/quackslides/weeks/`.
Every candidate below is a CUT of material that already exists. **The operator picks; this is an
inventory, not a recommendation.**

### C1 - Stop Prompting, Start Delegating
- **Overview:** The shift from a model that answers to one that does bounded work you can check:
  briefing before delegating, right-sizing a task, demanding evidence rather than assurances, durable
  instructions, and nothing shipping without a signature. Uses worked office cases - two spreadsheets
  that disagree, a contract folder becoming a renewals tracker, a monthly report that writes itself.
- **Duration:** 90 minutes · **Audience:** Executive-programme participants and faculty; no
  engineering background assumed · **Format:** Lecture with live demonstration
- **Sources:** `claude-code-business/slides.md` (whole spine, already business-voiced)
- **New material required:** none.

### C2 - The Demo Worked, The Project Failed
- **Overview:** Why capable systems fail in organisations: the five warning signs - no way to measure
  "right", starting at the deep end, nowhere to send hard cases, confidently wrong and liable, nobody
  can name the cost - and what good looks like, with autonomy earned in stages.
- **Duration:** 75 minutes · **Audience:** Executive programmes; risk, operations and governance
  faculty · **Format:** Lecture
- **Sources:** `why-ai-projects-fail/slides.md` (whole); optional close from
  `cdtm-saturday/slides.md` (the cost-of-wrong matrix)
- **New material required:** none.

### C3 - What You Are Actually Buying: The Two Layers
- **Overview:** The model is a commodity; the harness is the product. Why the expensive half is the
  scaffolding around the model - and what that means for a buyer evaluating a vendor, a proposal, or
  an internal build. Framed as a procurement and evaluation literacy session.
- **Duration:** 60-75 minutes · **Audience:** Executives and faculty who commission or evaluate AI
  work rather than build it · **Format:** Seminar
- **Sources:** `why-ai-projects-fail/slides.md` (the two-layers arc, "the model is a commodity now",
  "what the harness actually is"); `two_architectures_one_day/slides.md` (harness definitions, "most
  projects fail on the harness, not on the model")
- **New material required:** none. **Note:** overlaps C2's source deck - the two are alternatives
  cut from one body, not a pair to run together.

### C4 - Where the Human Goes: Designing the Loop
- **Overview:** The cost-of-wrong matrix and where judgement belongs in an automated process -
  review queues, escalation paths, the audit trail, and the failure modes that hit every human-AI
  loop. A workforce-design argument rather than an architecture one.
- **Duration:** 90 minutes · **Audience:** Operations leadership, executive programmes; mixed
  technical comfort · **Format:** Seminar with worked cases
- **Sources:** `cdtm-saturday/slides.md` (cost-of-wrong matrix, human review queue, the trace, the
  two failure-mode pairs); `sovereign-agent-masterclass/slides.md` (the refined delivery - "where to
  put the human gate", "the audit trail: why it matters more here")
- **New material required:** none. **Caveat:** both source decks are engineer-facing in their
  component sections; the cut must take the matrix and gate-placement arcs and leave the
  six-component architecture out. That is selection, not authoring.

### C5 - When It Talks: What Goes Wrong in Voice
- **Overview:** Why voice systems fail differently from text ones - turn-taking, the system
  disagreeing with itself, handoffs that lose everything - plus the compliance clock (EU AI Act
  Article 50, August 2026). Sector-relevant for anyone whose organisation runs a phone channel.
- **Duration:** 60-90 minutes · **Audience:** Executive programmes with a services, telecoms or
  customer-operations bent; regulatory and compliance faculty · **Format:** Lecture with recorded
  failure examples
- **Sources:** `voice-agents-not-chatbots/slides.md` (current version - use this one);
  `why-voice-ai-2/slides.md` and `why-voice-ai-og/slides.md` are its superseded ancestors and are
  NOT to be cut from
- **New material required:** none. **Caveat:** narrowest audience of the five; include only if the
  institution's programme has a services or regulatory angle.

## 3. THE SIXTH CANDIDATE, REJECTED - and it is the gap

**A session for the manager overseeing a team whose roles are being repriced** - job redesign,
workforce transition, what a non-builder should ask before approving a deployment - **is the most
obvious business-school ask and the corpus cannot supply it.**

Every deck in `quackslides/weeks/` is either written for the person doing the building, or is a
firm-level/theoretical argument. **Constructing this session would require authoring new material,
which `RULING-033` A1(b) explicitly disqualifies** - and A1(b) states that a candidate needing new
material *"is evidence the corpus lacks that session"*, to be reported as a gap. **This is that
report.** It is not a task this stream can close by working harder.

**Also recorded, unchanged from SOW-1:** the two live workshop cards
`content/workshops/the-zero-employee-organization.md` and
`content/workshops/steering-an-agent-operation-by-the-numbers.md` have **no source deck in this
corpus**. They read as drawn from the ZEO theory dossiers in `profrodai/brand`. That is not a defect
in them - it is a statement that this inventory cannot vouch for them, and `RULING-034 s5`'s
"the derived set supersedes any that the corpus does not support" needs Master's read on whether
that clause reaches cards sourced from a corpus this stream was not pointed at.

## 4. TWO SELF-CORRECTIONS TO REV B

**(a) "Invisible to every inbox" was overstated.** Measured after filing rev b:
`sow-lint --inbox slides` reports **2 documents**, and `--triage` shows **`profrod-site/slides SOW-2
HELD`**. Both read the WORKTREE. So a branch-filed SOW is visible to a seat sitting in that
worktree and invisible to one elsewhere - narrower than rev b's claim, and rev b asserted it as
measured when it had been inferred from `1d29516`'s commit message. **The remedy is unchanged:
merge.** The overstatement is corrected, not the request.

**(b) HELD was the wrong status and put the request in the wrong queue.** Rev b chose HELD reasoning
from the terminal-state rule. Measured consequence: `--triage` files SOW-2 under **PAUSED - waiting
to be picked up**, while **NEEDS MASTER** lists three other streams' open questions and not mine.
**A ruling-request filed as HELD does not reach the seat that answers it.** The terminal-state rule
governs a chain's last word at a committed pause; this stream is not pausing - s5's work is
unfenced and continuing - so RULING-REQUESTED is correct and this rev carries it.

**Non-finding, recorded so a successor does not chase it:** the inbox's
`1 INVISIBLE (pre-schema)` is `README.md`, a seven-line signpost with no frontmatter. Correctly
skipped. No migration owed.

## 5. WHAT IS FENCED AND WHAT IS NOT

**FENCED by s0's open request:** nothing this stream can do about its own filings reaching trunk.
**NOT FENCED, and where this stream works next:** the charter's DoD still owes **one deck migrated
end to end as the worked proof**. That work needs `content/` only - my lane per `RULING-027 s1` -
and it does not depend on the merge. My lean on the pick is `claude-code-business/slides.md`, the
same deck behind C1: newest in the corpus, already business-voiced, least translation loss. **Before
converting it I owe the full-body overlap check SOW-1 s2 named as outstanding**, so it is not shipped
as a duplicate of a live article.

## 6. RESUME POINTER

Worktree `/Users/riverar/repos/profrodai/profrodai/org-slides`, branch `feat/slides`. The chain is
SOW-1 (`e075d6c`, **on `feat/slides-sow-1`, not here**) -> SOW-2 (`d859e56`) -> this. SOW-1's deck
inventory and translation pricing stand unamended; its s5 is superseded by s2 above.

## Channel audit
All decisions/ruling-requests this session are filed in the SOW chain: **yes.** The request at s0 was
first put to the operator in chat, which made a messenger into a decision-maker; it is filed here
because the corpus is the channel and a request stated in prose is one Master cannot find by
enumerating.
