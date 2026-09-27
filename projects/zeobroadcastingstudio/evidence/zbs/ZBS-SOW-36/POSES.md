# Pose session: the shot list for the recording day

These photos become the cutouts that thumbnails place Rod into, and that the generators (phase 2) put in different situations. Shoot them on the recording day, in the same light and wardrobe as the videos.

**Brief:** org-zeroemployeeorg#735 comment 5849527827, §B.2.

## Privacy: these are the operator's likeness

- **Where the files go:** `/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/poses/`, with `MANIFEST.tsv` listing each file's name, pose tags and sha256.
- **Never** in any git repository, and never sent anywhere except the generators the operator has cleared, and only after he has.
- **Only Rod appears.** Nobody else is in frame.

## Setup (10 minutes)

**Background**
- Plain and evenly lit, a color that contrasts with the hair and the sweater. Mid-gray or the studio's plain wall works.
- Stand at least 1 m (3 ft) in front of it so no shadow falls on it.

**Light**
- Two soft lights at 45°, level with the face, plus the room's fill. No hard shadows under the eyes or nose.
- Use the same lights as the recording.

**Camera**
- Eye level, 4K stills or a 4K video frame grab, from mid-chest up.
- Leave headroom and a hand's width of space on both sides, for crops.
- Hands inside the frame when they're part of the pose.

**Wardrobe:** the recording-day outfit.

**Takes**
- Each pose three times, holding for 2 seconds each.
- Say the pose number aloud first, or hold up fingers, so the frames can be matched to this list.

## The 24 poses (about 20 minutes)

**Tags go into the manifest:** `expr:` for the expression, `gest:` for the gesture, `angle:` for the angle, and `look:` for where the eyes go.

### A. Expressions, straight on, looking at the lens

| # | Pose | Tags |
|---|---|---|
| 1 | Genuine surprise: eyebrows up, mouth slightly open | expr:surprise angle:front look:lens |
| 2 | "Aha": index finger up, half smile | expr:aha gest:finger-up angle:front look:lens |
| 3 | Focused: hand at chin, eyes narrowed a little | expr:focus gest:chin angle:front look:lens |
| 4 | Skeptical: one eyebrow up, slight frown | expr:doubt angle:front look:lens |
| 5 | Uh-oh: teeth-clenched grimace | expr:worry angle:front look:lens |
| 6 | Confident: arms crossed, closed-mouth smile | expr:confident gest:arms-crossed angle:front look:lens |
| 7 | Big laugh | expr:laugh angle:front look:lens |
| 8 | Calm teacher: open smile, neutral hands | expr:warm angle:front look:lens |

### B. Gestures that point at the idea (it gets placed where he points)

| # | Pose | Tags |
|---|---|---|
| 9 | Pointing to his left, looking where he points | gest:point-left look:left |
| 10 | Pointing to his right, looking where he points | gest:point-right look:right |
| 11 | Pointing up, looking at the lens | gest:point-up look:lens |
| 12 | Both palms presenting to his left, like showing a board | gest:present-left look:left |
| 13 | Both palms presenting to his right | gest:present-right look:right |
| 14 | Hands framing an invisible box at chest height | gest:frame-box look:lens |
| 15 | Holding an invisible small object between thumb and finger, studying it | gest:hold-small expr:focus look:object |
| 16 | Palm out: "stop" | gest:stop expr:serious look:lens |
| 17 | Shrug, palms up | gest:shrug expr:doubt look:lens |
| 18 | Hand on forehead: "oh no" | gest:facepalm expr:worry look:down |

### C. Three-quarter angles (the same expressions, turned about 30°)

| # | Pose | Tags |
|---|---|---|
| 19 | Surprise, turned to his left | expr:surprise angle:three-quarter-left look:lens |
| 20 | Surprise, turned to his right | expr:surprise angle:three-quarter-right look:lens |
| 21 | Focused, turned to his left, looking off-frame left | expr:focus angle:three-quarter-left look:left |
| 22 | Focused, turned to his right, looking off-frame right | expr:focus angle:three-quarter-right look:right |
| 23 | Aha, turned to his left | expr:aha angle:three-quarter-left look:lens |
| 24 | Confident, turned to his right | expr:confident angle:three-quarter-right look:lens |

### Optional, if time allows (with props already in the studio)

| # | Pose | Tags |
|---|---|---|
| 25 | Holding a sticky-note pad toward the lens (the memory videos) | prop:sticky-notes gest:hold-out |
| 26 | Holding an open notebook, reading from it (the knowledge video) | prop:notebook expr:focus |
| 27 | Holding a laptop open toward the lens | prop:laptop gest:hold-out |

## After the session

1. Copy the originals, not phone-compressed copies, to the poses folder.
2. Write `MANIFEST.tsv`: file, pose number, tags, sha256.
3. ZBS cuts each pose out (phase 2) and keeps the cutouts beside the originals, under the same privacy rules.
