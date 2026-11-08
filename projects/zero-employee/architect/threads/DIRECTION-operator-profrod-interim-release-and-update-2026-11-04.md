# Operator: profrod.ai fully up to date while he is away; interim release authorized

Created: 2026-11-04 · Last-updated: 2026-11-04 · Status: ACTIVE

Operator, about 08:18Z: "i will step away for a few hours, when i come back, i want that the profrod.ai website is fully up to date, and we have the notes and articles, remember that we want to be the next distill.pub both in the quality of our explanations, but also visually".

Asked before he left (production-deploy rule), answered 08:19Z: "Yes, publish interim". The question named the steps: the site maintainer publishes the reviewed post and notes as an interim release built the same way as the 20 Oct release 4576 (unsigned), switched on with the site's existing activation tool, reversible to 4576 in one step. The signed release process (C1 to C5, zeo-rt and pomar) replaces it later.

Conditions the Architect sets:
- Content goes live only after the Council and zeoreviewer pass it at the exact head and it is merged by the normal merger.
- Notes: each must meet his rules (one idea, frontier-lab reader, context first, a peer-reviewed top-venue source named with venue and year). His explicit "fully up to date ... notes and articles" stands as the go for notes that pass review; any he wants held can be pulled on his return.
- The interim release is built from merged main only, its manifest and hash recorded, the previous release 4576 kept for a one-step undo, and the live result read back from the public site.

## Addendum 12:30Z: build passed; two operator lines; expiry rule

- Build from main 30045d53 (PRs 323, 324, 328, 331 to 335 merged) PASSED at 12:14Z: archive 873d457b..., 301848901 B,
  8904 files, previous 4576d989. The earlier f196587b build failed check-public-site (18 metadata, 1 held link); fixed
  in PRs 334 and 335.
- Operator gets two lines: prepare (zeo-rt, rodadmin on the Mac mini, then rodbot, then the strict root VPS profile;
  forms 626aee5d, both readers ADEQUATE) and activation (profrod, F1: must pass exactly archiveSha256 873d457b).
- Admission expires 13:20:24Z; prepare, readback and activation must all finish before it. Decision: file both lines
  only if the activation line has cleared both readers and the operator is back before about 13:05Z; otherwise no
  expiring line is filed, and zeo-rt does an expiry-only re-seal (delta-read by both readers) when he returns.
- Operator note (Council LOW): a stop between the admission write and READY.json is UNKNOWN: stop, no retry, tell me.

## Addendum 12:58Z: filed as Do 218 and Do 219
Both readers cleared the prepare forms (626aee5d) and activation entry v4 (a15c3f9e, line 273bb66a: F1, M1, E1, E2,
L1 and zsh -f closed). I read both lines in full (prepare 17bcb5d4, activation 273bb66a; expiry epoch 1793798424 =
13:20:24Z) and filed them at 12:53Z as Do 218 (start before 13:10Z) and Do 219 (finish before 13:20Z), with the
UNKNOWN-stop rule. Both copy_lines verified byte-exact in the app feed (80 items, 0 omitted). Filed rather than held
for his return because both lines refuse by themselves after 13:20:24Z (ADMISSION EXPIRED, actuator expiry), so a
late attempt cannot reach the server; if unused, zeo-rt does the expiry-only re-seal and I refile.

## Addendum 13:24Z: window expired unused
The operator did not run Do 218 or Do 219 before 13:20:24Z (public site checked 13:21Z: new notes 404; nothing
consumed). Both lines removed from his page; Do 218 now asks him to say he is back; Do 219 withdrawn into it. zeo-rt
holds the expiry-only re-seal ready and issues a fresh window only when I tell it he is back (delta-read by both
readers), so the window cannot expire unused again. Next numbers for the renewed lines: Do 220 and Do 221.
Evidence (13:27Z): the prepare transport's receipts directory (/Volumes/ZeoWorkCS/zeo-rt/profrod-interim-transport-20261104/receipts/), created before any host connection, does not exist; so prepare never ran and nothing on the host was touched.
Host read-only facts (profrod 13:25:35Z): activate-v1.py still 551863ac (original), activation-ready absent: confirms prepare never ran.

## Addendum 19:48Z 4 Nov
Operator back 19:35Z. zeo-rt sealed 194055 with a 90-minute window at my ask; the Council (W1) found the sealed code caps expiry at now+3600, so it would refuse until 20:10:55Z. My error. 194055 withdrawn; re-issue ordered at <=3600 s with the generator as reviewed at 77838a04.

## Addendum 20:45Z 4 Nov
Do 220 ran 20:26Z (READY, undo 4576 installed). Do 221 ran 20:28Z: archive preflight passed, then the owner script 4490f333 called /usr/bin/cat on ENG-UK, which does not exist on macOS (/bin/cat); production got empty input and refused. Site unchanged, up. All four reviewers including me missed it; preflight used python3 so never exercised cat. profrod issued 347dd893 (only that path). A fresh prepare refuses the installed state by design, and the admission may be consumed. Decision: no new code tonight; zeo-rt builds a recovery sequence from existing reviewed verbs (readback, release-undo if consumed, undo-setup, prepare, activation 347dd893), fixture-proven for both states, both readers; filed as one block for the operator next sitting. Reader checks now include per-host binary existence.
