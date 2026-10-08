---
sow: build
project: profrod-site
rev: b
n: 2
schema_rev: 16
created: 2026-07-26
updated: 2026-07-26
supersedes: a
status: DESIGN
lifecycle: DECISION-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 0afd83f
last_head_work_repo: <fresh repo, README only — read at first commit>
issue_first: true
ledger:
  - claim: content-decision-taken-real-material-plus-placeholder
    state: FINDING
    commit: 0afd83f
    check: "none — operator decision, 2026-07-26, answering rev-a §2 step 5's OPERATOR DECISION REQUIRED. profrod.ai launches with the operator's OWN courses and writing where they exist, plus placeholder content elsewhere. sa-site's 112 Sovereign Agents documents do NOT ship."
  - claim: manual-deploys-are-the-accepted-standing-mode
    state: FINDING
    commit: 0afd83f
    check: "none — operator decision, 2026-07-26. Vercel's GitHub-app authorisation is unavailable on the free tier, so push-to-deploy is not possible. Manual `make deploy-prod` per update is ACCEPTED, not a defect. rev-a's carry-forward on this is CLOSED; do not re-raise it as a gap."
requested_by: "unknown - pre-schema prose"
done_when: "unknown - pre-schema prose"
restaufwand: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,done_when,restaufwand"
---

# PROFROD-SITE BUILD SOW-2 — the two operator decisions rev-a left open (DECISION-RECORD)

> **Created:** 2026-07-26 · supersedes rev-a. rev-a's charter stands in full; this rev answers the
> two questions it deliberately left to the operator, so the little Claude does not have to ask.

## 1 — CONTENT (answers rev-a §2 step 5)
profrod.ai ships **the operator's own material where it exists — courses, writing — plus placeholder
content for the rest.** Sovereign Agents' 112 documents (OpenCLAW courses, the local-AI stack
directory, SA job listings) arrive with the copy and **must be removed**: they are the other brand's
editorial and shipping them on profrod.ai would be exactly the RULING-062 §3 conflation this repo
exists to prevent.

Practically, for the executing Claude:
- Empty each collection directory under `content/`, then add what exists. `content-collections.ts`'s
  ten collections STAY unless the design drops a section — an empty directory renders an empty
  listing page and builds green (verified: the build reports "10 collections and N documents").
- Placeholder documents must satisfy each collection's zod schema (required frontmatter fields), or
  `content-gen` fails the build. Copy the SHAPE of a real sa-site document, replace the substance.
- Ask the operator for the source material rather than inventing course content; placeholder means
  visibly provisional, not plausible-sounding filler that could be mistaken for real editorial.

## 2 — DEPLOYMENT (closes rev-a §4's carry-forward)
**Manual deploys are the standing mode and are ACCEPTED.** Vercel's GitHub-app authorisation needs a
paid tier; the free tier cannot connect the repo, so there is no push-to-deploy. Every update ships
via `make deploy-prod`, which re-runs `verify-full` (clean install → boundary → lint → typecheck →
test → build) and asks for confirmation before `vercel --prod`.

This is not a gap to be flagged in a future closeout. It is the chosen operating mode, and the
Makefile targets exist precisely to make it a one-command act rather than a remembered sequence.

## 3 — WHAT IS UNCHANGED
rev-a's build order, the seven-coupling finding, the character-swap mechanics (§2 step 4), the
paid-trap list (§3), and the gate (§2 step 6) all stand as written. This rev adds no work; it removes
two blocking questions.

## CHANNEL AUDIT
All decisions/findings filed here: yes. Both items are operator decisions recorded as FINDINGs —
neither is a claim about landed code.
