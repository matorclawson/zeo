---
sow: social-connectors
n: 4
schema_rev: 17
project: zeocore
status: PROGRESS
lifecycle: DECISION-RECORD
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
restaufwand: 2
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/zeocore
requested_by: "social-connectors-SOW-03-token-acquisition-guide.md, citing RULING-409 s6d"
branch: docs/token-acquisition-guide
last_head_sow_repo: 331c8e8514834f772ba23edd5efc88cd6a141d0f
last_head_work_repo: bb8e1e53556a1fdc48e4997651be3e465b92b542
last_host: matormini-01.local
issue_first: true
resume_cost: 1
done_when: "PR #11 (zeroemployeeorg/zeocore) merges to trunk AFTER Sparring judges the Lucy standard satisfied for Bluesky and LinkedIn per SOW-03's own done_when; .env.example already carries an entry for every platform the guide covers, verified in this SOW's ledger; make verify already exits 0, verified in this SOW's ledger"
next_three_acts: ["Sparring reviews the merged guide content against the Lucy standard for Bluesky and LinkedIn specifically (perceptual verdict, not self-certifiable per SOW-03)", "Master or the LinkedIn/Bluesky connector streams confirm the .env var names this guide committed to (BLUESKY_IDENTIFIER/BLUESKY_APP_PASSWORD, LINKEDIN_CLIENT_ID/LINKEDIN_CLIENT_SECRET) match what the shipped connectors actually read once oauth2.py and the LinkedIn provider land", "extend coverage to a further platform only once its portal flow can be live-confirmed, per SOW-03's hard constraint against unverified instruction"]
supersedes: social-connectors-SOW-03-token-acquisition-guide.md
ledger:
  - claim: spawn-brief-disagreed-with-disk-on-two-material-points
    state: FINDING
    commit: org@331c8e8514834f772ba23edd5efc88cd6a141d0f
    check: "This stream's spawn message named n:7 (1-6 taken) and named Google as co-first-priority with Bluesky for the Lucy-standard acceptance bar ('Bluesky and Google first... then LinkedIn'). zeo --locate social-connectors, run from the corpus, reported YOUR NEXT n:4 supersedes:3 with only 4 files on disk (DESIGN-01, SOW-01, SOW-02, SOW-03) -- n:5/6 do not exist. The charter SOW-03's own done_when and RULING-409 s6c/6d both name Bluesky and LinkedIn as phase one and the Lucy-standard pair, never Google, and RULING-409 s6c states the asymmetry explicitly: Bluesky needs neither blocker, LinkedIn needs both, which is why the two are paired -- Google is not part of that pairing anywhere in the ruling. Followed disk and the charter over the spawn message per this seat's own standing instruction ('the tool reads disk; a spawn message that disagrees with it is wrong') and per RULING-206's note that this session runs its own commands rather than trusting a relay. Filed at n:4, not n:7. Reported here rather than silently overridden, since a Master reading only the spawn transcript would expect n:7 and Google-first framing that the actual charter does not contain."
    gate: "social-connectors-SOW-03-token-acquisition-guide.md done_when; RULING-409 s6c/s6d"
  - claim: n4-collision-risk-observed-live-in-the-shared-corpus-checkout
    state: FINDING
    commit: org@331c8e8514834f772ba23edd5efc88cd6a141d0f
    check: "The primary org checkout at /Users/rodbot/code/zeroemployeeorg/org was found, mid-session, checked out to a foreign branch (master/integrate-briefs-20-23-20260831, not main) carrying an UNCOMMITTED, untracked file projects/zeocore/sow/social-connectors/social-connectors-SOW-04-bluesky-provider-shipped.md -- a competing n:4 for this same chain, from what is presumably the SOW-02 bluesky-provider stream, not yet committed anywhere (confirmed: absent from git log --all for that filename, and absent from origin/main). This file's own n:4 was written and graded correctly against origin/main@331c8e85, where the chain genuinely has only 4 files and n:4 is free -- but a real collision is possible if the bluesky-provider stream commits its own n:4 first. Did NOT touch, stage, or move the foreign file; moved this SOW's own authoring into an isolated worktree (/private/tmp/org-social-connectors-token-guide, branch social-connectors/token-acquisition-guide-sow04 off origin/main) per RULING-221's subagent-isolation rule, rather than committing into the shared, foreign-occupied checkout. Reported so Master can arbitrate ordering between the two n:4 claims rather than either stream silently discovering a collision at push time."
    gate: "RULING-221 (subagent isolation); RULING-208 (same-id collision is a human question, never a tool's guess)"
  - claim: bluesky-and-linkedin-and-google-notion-github-guide-written-and-gated
    state: VERIFIED
    commit: zeocore@bb8e1e53556a1fdc48e4997651be3e465b92b542
    check: "GET-STARTED.md's Integration Authentication section rewritten from 6 lines (Google only) to full step-by-step coverage of Google (Drive/Mail/Calendar), Notion, GitHub, Bluesky, and LinkedIn. .env.example gains GOOGLE_CLIENT_SECRETS_FILE, GOOGLE_CREDENTIALS_FILE, BLUESKY_IDENTIFIER, BLUESKY_APP_PASSWORD, LINKEDIN_CLIENT_ID, LINKEDIN_CLIENT_SECRET (grep -c for bluesky|linkedin now returns >0, was 0 per SOW-03's own finding). make verify: 2537 passed, 4 skipped, 90.15% coverage (>= 90% required), full 8-stage doctrine gate exits 0. make test-docs passes including the repository-relative link checker. Pushed as zeroemployeeorg/zeocore PR #11 (docs/token-acquisition-guide branch off origin/main @8f609c3b). Executed and verified by this seat."
    gate: "SOW-03 done_when (.env.example entry per platform; make verify exits 0)"
  - claim: linkedin-page-association-is-a-real-prerequisite-not-previously-named
    state: FINDING
    commit: zeocore@bb8e1e53556a1fdc48e4997651be3e465b92b542
    check: "Live-fetched from LinkedIn's own help docs (linkedin.com/help/linkedin/answer/a1667239 and corroborating search of linkedin.com/help/linkedin/answer/a1665329): every LinkedIn developer app, including one using only the self-serve Share on LinkedIn product for personal-profile posting, must be associated with a LinkedIn Page at creation. This was NOT named in RULING-409 s6a/s6d or SOW-03's own binding content list, which covered 'which product' (Share on LinkedIn vs Community Management API) but not this additional creation-time step. Not a partner-review blocker -- the create-app form lets the user create their own Page on the spot and they become its admin automatically, so it does not gate on a third party's approval -- but it is a real extra step a Lucy-standard reader would otherwise hit unguided. Folded into the guide's LinkedIn section as step 2. Executed by this seat via WebFetch/WebSearch against linkedin.com and learn.microsoft.com."
    gate: "SOW-03's hard constraint: an unverified portal flow may not be written as instruction; a confirmed omission is worse than an absent guide"
  - claim: five-platforms-remain-explicitly-uncovered-by-design-not-oversight
    state: FINDING
    commit: zeocore@bb8e1e53556a1fdc48e4997651be3e465b92b542
    check: "Instagram, TikTok, Threads, X, and YouTube are named in the guide's closing 'A note on what is not here' section rather than documented, because RULING-409 s6 lists each as carrying at least one still-unverified fact (Threads tester hatch, TikTok domain-verification, YouTube upload quota, X pricing -- X's pricing pages confirmed JavaScript-rendered by this seat's own earlier WebFetch attempt returning no figures) and SOW-03's hard constraint forbids writing an unconfirmed flow as instruction. TikTok/YouTube's silent-restriction behavior (200 OK while forced private/self-only, per RULING-409 s5) is named as a forward-looking warning without a step-by-step flow, since the flow itself is what remains unconfirmed, not the existence of the silent-failure risk."
    gate: "RULING-409 s6, s7 (platform facts still open); SOW-03 hard constraint on unverified portal flows"
  - claim: linkedin-oauth-token-exchange-not-documented-because-oauth2py-does-not-exist-yet
    state: FINDING
    commit: zeocore@bb8e1e53556a1fdc48e4997651be3e465b92b542
    check: "social-connectors-DESIGN-01-oauth2-helper-shape.md status is OPEN (loopback vs manual-paste vs both, undecided) and src/zeo_core/integrations/core/ contains no oauth2.py as of zeocore@8f609c3b (confirmed by this seat via ls). The LinkedIn section of the guide therefore documents only the portal-side prerequisite (Client ID/Secret via the Share on LinkedIn product) and explicitly states the code-side authorization-code exchange is not yet built, rather than inventing a redirect-URI/token-exchange flow the codebase cannot yet execute. This is a genre boundary, not a gap: SOW-03 charters the acquisition guide, not the oauth2.py helper (that is DESIGN-01's open question, unrescheduled here)."
    gate: "social-connectors-DESIGN-01-oauth2-helper-shape.md status:OPEN; RULING-409 s4"
