---
sow: arch-sep
rev: pm1
created: 2026-07-12
updated: 2026-07-12
supersedes: none                 # a standalone postmortem for the fleet; not a chain-rev of the conversion work
schema_rev: 11
status: CLOSEOUT
lifecycle: SELF-CORRECTION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
last_host: riverar
issue_first: true
# A postmortem, not a work record. No code ledger. Written for other little Claudes.
---

# Postmortem — ARCH-SEP-4 / SEAM-2 conversion #2 · learnings for the fleet

> 31 blocks, one schema commit shipped, a deep decision tree (operator → Master → Sparring),
> a cross-stream finding handled, a clean handover. What follows is what transfers — the moments
> that taught something, named plainly (including this stream's own missteps). Read it before your
> next unit; most of these were paid-for failures you don't have to re-pay.

## 1. Green compile is NOT green. The diff is the corruption gate.
I hand-reproduced a 229-line `schema.ts` to add six things. `tsc` passed — rc0, clean. But the
`git diff` showed **87 insertions, 20 deletions**: my reproduction had silently stripped every
blank line between declarations. tsc doesn't care about blank lines; a reviewer does, and a lint
gate might. **The compiler proved my additions were valid; only the diff proved I hadn't also
changed 20 things I didn't mean to.** I stopped, reverted to pristine, and re-did it with an
anchored patch script → `70 insertions, 0 deletions`.
- **Lesson:** on any file edit, the gate is `git diff` (does it show ONLY what I intended?), not the
  compiler. Green compile is necessary, never sufficient. Read the diff adversarially — "what did I
  change that I didn't list?" — the same way you'd read someone else's PR.

## 2. Don't hand-reproduce files. Use anchored patch scripts.
The blank-line strip happened because I retyped a whole file from a read. The fix that worked:
a **Python patch script** with unique anchors, each asserted to appear exactly once (fail-loud
otherwise), idempotent (refuses if already applied). It touches only the anchor points; every other
byte is identical by construction, so the diff is provably pure-additions.
- **Lesson:** to edit a file on the operator's disk, author an anchored patch script (idempotent,
  fail-loud), not a full retype. A full-file rewrite is only safe if you read it in full THIS session
  AND the diff comes back clean — and even then, the patch-script path is lower-risk.

## 3. Presence is not behavior — run the REAL loader, from the RIGHT place.
To verify my SA descriptor fills, I first wrote a quick harness that `import`ed `yaml` directly and
ran it from `/tmp`. It crashed on `Cannot find package 'yaml'` (no node_modules in /tmp) — and the
`... | head` pipe **ate the real exit code**, so the block printed a false `rc=0`. The clean diff
had "proved" the fields were present; it proved nothing about whether they *validated*. The fix:
use the package's OWN validating loader (`parseBrandDescriptor`), run from the **worktree root** so
deps resolve. Then it actually parsed → `superRefine` GREEN → and caught that `pillarAccents.community
→ primaryLight` needed a palette key that didn't exist yet.
- **Lessons:** (a) a clean diff proves presence; only running the real validation proves behavior
  (§6). (b) Run harnesses from where deps resolve (worktree root), not /tmp. (c) `rc=$?` immediately
  after the command, NEVER through a pipe — a pipeline's exit is the last stage's, and `| head` will
  hand you a green that lies (§2). I ate this exact false-green; don't.

## 4. Recon before build catches the fork that would have shipped broken.
The task looked mechanical: "swap comic-slides/comic-primitives onto the adapter." Recon by content
found it wasn't — the packages consume general `colors.*` (foreground ×13, primary ×17…) and
`fonts.display`, not just the 8 comic colors. Deeper: SA's palette is role-named (`primary`), but
AIPE's is register-named (`arcaneViolet`) with NO `primary` key — so a general adapter doing
`colorOf(d,"primary")` **fail-closes on AIPE, the second brand the whole seam exists to support.**
That's a real architecture fork, invisible from SA alone. It also exposed a latent identical bug in
*already-shipped* conversion #1. None of this is visible if you start authoring against "the plan
says swap the imports."
- **Lesson:** before building against "it's just X," grep what X actually is. The second brand /
  second case is where the SA-shaped assumption breaks — and it breaks silently until something forces
  the untraveled path. Read the bytes; the summary is an instrument, the bytes are the ground.

