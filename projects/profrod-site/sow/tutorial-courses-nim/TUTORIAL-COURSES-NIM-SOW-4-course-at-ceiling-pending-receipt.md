---
sow: tutorial-courses-nim
project: profrod-site
rev: a
n: 4
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 3
status: HELD
lifecycle: CLOSEOUT-RECORD
binds: [tutorial-courses-nim]
requested_by: "ruling: RULING-065"
resolved_by: "ruling: RULING-067"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: 5297e0fe56f3ccc871fbe6c13a76d47c78edc0a4
last_head_work_repo: 3a5bfdcf5d97d3750a56dc65edc58ad742da9eb3
issue_first: true
restaufwand: 0
done_when: "A real first-party NIM/GPU-serving receipt lands (ZEO ITAM week 3-4 Verda/vLLM exercise, or another genuinely grounded one), or the operator explicitly directs the ship-now-vs-wait tradeoff named in RULING-067(B); either event reopens this stream to draft lessons 05-06. Until then, restaufwand is genuinely 0 — there is no further unfenced work this stream can do on its own authority."
ledger:
  - claim: sow-3s-own-done-when-fully-satisfied-checked-against-live-disk-not-assumed
    state: FINDING
    commit: "n/a — a verification pass, no new artifact"
    check: "Re-read SOW-3's own done_when clause and resume pointer this session before concluding anything. done_when required: lesson 04 drafted and lint-clean (satisfied: content/courses/nvidia-nim-in-production/lessons/04-multimodal-generation-image-vision-video.md, score 93/100, floor 55, landed profrod-site@32dbf51); _course.md authored folding lesson 01 per RULING-067(A) (satisfied: content/courses/nvidia-nim-in-production/_course.md, landed profrod-site@8095462, module m1 lessonOrder is [02,03,04], module m2 explicitly names lessons 05-06 as held with the reasoning inline); lessons 05-06 remain HELD per RULING-067(B) (satisfied: no brief, no draft, confirmed by directory listing below); course reported complete at 4 shipped units plus 2 held, not silently presented as 6 (satisfied: this SOW and the prior checkpoint report both state this explicitly). ls content/courses/nvidia-nim-in-production/lessons/ this session -> exactly 3 files (02, 03, 04), no 05 or 06 file present anywhere on disk, confirming the hold was actually honored in the filesystem, not just asserted in prose."
    gate: "direct ls of the lessons directory + direct read of _course.md's module m2 + git log --oneline -6 -- content/courses/nvidia-nim-in-production/, this session, cross-checked against SOW-3's own stated done_when line by line"
  - claim: dangling-lesson-05-cta-link-found-and-fixed-a-real-defect-not-manufactured-work
    state: SHIPPED
    commit: "profrod-site@3a5bfdc"
    check: "Before concluding no unfenced work remained, checked for genuinely open small items rather than trusting the checkpoint-complete narrative at face value (grep -rn 'href=\"/courses' across the course's own lesson files). Found a real, live defect: lesson 03's own :::cta directive pointed to /courses/nvidia-nim-in-production/lesson/05-self-hosting-a-nim-container, a lesson that RULING-067(B) holds and that does not exist on disk — a dangling link shipped live in the previously-reported-complete course. This is squarely in scope: fixing a broken pointer inside an ALREADY-SHIPPED lesson is not drafting a HELD lesson, and RULING-067 does not fence it either way. Fixed: lesson 03's CTA now points to /courses/nvidia-nim-in-production/lesson/04-multimodal-generation-image-vision-video (the actual next shipped lesson), with rewritten CTA body text matching lesson 04's real content instead of the no-longer-applicable self-hosting teaser. Re-ran content-lint after the fix: score unchanged at 94/100, ok: true, 0 findings — confirms the fix did not regress the piece. Committed and pushed (profrod-site@3a5bfdc, full pre-push gate clean: 0 errors, 0 warnings, 431 files)."
    gate: "grep -rn 'href=\"/courses' across content/courses/nvidia-nim-in-production/ before the fix (found the dangling link); node scripts/content-lint/index.mjs <file> --json before and after the fix (94 -> 94, ok: true both times, confirming no regression); git log + git push confirming the commit landed on origin, this session"
  - claim: no-further-unfenced-work-exists-restaufwand-genuinely-zero-not-a-guess
    state: FINDING
    commit: "n/a — a scope conclusion, not an artifact"
    check: "Beyond the dangling-link fix above, checked for other genuinely open items before concluding the ceiling is reached: (a) inbound cross-links from other courses/articles to this new course — grep across content/ for 'nvidia-nim-in-production' or 'NVIDIA NIM' outside this course's own directory returns EMPTY, but wiring inbound links/nav/enrollment surfaces is explicitly out of this stream's scope per RULING-065 s7 ('adding either course to site nav, enrollment surfaces, or any commercial mechanic... that is build's lane'), so this is correctly NOT this stream's work, not an oversight; (b) astro check against the full course tree: 0 errors; (c) content-lint against all four files individually (the only reliable method this session, since --all --json broke on an unrelated malformed file elsewhere in the corpus, not this course's own files): _course.md 68/40, lesson 02 95/100, lesson 03 94/100 post-fix, lesson 04 93/100, all ok:true, all clean. No further recon, drafting, or fix is available to this stream on its own authority while lessons 05-06 remain held — the only two paths that reopen this stream (a real receipt landing, or an explicit operator direction) are both events outside this stream's own power to produce."
    gate: "grep across content/ for inbound course references; npx astro check --minimumSeverity error (0 errors); per-file content-lint runs on all 4 course files, this session"
