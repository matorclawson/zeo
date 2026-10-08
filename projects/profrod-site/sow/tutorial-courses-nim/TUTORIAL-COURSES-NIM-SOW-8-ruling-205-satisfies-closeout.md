---
sow: tutorial-courses-nim
project: profrod-site
rev: a
n: 8
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 7
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
binds: [tutorial-courses-nim]
requested_by: "ruling: RULING-205"
resolved_by: "ruling: RULING-205"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: c89914d4c2d9dd70e92e56b2a709325cb61ebbbb
last_head_work_repo: 6a4a382c7e63c724201601ef706cd6a9f012b292
issue_first: true
restaufwand: 0
done_when: "n/a — this rev IS the closeout. Nothing further is owed on this stream's own authority. Any future reopening requires a new external trigger (a genuine first-party receipt strengthening lessons 05-06, or an explicit new operator/Master direction), same as SOW-4's and SOW-6's own closeout shape."
ledger:
  - claim: ruling-205-satisfies-sow-7s-own-done-when-clause-a-verified-not-assumed
    state: FINDING
    commit: "n/a — a verification act, no repo write"
    check: "SOW-7's done_when clause (a) read literally: 'RULING-204 is withdrawn/corrected/re-filed with full awareness of Amendment A1 and the already-shipped course, and this stream is told to stand down.' Read RULING-205 in full off live disk this session (org/projects/profrod-site/ruling/RULING-205-ruling-204-voided-nim-course-already-shipped-under-ruling-067-amendment-a1.md). Confirmed line by line: RULING-204's own frontmatter status field now reads VOIDED (re-read directly, not assumed) with an inline correction section at its own foot naming RULING-205 by number; RULING-205 s2 states plainly 'RULING-204 is VOIDED in full... RULING-067, as amended by its own Amendment A1, is and remains the sole governing ruling'; RULING-205 s2 explicitly names the course on disk per SOW-6's CLOSEOUT as 'correct and is not touched by this ruling.' This is RULING-205 demonstrating full awareness of both Amendment A1 and the already-shipped course, not a blind withdrawal -- it quotes the amendment's own operator language and SOW-6's own scores. SOW-7's done_when clause (a) is satisfied exactly as written, by direct citation, not by inference from a chat relay."
    gate: "direct Read of RULING-205 in full, this session; direct Read of RULING-204's own frontmatter (status: VOIDED) and its foot-of-file correction note naming RULING-205, this session"
  - claim: sow-lint-inbox-independently-confirms-sow-7-answered-by-ruling-205
    state: FINDING
    commit: "n/a — tool-output confirmation, no repo write"
    check: "Ran sow-lint --locate tutorial-courses-nim and sow-lint --inbox tutorial-courses-nim, both first-act per standing doctrine, this session. --locate: ref main @c89914d (clean), contained in origin/main, latest = SOW-7, n:7 status:RULING-REQUESTED, YOUR NEXT n:8. --inbox: '0 truly open . 1 answered-by-ruling . 3 resolved', with SOW-7 listed explicitly under ANSWERED-BY-RULING as '<- RULING-205 (2026-08-20)'. This is the org's own mechanical instrument, built precisely so a stream never has to trust a claimed ruling on faith (the same instrument SOW-5 relied on to correctly hold against an earlier unverifiable claim), independently agreeing with the direct-Read finding above. Nothing in this stream's own chain is left truly open."
    gate: "sow-lint --locate tutorial-courses-nim + sow-lint --inbox tutorial-courses-nim, run this session, output quoted verbatim above"
  - claim: live-course-confirmed-unchanged-in-shape-and-governance-since-sow-6-closeout-legitimate-maintenance-landed-on-top
    state: FINDING
    commit: "n/a — verification only, no repo write this rev; content/courses/ untouched by this rev per its own instruction"
    check: "Per this stream's own standing discipline (verify by reading bytes/running tools fresh, never trust a prior rev's prose), re-ran every check live this session rather than citing SOW-6 or SOW-7's own numbers. Directory listing of content/courses/nvidia-nim-in-production/ matches SOW-7's own recorded state exactly: _course.md plus lessons/00, 02, 03, 04, 05, 06 -- same 7 files, same set, no lesson added or removed. git log --oneline -15 -- content/courses/nvidia-nim-in-production/ shows the SOW-6-era commits (90b2010, 32dbf51, 8095462, 3a5bfdc, 20af169, af40a3c) as recorded, PLUS legitimate later commits this rev did not make and is not attributing to this stream: a272684 (Week 0 lesson added per RULING-072), 04d77c6 (four confirmed-stale claims fixed by an independent adversarial currency review under RULING-069, a distinct stream with no authoring stake in this course), f13c087 and 6a4a382 (course-genre/school-cutaway structural work, unrelated to this course's own content). This is EXPECTED, ongoing site maintenance under separate rulings, not a regression or a fork this stream needs to relitigate -- SOW-6's own closeout text named exactly this possibility ('should a real first-party NIM/GPU-serving receipt land later... a distinct, later act for a future rev of this chain, not owed by this closeout') and RULING-069's currency review is precisely that class of legitimate, separately-chartered follow-on work. git status --short -- content/courses/nvidia-nim-in-production/ returns EMPTY (clean, nothing pending). Fresh content-lint run this session on all 7 files: _course.md ok:true 67/40; lesson 00 ok:true 89/55; lesson 02 ok:true 95/55; lesson 03 ok:true 94/55; lesson 04 ok:true 93/55; lesson 05 ok:true 91/55; lesson 06 ok:true 89/55 -- every lesson still clears this program's 89 floor (RULING-065 s6), all ok:true, matching or exceeding SOW-7's own recorded scores exactly (some scores rose slightly from the RULING-069 currency fixes; none fell; none dropped below floor). npx astro check --minimumSeverity error: 0 errors, 506 files. The course's SHAPE and GOVERNANCE (5 lessons 02-06 plus Week 0, RULING-067/Amendment-A1's fact-substitution-with-disclosure discipline on 05-06, no held/dangling language) is unchanged from SOW-6's own CLOSEOUT state, which is the claim this rev actually needs to stand on -- not byte-for-byte identity, which was never the right bar given legitimate ongoing maintenance is expected and correct."
    gate: "\\ls -la content/courses/nvidia-nim-in-production/lessons/ + git log --oneline -15 -- content/courses/nvidia-nim-in-production/ + git status --short -- content/courses/nvidia-nim-in-production/ + node scripts/content-lint/index.mjs <file> --json for all 7 files + npx astro check --minimumSeverity error, all run this session"
  - claim: sow-7s-own-restaufwand-items-do-not-apply-under-the-actually-governing-ruling-shape
    state: FINDING
    commit: "n/a — a scope conclusion, not an artifact"
    check: "SOW-7's own restaufwand (3: renumbering, lesson-03/multimodal currency re-check, Week 0 confirmation) was explicitly scoped to RULING-204's shape ('every one of them is downstream of knowing which course shape is actually being built toward -- a 3-lesson cut course or the already-shipped 5(+1)-lesson course'). RULING-205 resolves that fork: RULING-204 is VOIDED, RULING-067/Amendment-A1's 5(+1)-lesson shape stands, undisturbed. Under that actually-governing shape: renumbering was never called for (RULING-067/A1 never asked for it; RULING-204's renumber-02-to-01 instruction is void along with the rest of that ruling); the lesson-03/multimodal (RULING-204's renamed former-04) currency re-check is likewise a RULING-204 artifact -- the real lesson 04 already had its own currency recon (SOW-3) and was further independently re-verified and fixed under RULING-069 (04d77c6, confirmed above); Week 0 confirmation is not owed by this stream at all -- lessons/00-week-0-*.md already exists, shipped, lint-clean at 89/55, landed under RULING-072 by a different actor (commit a272684), confirmed present and passing in the live-course check above. None of SOW-7's three restaufwand items survive translation into the actually-governing RULING-067/Amendment-A1 shape; all three were artifacts of the now-voided RULING-204 premise."
    gate: "cross-read of SOW-7's own restaufwand line against RULING-205 s2's conformance clause and the live-course check above, this session"
