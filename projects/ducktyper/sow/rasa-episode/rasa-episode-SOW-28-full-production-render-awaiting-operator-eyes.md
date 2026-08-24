---
sow: rasa-episode
project: ducktyper
n: 28
rev: 6
schema_rev: 17
incarnation: 22a35001
created: 2026-08-24
updated: 2026-08-24
supersedes: 27
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-rasa-episode-sow26-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-rasa-episode-render-final2-20260824
branch: stream/rasa-episode-sow26-20260824
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: c1b17d68
requested_by: "operator directive 2026-08-24"
status: HELD
lifecycle: HANDOVER
issue_first: true
standdown_cause: GATE-CLOSED
standdown_ground: "the corrected full production MP4 and evidence packet are complete; final perceptual acceptance belongs to operator eyes"
ledger:
  - claim: corrected-episode-004-full-production-mp4
    state: SHIPPED
    commit: "ducktyper@96befeb3d77e9ab1290b778b5f2c7b24856e358c"
    check: "Remotion rendered and encoded 4750/4750 frames from current origin/main 618db058 plus this required activation patch; ffprobe reports 158.378667s H.264 1080x1920 30fps plus AAC 48kHz stereo; full ffmpeg audio-video decode exits 0; SHA256 5ff70ab3186243c37050df7ebffdf59dcb4ad99b70de49073100672c2d95d22b"
    gate: "full production render and decode"
  - claim: episode-004-audio-and-credit-contract
    state: SHIPPED
    commit: "ducktyper@ac7d893a9f5b108537b1bd8b473311d68da7d732"
    check: "episode preflight finds 23/23 required and 5/5 optional audio; rendered AAC track decodes fully and measures mean -21.1 dB / max -1.6 dB; collectMusicCredits tests 2/2 prove internal chiptune omission and external-source retention; outro still contains no internal music credit"
    gate: "audio preflight decode and music-credit regression"
  - claim: full-duration-and-paid-region-visual-evidence
    state: SHIPPED
    commit: "ducktyper@96befeb3d77e9ab1290b778b5f2c7b24856e358c"
    check: "full-duration 32-cell contact sheet, targeted 10-cell sheet, opening bubble still, and 10-frame ProfRod/Mator temporal probe rendered from the final MP4; stream inspection finds Monday schematic clear of characters, bubble containment, stable backprops, stable ProfRod 1:27 and Mator 1:49, named authored-effects-only behavior, realise top-center staging, and no internal music credit; perceptual final verdict remains operator-eyes"
next_three_acts:
  - "operator watches the full MP4 and inspects the full-duration, targeted, opening, and ProfRod/Mator probe images"
  - "operator records accept or names an exact timestamp and visible change request"
  - "if accepted, Master integrates the durable activation patch into main and closes this chain; inherited Covers red remains owned outside Rasa"
---

# SOW — Episode 004 full production render

Operator release was explicit: the reviewed transition-boundary sweep was accepted
as the production gate, and the A/A-proven Covers failures introduced by PR73 were
to be recorded as inherited rather than used to hold episode 004 again.

## Exact production source

`origin/main` advanced to `618db058` before production, adding Quackster wrapper
retirement and shared adaptive music ducking. Direct comparison showed main still
lacked the paid frame-4345 activation fix. The final integration therefore used
current main plus the already-pushed `96befeb3` patch, producing reconstructible
local composite `c1b17d68`. Focused transition tests remained 16/16, package
typecheck and strict lint passed, `dt doctor` passed, and real audio preflight found
23/23 required and 5/5 optional files.

## Full MP4

`/Users/rodbot/Documents/SA_Media/renders/episodes/004-skill-tool-boundaries/20260824013114/004-skill-tool-boundaries_9x16_social.mp4`

The renders timestamp contains this one valid full output and no still substitute.
Remotion rendered and encoded every one of 4,750 frames. `ffprobe` reports
158.378667 seconds, H.264 1080x1920 at 30 fps, and AAC stereo at 48 kHz. A full
audio-video decode exits zero. The file is 62,046,472 bytes and its SHA-256 is
`5ff70ab3186243c37050df7ebffdf59dcb4ad99b70de49073100672c2d95d22b`.

The AAC mix is present and non-silent: mean -21.1 dB, maximum -1.6 dB. The final
render log plus full-decode log carry zero genuine 404, intersection, containment,
or error markers.

## Credits

The compiled episode contains the provenance string `Procedural chiptune bed
(@sa/chiptune)` on its internal generated track. The audience-facing collector
filters the track by its `chiptune:` identity. Its focused tests pass both halves:
internal generated music is omitted, while a real external track credit is retained
and de-duplicated. The final outro evidence carries no internal music credit.

## Evidence packet and stream inspection

Evidence root:

`/Users/rodbot/Documents/SA_Media/tmp/rasa-episode-full-render-20260823/production-20260824013114/`

- `full-duration-contact-sheet.png` — 32 cells across the full 158 seconds.
- `targeted-review-contact-sheet.png` — opening, Monday, two backprop samples,
  ProfRod 1:27, Mator 1:49, realise start/mid/CTA, and outro.
- `targeted/00-opening-contained-bubble.png` — the opening bubble fully contained,
  clear of Mator and Quackster; Monday schematic visible above the stage.
- `profrod-mator-temporal-probe.png` — five adjacent samples around 1:27 and five
  around 1:49, demonstrating stable characters and backprops across time.
- `ffprobe.json`, `full-decode-result.txt`, `audio-volumedetect.log`, `sha256.txt`,
  and `failure-marker-audit-v2.txt` — mechanical media proof.

Stream inspection finds the Monday card clear of ProfRod in the approved schematic
treatment; bubbles clear every character in the sampled and swept frames; backprops
remain stable; ProfRod at 1:27 and Mator at 1:49 show no unintended glitch sequence;
the recovery runs authored-character-effects-only; realise staging retains ProfRod
top-center before CTA reset; and the outro does not expose the internal chiptune
provenance as a music credit.

## Operator-eyes request

Please watch the MP4 and inspect the two contact sheets plus the temporal probe.
Exact questions: does any bubble touch a character at full motion; does Monday
9:14 AM remain clear and in-universe; is there any perceptual prop/ProfRod/Mator
glitch that adjacent stills miss; does top-center ProfRod read acceptably during
realise; and is the outro credit set correct?

The foreign Covers palette/extract-video-audio gate red is inherited from current
main and was explicitly released by the operator for this production. This stream
did not edit Covers, HUD, or asset promotion.

All decisions and ruling-requests this session are filed in the SOW chain: yes.