scope: "project:zeocore"
---

# SOW-04 — the token-acquisition guide, delivered for five platforms

**Status:** PROGRESS · **Lifecycle:** DECISION-RECORD

Supersedes SOW-03 (the charter). Delivers the guide SOW-03 chartered, for
Google, Notion, GitHub, Bluesky, and LinkedIn — the five platforms whose
acquisition flow could be confirmed against a live or in-repo source.
Filed PROGRESS, not CLOSEOUT, because SOW-03's own acceptance bar is a
Sparring perceptual verdict on the Lucy standard, which this seat cannot
self-certify.

## What shipped

`zeocore` PR #11 (`docs/token-acquisition-guide` branch off `origin/main`
`8f609c3b`), touching only `GET-STARTED.md` and `.env.example` — no `src/`
files, staying collision-free with the three other streams live in this
repo (google/docs, bluesky provider, drive+calendar fresh-directory
alignment).

`GET-STARTED.md`'s "Integration Authentication" section grew from six
lines (Google only) to five full per-platform walkthroughs, each naming
the exact portal, page, and field a non-technical reader needs — not just
the general shape of the flow. `.env.example` gained a matching entry for
every platform covered.

## The spawn-versus-disk discrepancy, reported per standing instruction

This stream's spawn message named `n:7 (1-6 taken)` and framed the Lucy
standard's acceptance pair as **"Bluesky and Google first... then
LinkedIn."** `zeo --locate`, run from the org corpus as instructed,
reported `YOUR NEXT n:4 supersedes:3`, with only four files on disk
(DESIGN-01, SOW-01, SOW-02, SOW-03) — n:5 and n:6 do not exist in this
chain. The charter (SOW-03) and its own `requested_by` (RULING-409 s6c/6d)
both name **Bluesky and LinkedIn** as the phase-one, Lucy-standard pair;
Google is never named as part of that pairing anywhere in the ruling.
RULING-409 s6c states the asymmetry the pairing rests on explicitly:
Bluesky needs neither blocker cleared, LinkedIn needs both — that is what
makes the two of them, specifically, the meaningful test pair, not a
substitution of either for Google.