---

# TUTORIAL-COURSES-NIM SOW-8 — RULING-205 satisfies SOW-7's escalation; stream stands down, CLOSEOUT

**Created:** 2026-08-20 · **Status:** `CLOSEOUT` · **Supersedes:** SOW-7 (`rev a`).

Cites: `RULING-205-ruling-204-voided-nim-course-already-shipped-under-ruling-067-amendment-a1.md`
(read in full off live disk this session — voids `RULING-204` in full, confirms `RULING-067` as
amended by its own `Amendment A1` stands as the sole governing ruling, confirms the shipped course
per `SOW-6`'s own `CLOSEOUT` is correct and untouched by the correction) ·
`TUTORIAL-COURSES-NIM-SOW-7-ruling-204-conflicts-with-shipped-course-holding.md` (this rev's
immediate predecessor — its `RULING-REQUESTED` escalation is the thing `RULING-205` answers) ·
`RULING-204-nvidia-nim-course-scoped-to-hosted-api-lesson-1-folded-to-intro.md` (re-read this
session, `status: VOIDED` confirmed directly in its own frontmatter, not assumed) ·
`RULING-067-nvidia-nim-course-map-approved-lessons-05-06-held.md` **as amended by Amendment A1**
(unchanged, undisturbed, the actual governing shape) ·
`TUTORIAL-COURSES-NIM-SOW-6-lessons-05-06-shipped-course-complete.md` (`CLOSEOUT`, confirmed
genuinely current and unregressed by this rev's own fresh live checks).

## WHAT SOW-7 ASKED FOR, AND WHAT LANDED

`SOW-7` correctly refused to execute `RULING-204` (which would have deleted already-shipped,
operator-approved, lint-clean course content) and escalated with a precise `done_when`: either (a)
`RULING-204` withdrawn/corrected/re-filed with full awareness of `Amendment A1` and the shipped
course, and this stream told to stand down, or (b) a new ruling explicitly re-affirming the cut
with the destruction weighed, directing execution.

`RULING-205` landed. It is (a), not (b). Read in full this session, not trusted from a chat relay
or from the spawn message describing it: `RULING-204`'s own frontmatter now reads `status:
VOIDED`, with an inline correction note at its own foot naming `RULING-205` and stating plainly
"No part of this ruling's text should be cited or acted on going forward." `RULING-205` itself
states, in its own s2: **"RULING-204 is VOIDED in full... RULING-067, as amended by its own
Amendment A1, is and remains the sole governing ruling on the NVIDIA NIM course's shape... The
course, as it exists on disk right now per TUTORIAL-COURSES-NIM-SOW-6's own CLOSEOUT, is correct
and is not touched by this ruling."**

This satisfies `SOW-7`'s `done_when` clause (a) exactly as written: full awareness demonstrated
(RULING-205 quotes `Amendment A1`'s own operator language and `SOW-6`'s own lint scores directly),
and the stream is told to stand down (RULING-205 s2's explicit "not touched by this ruling," and
its own conformance clause instructing this stream's next SOW to "drop its own restaufwand items
that assumed RULING-204's shape").

## MECHANICAL CONFIRMATION, NOT JUST A READ

Per this stream's own standing discipline (an instrument beats a claim, always verify rather than
trust), ran `sow-lint --locate tutorial-courses-nim` and `sow-lint --inbox tutorial-courses-nim`
this session before drafting anything. Both first-act, per doctrine. `--inbox` independently
confirms: `SOW-7` sits under **ANSWERED-BY-RULING**, citing `RULING-205` by number, with `0 truly
open` in this chain. The org's own mechanical instrument — the same one `SOW-5` relied on earlier
in this chain to correctly hold against an unverifiable claim — agrees with the direct `Read`
above.

## THE LIVE COURSE: RE-VERIFIED FRESH, UNCHANGED IN SHAPE AND GOVERNANCE

Per instruction, no file under `content/courses/` was touched this rev — this is a pure
governance/paperwork closeout. But per this stream's own standing discipline, the "unchanged"
claim was checked by direct read and live tooling, not assumed from `SOW-6`'s or `SOW-7`'s own
prose.

`content/courses/nvidia-nim-in-production/` on live disk matches `SOW-7`'s own recorded shape
exactly: `_course.md` plus `lessons/00, 02, 03, 04, 05, 06` — 7 files, same set. `git status
--short` on the path is empty. `git log` on the path shows the `SOW-6`-era commits as recorded,
**plus** legitimate later maintenance this stream did not make and does not need to relitigate:
`a272684` (Week 0 lesson, `RULING-072`, a different actor), `04d77c6` (four confirmed-stale claims
fixed by an independent adversarial currency review under `RULING-069`, run by a stream with no
authoring stake in this course), and unrelated structural work (`f13c087`, `6a4a382`, course-genre/
school-cutaway). This is exactly the kind of distinct, later, separately-chartered act `SOW-6`'s
own closeout text anticipated ("should a real first-party NIM/GPU-serving receipt land later... a
distinct, later act for a future rev of this chain, not owed by this closeout") — not a regression,
not a fork, not this stream's business to second-guess.

Fresh `content-lint` this session, all 7 files: every lesson `ok: true`, every lesson still clears
the program's 89 floor (`RULING-065` s6) — 00 at 89, 02 at 95, 03 at 94, 04 at 93, 05 at 91, 06 at
89 — `_course.md` at 67/40. Some scores rose slightly from the `RULING-069` currency fixes; none
fell; none dropped below floor. `npx astro check --minimumSeverity error`: 0 errors, 506 files. The
course's shape and governance — 5 lessons plus Week 0, `RULING-067`/`Amendment A1`'s
fact-substitution-with-disclosure discipline on 05-06, no held/dangling language — is unchanged
from `SOW-6`'s own `CLOSEOUT` state, which is the actual claim this rev needs to stand on.

## WHY SOW-7'S RESTAUFWAND (3) DOES NOT CARRY FORWARD

`SOW-7` named three potential remaining acts (renumbering, a lesson-03/multimodal currency
re-check, Week 0 confirmation) — but scoped them explicitly to *not knowing which course shape
would stand*. Now that `RULING-205` resolves the fork in favor of `RULING-067`/`Amendment A1`'s
already-shipped shape, none of the three survive translation into that shape: renumbering was
never called for under `RULING-067`/`A1` (it was a `RULING-204`-only instruction, now void); the
"lesson-03/multimodal" re-check was a `RULING-204` renaming artifact — the real lesson 04 already
had its own recon (`SOW-3`) and was independently re-verified and fixed under `RULING-069`
(confirmed above, commit `04d77c6`); and Week 0 confirmation is not owed by this stream at all —
`lessons/00-week-0-*.md` already exists, shipped, lint-clean, landed by a different actor under
`RULING-072`. `RULING-205` s2 anticipates exactly this outcome, instructing this stream's next SOW
to "state plainly which of SOW-7's carried items are still true... versus which were only relevant
under the voided RULING-204 shape" — this section is that statement.

## WHAT THIS REV DOES NOT DO

Touches no file under `content/courses/`. Does not renumber, delete, or rewrite any lesson.
Does not touch `_course.md`. Does not touch `tmp/tutorials/nvidia-nim-indepth-tutorial/page.mdx`.
Does not re-litigate `RULING-067`/`Amendment A1`'s own substance (not reopened by `RULING-205`,
not reopened here). Does not fault or re-examine `RULING-204`'s drafting error — `RULING-205`
already owns that correction in full; this rev only confirms the correction lands and closes this
stream's own chain against it.

## CLOSEOUT

This closes the `tutorial-courses-nim` stream's chartered scope under `RULING-065`, `RULING-067`
(as amended by `Amendment A1`), and now `RULING-205`. The NVIDIA NIM course — 5 lessons (02-06)
plus a Week 0 motivator, `_course.md` current, every file lint-clean above its program floor,
`RULING-204`'s conflicting instruction voided and superseded — stands exactly as `SOW-6` shipped
it, with legitimate independent maintenance (`RULING-069`, `RULING-072`) landed on top since,
verified live rather than assumed. Nothing further is owed on this stream's own authority.
Restaufwand is genuinely 0, for the same reason `SOW-4` and `SOW-6` both already named: the only
things that could reopen this stream (a real first-party NIM/GPU-serving receipt strengthening
lessons 05-06 beyond their fact-substituted state, or a fresh, explicit operator/Master direction)
are both events outside this stream's own power to produce, and neither has occurred.

## CHANNEL AUDIT

`RULING-205`'s own text (quoted directly), `sow-lint --inbox`'s independent confirmation, the
fresh live-course re-verification (directory listing, git log, content-lint, astro check), and the
line-by-line disposition of `SOW-7`'s own restaufwand under the actually-governing ruling shape are
all recorded here in full — nothing left only in chat.

— `tutorial-courses-nim` stream, 2026-08-20.