---

# TUTORIAL-COURSES-NIM SOW-4 — the course is at its ceiling; restaufwand is genuinely zero pending a receipt

**Created:** 2026-08-20 · **Status:** `HELD` · **Supersedes:** SOW-3 (`rev a`).

Cites: `TUTORIAL-COURSES-NIM-SOW-3-map-ruled-lesson-04-recon-complete.md` (its own `done_when`,
checked line by line against live disk this rev) · `RULING-067` (s0(B), the standing hold on
lessons 05-06, unchanged by this rev) · `RULING-065` (s7, why inbound nav/enrollment wiring is
correctly out of this stream's own scope, not an oversight).

## WHY THIS REV EXISTS

The operator noticed no stream was visibly working and asked; the coordinator resumed this
stream and asked it to check its own SOW-3 resume pointer rather than either invent busywork or
report nothing. This rev is that check, done honestly: SOW-3's `done_when` is fully satisfied
(verified against live disk, not assumed from the prior checkpoint's own prose), one genuine
small defect was found and fixed while checking, and no further unfenced work exists on this
stream's own authority beyond that fix.

## SOW-3'S DONE_WHEN: SATISFIED, VERIFIED AGAINST DISK

Every clause of SOW-3's own `done_when` line is now true, checked directly rather than trusted:
lesson 04 shipped at 93/100; `_course.md` authored, folding lesson 01 and naming lessons 05-06 as
held with the reasoning stated inline in module `m2` (so a site visitor reading only the course
page sees the same fact this SOW chain does); lessons 05-06 confirmed absent from disk (not just
absent from claims) via direct directory listing.

## ONE REAL DEFECT FOUND AND FIXED WHILE CHECKING (not manufactured work)

Before concluding nothing was left, checked the shipped lessons for loose ends rather than
trusting the "complete" report at face value. Found one: lesson 03's `:::cta` still pointed to
`/courses/nvidia-nim-in-production/lesson/05-self-hosting-a-nim-container`, a lesson `RULING-067`
holds and that does not exist. A dangling link inside an already-shipped, already-reported-clean
lesson. Fixed to point at lesson 04 (the actual next shipped lesson) with matching CTA text.
Re-linted clean (94/100 unchanged), committed and pushed at `profrod-site@3a5bfdc`, full gate
clean.

This is named as the kind of unfenced work the coordinator's instruction meant: real, checkable,
inside this stream's own authority, not requiring the held receipt to act on.

## WHY RESTAUFWAND IS GENUINELY ZERO, NOT A GUESS

Checked three more candidate directions before concluding the ceiling is reached: inbound
cross-links from the rest of the site (none exist yet, correctly out of scope per `RULING-065`
s7's nav/enrollment fence, not an oversight this stream should chase); a full `astro check`
(0 errors); and a fresh per-file `content-lint` pass on all four course files (all `ok: true`,
scores unchanged or improved). None surfaced further work. The only two things that reopen this
stream are named in `done_when` above, and both are outside this stream's own power to produce:
a real first-party NIM/GPU-serving receipt landing, or an explicit operator direction on the
ship-now-vs-wait tradeoff `RULING-067`(B) named as the operator's own call.

## WHAT THIS REV DOES NOT DO

Does not draft, brief, or scaffold lessons 05-06 — `RULING-067`(B)'s "no brief, no draft" holds
unchanged. Does not touch site nav, enrollment surfaces, or any cross-course linking — `RULING-
065` s7's fence, unchanged. Does not manufacture a receipt or fact-substitute one for a
production claim — the refusal rule stands exactly as `RULING-067` distinguished it from lessons
02-04's legitimate mechanical-pattern substitution.

## RESUME POINTER

None, by design — this rev's own `done_when` is an external trigger (a receipt, or an operator
direction), not a next act this stream schedules itself. Standing by. The next SOW in this chain
should be filed the moment either trigger lands, citing whichever one it was.

## CHANNEL AUDIT

The disk-verified done_when check, the one real defect found and fixed, and the honest
zero-restaufwand conclusion are all recorded here in full — nothing left only in chat.

— `tutorial-courses-nim` stream, 2026-08-20.