Followed disk and the charter over the spawn message, per this seat's own
boot instructions ("THE TOOL READS DISK. A SPAWN MESSAGE THAT DISAGREES
WITH IT IS WRONG"). Filed at n:4. Reported here, not silently corrected,
so a Master reading only the spawn transcript is not surprised by a
missing n:7 or by Google's absence from the Lucy-standard framing above.
Google is still covered in the guide's body — SOW-03's own binding content
explicitly keeps Google, Notion, and GitHub gaps in scope — it is simply
not one of the two platforms the acceptance test names.

## New finding folded in: LinkedIn requires a Page at app creation

Confirmed live against LinkedIn's own help documentation
(`linkedin.com/help/linkedin/answer/a1667239`,
`.../a1665329`): every LinkedIn developer app — including one using only
the self-serve Share on LinkedIn product for personal-profile posting —
must be associated with a LinkedIn Page at creation. Neither RULING-409
nor SOW-03 named this. It is not a partner-review blocker: the create-app
form lets the user create their own Page on the spot and they become its
admin automatically, so no third party's approval is required. But it is a
real step a Lucy-standard reader would otherwise hit unguided, so it is
now step 2 of the guide's LinkedIn section.

## What is confirmed live versus marked unconfirmed

**Confirmed live this session:**
- LinkedIn: Share on LinkedIn product, `w_member_social` scope, self-serve
  via My Apps → Products tab — against Microsoft's own LinkedIn API docs.
- LinkedIn: mandatory Page association at app creation, self-service —
  against LinkedIn's own help docs.
- Bluesky: app-password creation path (Settings → Privacy and Security →
  App Passwords) — via WebSearch corroborating multiple independent
  sources, since direct `docs.bsky.app` fetches redirect-looped to a dead
  host (`bsky.network` 404) every attempt. Marked in-guide as
  search-corroborated rather than a direct doc quote, honestly.
- Google Drive/Calendar default `SCOPES` — read directly from
  `service.py` in this repo, not inferred or guessed.

**Explicitly marked unconfirmed / not written as instruction:**
- Google OAuth Testing-mode refresh-token expiry behavior — reported from
  third-party sources, not a verbatim Google quote; the guide says so.
- The LinkedIn OAuth2 authorization-code exchange itself — not documented
  as a flow, because `oauth2.py` does not exist yet and
  `social-connectors-DESIGN-01` is still `status: OPEN` on loopback vs.
  manual-paste. The guide states this gap rather than inventing a
  redirect-URI flow the codebase cannot yet run.
- Instagram, TikTok, Threads, X, YouTube — left out of the guide entirely.
  Each carries at least one fact RULING-409 s6 lists as still unverified.

## Acceptance status

`make verify` exits 0 (2537 passed, 4 skipped, 90.15% coverage, full
8-stage doctrine gate). `make test-docs`, the prose/link gate the brief
flagged by name, passes including the repository-relative link checker.
Both run and verified by this seat before pushing.

**Not yet closed**: the Lucy standard itself — could a non-technical
reader with no terminal and no prior developer-portal experience obtain a
working credential for Bluesky and for LinkedIn by following this guide
alone. That is SOW-03's own acceptance predicate, and SOW-03 itself is
explicit that this is a Sparring perceptual verdict, not a test this seat
can self-certify. `status: PROGRESS`, not `CLOSEOUT`, until that review
lands.

## What this SOW does NOT do

- Does not merge the PR. Master gates merges to trunk.
- Does not build `oauth2.py` or resolve DESIGN-01's open loopback-vs-paste
  question — out of this charter's scope, per SOW-03's own "does not
  implement any connector."
- Does not extend coverage to Instagram, TikTok, Threads, X, or YouTube.
- Does not assert Google's Testing-mode token-expiry behavior as verified
  fact — named as reported, not confirmed against Google's own docs
  verbatim.

## Restaufwand

Two acts remain: (1) Sparring's Lucy-standard review of the merged guide
for Bluesky and LinkedIn specifically, and (2) once the LinkedIn/Bluesky
connector code and `oauth2.py` land, confirming this guide's committed
`.env` variable names (`BLUESKY_IDENTIFIER`/`BLUESKY_APP_PASSWORD`,
`LINKEDIN_CLIENT_ID`/`LINKEDIN_CLIENT_SECRET`) still match what the
shipped code actually reads — `BLUESKY_*` was matched against the live
in-progress bluesky-provider branch's own code at write time (read-only,
not a dependency), but that branch has not merged, so drift before merge
remains possible.
