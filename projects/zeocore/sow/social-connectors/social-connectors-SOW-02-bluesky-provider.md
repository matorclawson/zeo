---
sow: social-connectors
n: 2
schema_rev: 17
project: zeocore
status: DRAFT
lifecycle: CHARTER
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
restaufwand: 5
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/zeocore
requested_by: "RULING-409 s6c step 2 (Bluesky in parallel), on the operator's phase-one directive naming Bluesky and LinkedIn"
branch: master/social-connectors-scope-20260831
last_head_sow_repo: e122c2a04febd226d2a55aec29df20555ac37fdb
last_head_work_repo: 8f609c3bddd66b3af3003fe5c5a4ce6c52dd1f65
last_host: matormini-01.local
issue_first: true
resume_cost: 2
done_when: "an OPERATOR-RUN live post reaches a real Bluesky account and the operator confirms it is VISIBLE (not merely HTTP 2xx) -- doctrine s8 checkpoint 1, eyes on a real result, credential held by the operator and never in the corpus; AND construction succeeds from a FRESH directory with no config; AND the credential file is mode 0600; AND make verify exits 0 with coverage >= 90.0 percent"
next_three_acts: ["design the provider abstraction against this one concrete provider", "implement auth (pasted app password) + post + facet byte offsets", "read the post back and assert visibility"]
supersedes:
ledger:
  - claim: bluesky-needs-neither-blocker-cleared
    state: FINDING
    commit: zeocore@8f609c3bddd66b3af3003fe5c5a4ce6c52dd1f65
    check: "Bluesky authenticates with a pasted app password, so no OAuth2 flow exists to need oauth2.py (blocker 2). If written to mail's deferred-config pattern it is immune to blocker 1 by construction. Asymmetry recorded in RULING-409 s6c."
    gate: "RULING-409 s6c"
  - claim: credential-write-precedent-exists-in-repo
    state: VERIFIED
    commit: zeocore@8f609c3bddd66b3af3003fe5c5a4ce6c52dd1f65
    check: "notion/auth.py:225 calls fs.write_json(self.credentials_file, credentials, atomic=True, mode=0o600) with the comment naming RULING-356. Read at the bytes by Master. Bluesky's pasted app password is the same credential class and follows it."
    gate: "RULING-356"
---

# SOW-02 — Bluesky, the provider that proves the abstraction

**Status:** DRAFT · **Lifecycle:** CHARTER

RULING-409 s6c step 2. **Starts immediately, in parallel with SOW-01**, because it
waits on neither blocker.

## Why Bluesky first

No OAuth, no developer app, no approval, no env var — the credential is an app
password the user pastes. It proves the **entire provider abstraction end to end**
while `oauth2.py` is still being designed, so the helper is later designed against a
real second consumer rather than in the abstract.

## Scope

- The provider abstraction, designed against this one concrete provider.
- Auth from a pasted app password; credential written **0600, atomic**, following
  `notion/auth.py:225`.
- Post, plus **client-side byte-offset computation for rich-text facets** (links and
  mentions) — the one real implementation wrinkle here, named so it is not discovered
  late.

## Acceptance — visibility, not status

The `done_when` predicate. **A 2xx is not the test**: RULING-409 s5 rules that
acceptance asserts VISIBILITY, and while Bluesky does not silently downgrade posts the
way YouTube and TikTok do, the discipline is set here, on the easy case, so it is
already habitual when it reaches the platforms that do.

**Fresh-directory construction is an acceptance criterion, not a hope** — asserted,
not left to whichever config pattern the implementer happens to copy.

## The credential is the operator's, and never ours

The operator offered a real Bluesky credential. **It must not enter this corpus, an
agent message, or a transcript** — doctrine §8: secrets come from the operator's
environment, never from a seat, never echoed into files or findings. A token pasted
into a relayed thread is in that transcript permanently.

**The live test is therefore OPERATOR-RUN**, at phase-one close: he holds the
credential, runs the walkthrough, and confirms a real post appears. That is §8
checkpoint 1 — a perceptual verdict, which is his and not a seat's.

It matters more here than usual: **Bluesky is the one phase-one target with no
silent-failure mode.** A post either appears or it does not, so an operator's eyes
settle it completely — unlike YouTube and TikTok, where a 200 can hide a forced-private
post.

## What this SOW does NOT do

- Does not build `oauth2.py`. Bluesky has no OAuth flow to exercise it.
- Does not port Postiz code. RULING-409 s6b A: specification and test oracle only,
  and **translation to Python is still a derivative work**.
- Does not implement scheduling. RULING-409 s6b B: that seam is above the provider.