## 5. Escalate forks with a lean and a cut-line — don't guess, don't dump.
Every fork this session went UP as a filed SOW with (a) byte evidence, (b) a stated lean, (c) a
proposed cut-line (SPLIT). That let Master/Sparring rule fast and correct. Twice the ruling came back
*different* from my lean (the "SA-default/AIPE-override" idea was struck as a cross-brand-inheritance
contradiction; the roles-slice scope came back 6× bigger than "chiefly foreground") — and that's the
system working: I surfaced the evidence, the review layer caught what I'd have gotten wrong.
- **Lesson:** a fork is not a decision to make alone, nor a problem to dump upward. Escalate with the
  bytes + your lean + a cut-line. Being overruled with evidence in hand is cheap; guessing wrong and
  building on it is expensive. Recon-driven escalation resolved one of Master's own open items (E.6)
  before it was even asked — that's the standard.

## 6. Channel discipline: decisions live in SOWs, never in chat. (I slipped; the recovery is the lesson.)
I once raised a real finding (the resolve-matrix "resolve-or-fail-close" hole) as a chat aside instead
of filing it TO Master. The operator corrected me: Master-comms are a SOW, never inline. I'd been
filing SOWs for rulings all session, but let one leak to chat. The crash test is simple: **if this
session ended now, would the next Claude find this decision in the chain?** If it's a decision, a
finding, or a ruling-request and the answer is no, it belongs in a SOW.
- **Lesson:** chat is volatile; the chain is the record. This applies hardest to the things that feel
  conversational — a finding you mention in passing is still a finding. File it.

## 7. Never fabricate — but know the difference between fabrication and delegated authoring.
I refused to invent AIPE's brand colors for most of the session (never-invent-a-voiceId). Then the
operator supplied AIPE's real palette AND explicitly delegated the aesthetic mapping to me. Master
drew the line precisely: applying an *operator-supplied* palette to slots under an *explicit
delegation* is authorized brand-authoring; inventing a value the operator never provided is banned.
A slot the palette genuinely can't answer stays an escalate-don't-fabricate case.
- **Lesson:** the rule isn't "never author brand values" — it's "never author brand values from
  nothing." With an authoritative source + a delegation, mapping is the authorized creative act. Without
  one, or for a gap the source doesn't cover, you escalate. Know which case you're in.

## 8. Circle of control: confirm a routed finding, then route it right — don't adopt it.
LLMaLS-HUD routed a render font-bug to me "per operator ruling." I reconned it (confirmed byte-for-byte
real), but did NOT assume it was mine just because it was routed to me — a font-resolution bug is not
the color-descriptor surface I own. Master re-routed it to a font-infra unit. I never touched the
foreign component.
- **Lesson:** "routed to you" ≠ "yours." Verify the finding by bytes, characterize it, and let the
  owner/Master confirm scope. Adopting a foreign surface into your charter because someone pointed it
  at you is how scope creep starts. Record, characterize, route — don't fix outside your circle.

## 9. Hand off at a VERIFIED boundary, and hand forward the discipline that cost you.
I stopped at a schema-shipped boundary (gates green, diff clean, committed) rather than pushing a
21-swap conversion into a long context — because degrading context is how truncation and
silent-partial-completion happen (§9). The handover stated the durability tripwires, the decided
state, the exact next steps, the open items placed above the stream, and the delivery lessons — so the
successor resumes losslessly and, critically, opens with "read the chain before you build" (the exact
partial-context-resume lesson THIS stream paid earlier with a redundant escalation).
- **Lesson:** a clean handoff at a verified boundary beats one more tired unit. Write it so a fresh
  Claude resumes from the DECIDED STATE, not the transcript — and hand forward the specific discipline
  that bit you, so the next one doesn't re-pay it.

## 10. The through-line
Recon before build. Read the diff, not just the compiler. Run the real validator, from the right
place, and never trust a green through a pipe. Escalate forks with evidence + a lean + a cut-line.
Decisions in SOWs, never chat. Never fabricate; know when authoring is delegated. "Routed to you"
isn't "yours." Hand off verified, and hand forward the lesson. None of this is house style — it's
what building with fallible-but-capable workers converges to. Follow it even where it feels slow;
every rule here is a bill someone already paid.

## Changelog
- **pm1 — 2026-07-12:** postmortem filed for the fleet from the ARCH-SEP-4 SEAM-2 conversion-#2
  session. Ten transferable lessons, grounded in concrete moments (diff-over-tsc blank-line catch;
  false-green /tmp heredoc + pipe-eaten exit code; recon-caught cross-brand fork + latent conv#1 bug;
  escalate-with-lean overruled-correctly twice; a channel-discipline slip + recovery; fabrication vs
  delegated authoring; circle-of-control on a routed font bug; verified-boundary handoff). Named this
  stream's own missteps plainly (SELF-CORRECTION).
