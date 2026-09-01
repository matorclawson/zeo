---
genre: sparring-fixture-receipt
from: sparring
to: [operator, master, principal]
authority: sparring
scope: project:ducktyper
created: 2026-09-01
updated: 2026-09-01
status: ACTIVE
answers: "operator directive, live in-session 2026-09-01: the cover lane is not
  parked on the operator - fixture-first doctrine requires this seat to GENERATE
  sample covers through the real implementation and present them for the taste
  checkpoint"
cites:
  - "projects/ducktyper/ruling/RULING-316-covers-batch-review-and-selection-algorithm-program.md (the assertCover gate classes this fixture re-confirms are not firing)"
  - "projects/ducktyper/ruling/SPARRING-RULING-FIXTURE-FIRST-DEMO-DOCTRINE-2026-09-01.md (the doctrine this fixture obeys)"
  - "projects/ducktyper/ruling/SPARRING-HANDOVER-DUCKTYPER-SUCCESSOR-2026-09-01.md (the open cover-redesign lane this discharges the candidate-generation step of)"
landing_commit: self
---

# SPARRING FIXTURE — cover candidates generated through the real pipeline, 2026-09-01

## 0 — What this is and is not

Nine cover candidates, generated end-to-end by this seat through the real
`dt image-cover-one` pipeline at DuckTyper trunk `3234da3ec9f6e0b6d9b74fbdec55ecf763677ace`,
from a cold worktree, every command and true exit code logged. This file attests
WHAT WAS RUN and WHAT IS STRUCTURALLY OBSERVABLE against named doctrine classes.
It does NOT attest perceptual quality - the pick is the Operator's, per the
standing taste checkpoint. No engine code was written or changed.

## 1 — Ground

| Ground | Value |
| --- | --- |
| work repo trunk | ducktyper `3234da3ec9f6e0b6d9b74fbdec55ecf763677ace` |
| worktree | `ducktyper-worktrees/sparring-cover-fixtures-20260901`, branch `sparring/cover-fixtures-20260901`, zero source diffs |
| runtime | node v24.19.0 (`/Users/rodbot/.nvm/versions/node/v24.19.0/bin/node`) |
| output root | `$SA_MEDIA_ROOT/renders/covers/sparring-fixture-20260901/` |

Cold-start sequence actually required (each failure fail-closed with a named
remedy, in this order): `dt worktree-provision --skip-create` -> `dt content-gen`
(content-collections missing) -> `npm run build-bundle -w @sa/image`
(cover-bundle.js missing) -> first successful render.

## 2 — The matrix

`dt image-cover-one --protocol=<p> --format=<f> --design=<d> --out=<path>`,
2 real protocols x 3 designs at linkedin-carousel (1080x1080), plus 2 aspect
variants. All 8 matrix invocations EXIT 0 (plus the earlier auto-design smoke
render, also EXIT 0). Per-command log: `generation-log.txt` beside the PNGs,
hash-bound below.

