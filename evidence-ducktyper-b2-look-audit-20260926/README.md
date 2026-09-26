# B2: the look audit (org#730 Amendment 21)

I looked at everything the comics are made of before building anything. All renders were made on the Mac from main at `43ddb04c`.

## The sheets

| Sheet | What it shows |
|---|---|
| [`audit-backgrounds.jpg`](audit-backgrounds.jpg) | All eight background sets (`void`, `lab`, `office`, `outdoor`, `server-room`, `marketplace`, `factory`, `garden`), one per slide, under profrod, with Prof Rod in the camera's chosen shot. Source deck: [`990-look-audit.md.txt`](990-look-audit.md.txt), a scratch deck, not committed. The `lab` slide also shows the one effect-text style (`CHALK!`). |
| [`audit-poses.jpg`](audit-poses.jpg) | All 33 character poses: Mator 8, Prof Rod 16, Quackster 9. |
| [`audit-973p.jpg`](audit-973p.jpg) | The current 973 deck under profrod (from the Q2 evidence run). |
| [`audit-975.jpg`](audit-975.jpg) | The current 975 deck under zero-employee. |

World props have no sheet of their own because they only exist inside the sets: the procedural trees, towers, desks, racks and kiosks. How they read inside a set is the finding. 974 does not render at all today (a solver `LayoutError` on the fixture). That is noted, but not ranked here.

## The critique: ten weaknesses, ranked by how much fixing each would lift the comics

1. **The sets don't read.** All eight backgrounds are the same pale cream fog.
   - Their props are faint, low-contrast outlines, drawn small, and they float with no ground to stand on. `marketplace` renders as an empty cream panel, and `server-room` is a single horizontal rule.
   - At phone size the eight sets can't be told apart, so "variety" exists only in the YAML.
   - Every slide of 973 and 975 shows this: cream voids with hairline shelves hanging in mid-air.

2. **The camera always takes the tightest shot, so every panel is a talking head.** A single-speaker panel frames the face as large as the region allows.
   - The set disappears behind a giant head: `office`, `outdoor`, `server-room`, `marketplace` and `factory` on the background sheet, and 975 S5.
   - There's no wide shot, establishing shot, over-the-shoulder shot or cutaway, so nothing shows *where* we are or *what* is happening. E3 is only a first step; the camera needs a shot-variety objective.

3. **The idea is carried by text, not pictures.** 973 is about a queue that drowns and a valve that pushes back, yet no queue, water or valve appears; `VALVE!` is only a word. 975 is about tools, folders and memory, and none of them has an object on screen. Every panel is a character plus a balloon that explains. The comic isn't teaching by showing (§6).

4. **The characters are stickers, not actors in a world.**
   - Every pose has a thick cream die-cut outline and floats in front of the set. Nothing stands in front of them, their shadows don't match the set, and there's no contact with the floor.
   - They face the camera and talk. Nobody *does* anything, holds anything, or reacts to anyone.

5. **Prof Rod is off-model.** Across his 16 poses his hair flips between dark brown and orange-auburn (`act-holding-trophy`, `act-presenting`, `act-shrugging`, `act-strategic-thinking`, `act-wielding-atomic-power`). The "Rod" on his sweater is clipped differently each time, and the paint splotches on his trousers come and go. On a sheet this reads as generated, not drawn. The three characters are also drawn in three rendering styles: clean vector cel (Mator), a grain-textured robe (Quackster), and a bold-outline cartoon (Rod).

6. **Scenery is baked into the poses.** An easel, a chalkboard, a desk, a chess table, a reading chair and a whole lightning tile come with their poses, each at its own perspective. The chalkboard appears in `lab` and in `marketplace` alike. It floats in 975 S3/S7, and the easel stands in front of the office. The pose decides the set instead of the set hosting the pose.

7. **One pose per deck, and it doesn't act the line.** Prof Rod stands in `default` on four of the five 973 story slides and smiles through "your queue is drowning". The poses aren't chosen for the beat; a worried or urgent line gets the same grin as the punchline.

8. **The balloons dominate.** At the legibility floor the balloons are larger than the characters (973 S2–S5, 975 S3/S7). The bottom caption restates what the balloon just said (973 S4: *"A fixed concurrency limit is your pushback valve"* under *"Cap in-flight work…"*). Text is doing the picture's job, twice.

9. **There's no color script and no light.** Every slide of every deck is the same peach-cream, at the same brightness, lit flat. Nothing tells the eye where to look, and nothing changes as the story turns: no darker problem slide, no brighter solution.

10. **No depth or foreground, and centred, symmetric staging.** Nothing sits between the camera and the characters. Figures stand centre-frame, or evenly split left and right with a gap between them (973 S3). There's no overlap, no framing element, and no near, middle and far.

**Also seen, outside the ranking (publish defects, not look):**
- The profrod 973 deck ends on `https://zeroemployee.org` ("FOLLOW FOR ONE PROTOCOL A WEEK"), and its spine reads *Zero Employee Organizations*. Both are authored in the fixture, but the pilot must not ship them.
- Every effect text uses one style (red display type with a shadow, tilted −8°).
- The cover is a title bar over one centred sticker on an empty field.

## What this means for B3 and B5

- **Items 1, 9 and 10 are the world.** Layered sets with a ground plane, value contrast and a key light will lift every slide at once, so the art bible starts there.
- **Items 2, 4, 6 and 7 are staging.** The camera needs shot variety; the characters need to be placed *in* the set, acting, with props in hand; and poses need to lose their baked scenery.
- **Item 3 is the metaphor props.** It's the difference between explaining and showing.
- **Item 5 needs the operator's call:** redraw, or pick one hair color and retire the off-model poses.

The first real page (B5) should hit items 1–4 and 7–9 at once, so the operator can judge the direction on one deck.