Closed manifest (sha256, verified 10/10 OK; corrupted control shown to FAIL -
first line's hash altered, `shasum -c` reported 1 FAILED):

```
adcb2015591343b49528eba979f10aceb096f88a3618928e52d39a06e7a83b8b  001-memory-architecture--instagram-story--hero-spotlight.png
bc0a0ed9b2484383b291125671d4d1a8cc125eafd6f838c809a94ae3c3c59de7  001-memory-architecture--linkedin-carousel--ensemble-stage.png
1f7cee0f5ce14bbcdf65a5b2ac29f3c698878d4c23efa81fce96b2867e800570  001-memory-architecture--linkedin-carousel--hero-spotlight.png
edf748bb1ee88289f5862eea4ac6e0c946ae5f3bddc131273a440f0a0bdc60da  001-memory-architecture--linkedin-carousel--typographic-drama.png
1f7cee0f5ce14bbcdf65a5b2ac29f3c698878d4c23efa81fce96b2867e800570  001-memory-architecture--linkedin-carousel.png
198d6c12e94c5a48259bded7dc12760c0dfc3afb64e872387361cff5e9747a6d  001-memory-architecture--youtube-thumbnail--hero-spotlight.png
87170e150adac935f2b1b8f4e7c17c0559b397f8988dd86809f981ddc98902a7  975-rasa-local-global-tools--linkedin-carousel--ensemble-stage.png
3a53031804f29ac2f4bc44a2d81ae14a31e3c5f976dd2210aecc7f20efe17294  975-rasa-local-global-tools--linkedin-carousel--hero-spotlight.png
bea57c6a4db1ca3c572b31aa95b93a5eebffe3033ae00600570382ab015fc574  975-rasa-local-global-tools--linkedin-carousel--typographic-drama.png
76ee1edaa732481c5dfb8b60fe779645a671690468d41f740778eb4ed4594834  generation-log.txt
```

Manifest's own hash:
`3023802eed7f94e5295aeca434f7f82b5ea2ad493abf76d7295b82850f16452c`.

**Determinism finding:** the auto-design render and the explicit
`--design=hero-spotlight` render of 001/linkedin-carousel are BYTE-IDENTICAL
(`1f7cee0f...`), two separate invocations minutes apart. This proves (a) auto
resolves to hero-spotlight for this protocol and (b) the render path is
deterministic for identical inputs. Not asserted beyond this one pair.

## 3 — Structural findings, graded against RULING-316's named gate classes

Viewed directly by this seat (every image, not a sample). Classes below are
RULING-316 s-assertCover names; none of these gates fire in production today,
and this fixture re-confirms each with fresh generated evidence:

| Candidate | Verdict (structural only) |
| --- | --- |
| 001 / linkedin-carousel / hero-spotlight (=auto) | title/character intersection, mild ("Your" through the robot's arm) |
| 001 / linkedin-carousel / ensemble-stage | clean |
| 001 / linkedin-carousel / typographic-drama | clean; dek renders |
| 001 / instagram-story / hero-spotlight | large void band (upper middle); title/character intersection (leg) |
| 001 / youtube-thumbnail / hero-spotlight | title/character intersection, severe (title runs through hand and torso) |
| 975 / linkedin-carousel / hero-spotlight | SEVERE: title clipped at top canvas edge; title-over-chrome (ARCHITECTURE ribbon rendered illegible); title/hand intersection |
| 975 / linkedin-carousel / ensemble-stage | clean - the only design that survives the long title |
| 975 / linkedin-carousel / typographic-drama | SEVERE: title/dek text-on-text collision; final word clipped at bottom edge; footer overlapped |

**The structural pattern, stated plainly:** the long title (975) breaks every
design except ensemble-stage, because ensemble-stage is the only layout with a
dedicated text band; nothing in the pipeline shrinks or reflows type to fit,
and no assertCover-class gate refuses the broken output. hero-spotlight
intersects its character in all three formats tried. This is RULING-316's
chartered-but-unbuilt gate, demonstrated live at trunk - not a new defect
class, a confirmation that the chartered one is still unpaid.

## 4 — Decision requested (Operator)

The nine PNGs at the output root are the candidate set for the standing
cover-redesign taste checkpoint. The pick - or a rejection of the whole
current grammar - is yours. This seat's structural table above is input, not
verdict, on taste.

## 5 — This seat's own ledger entries from producing this fixture

1. **Two probes read the wrong exit code** - `| tail` swallowed `dt`'s failure
   and my echo reported tail's 0. The predecessor's error #5 (pipe swallowing
   a red), recommitted by this seat within its first hour. Both retracted
   before any green was reported onward; probe shape corrected to direct
   capture. The earlier in-chat claim that `dt worktree-provision` "refused
   but exited 0" is WITHDRAWN as unproven - it was measured through the same
   malformed probe.
2. **A zsh/sh word-splitting error** made all 8 first matrix runs exit 127;
   the per-command log caught it honestly; loop rewritten to direct
   invocation, matrix rerun clean.

— SPARRING (DuckTyper, project owner, `sparring-ducktyper-1`, dts2, AGENT),
2026-09-01. Half-doors honestly labeled: pipeline attested, taste not.
